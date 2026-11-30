<?php

namespace App\Services;

use Google\Client;
use Google\Http\MediaFileUpload;
use Google\Service\Drive;
use Google\Service\Drive\DriveFile;
use Illuminate\Http\UploadedFile;
use Psr\Http\Message\RequestInterface;

class GoogleDriveService
{
    private Drive $service;

    private Client $client;

    private array $folderIds = [
        'pdf' => null,
        'imagen' => null,
        'audio' => null,
        'video' => null,
    ];

    public function __construct()
    {
        $this->client = new Client();

        $credentialsPath = storage_path('app/google-credentials.json');
        if (file_exists($credentialsPath)) {
            $this->client->setAuthConfig($credentialsPath);
        }

        $this->client->addScope(Drive::DRIVE);

        $this->service = new Drive($this->client);

        $folders = config('google-drive.folders', []);
        $this->folderIds = [
            'pdf' => $folders['pdf'] ?? null,
            'doc' => $folders['doc'] ?? ($folders['pdf'] ?? null),
            'imagen' => $folders['imagen'] ?? null,
            'audio' => $folders['audio'] ?? null,
            'video' => $folders['video'] ?? null,
        ];
    }

    // Tamaño de cada chunk: 5 MB (mínimo requerido por Google)
    private const CHUNK_SIZE = 5 * 1024 * 1024;

    /**
     * Sube un archivo a la carpeta correspondiente en Drive (resumable upload por chunks).
     * Devuelve el file ID de Drive.
     *
     * @param string|null $grupo Carpetas propias de un proyecto (ver config('google-drive.grupos')),
     *                           en vez de las carpetas globales por tipo. Null = comportamiento actual.
     */
    public function upload(UploadedFile $file, string $type, string $fileName, ?string $grupo = null): string
    {
        $folderIds = $grupo ? config("google-drive.grupos.{$grupo}", []) : $this->folderIds;
        $folderId = $folderIds[$type] ?? null;
        if (empty($folderId)) {
            // Un grupo (ej. 'kawsay') suele tener una sola carpeta compartida para
            // todos los formatos: cualquier tipo sin clave propia cae a su 'pdf'.
            // Fuera de un grupo, el único caso conocido es Word → carpeta PDF (si en
            // producción faltaba la clave «doc», caía sin parents → My Drive de la SA → 403 quota).
            if ($grupo || $type === 'doc') {
                $folderId = $folderIds['pdf'] ?? null;
            }
        }
        $mimeType = $file->getMimeType() ?? 'application/octet-stream';

        $meta = new DriveFile([
            'name' => $fileName,
            'parents' => $folderId ? [$folderId] : [],
        ]);

        // Activar modo diferido para obtener la petición sin ejecutarla aún
        $this->client->setDefer(true);

        /** @var RequestInterface $request Petición HTTP cuando el cliente está en modo defer (no un DriveFile). */
        $request = $this->service->files->create($meta, [
            'fields' => 'id',
            'supportsAllDrives' => true,
        ]);

        // Configurar la subida resumible por chunks
        $media = new MediaFileUpload(
            $this->client,
            $request,
            $mimeType,
            null,
            true,               // resumable
            self::CHUNK_SIZE
        );
        $media->setFileSize($file->getSize());

        // Enviar chunks
        $handle = fopen($file->getRealPath(), 'rb');
        $uploaded = false;

        while (! $uploaded && ! feof($handle)) {
            $chunk = fread($handle, self::CHUNK_SIZE);
            $uploaded = $media->nextChunk($chunk);
        }

        fclose($handle);

        // Restaurar modo normal
        $this->client->setDefer(false);

        $fileId = $uploaded->getId();
        $this->makePublic($fileId);

        return $fileId;
    }

    /**
     * Elimina un archivo de Drive por su ID.
     */
    public function delete(string $fileId): void
    {
        try {
            $this->service->files->delete($fileId, ['supportsAllDrives' => true]);
        } catch (\Exception $e) {
            // Si el archivo ya no existe, no lanzar error
        }
    }

    /**
     * Da permisos de lectura pública al archivo. Drive devuelve de forma
     * intermitente errores 5xx transitorios en este paso (observado en
     * producción con archivos de video) aunque el archivo ya se subió
     * correctamente; se reintenta un par de veces y, si sigue fallando, no se
     * relanza: es preferible que la aportación quede guardada con el archivo
     * (aunque momentáneamente privado) que perder todo el envío del usuario.
     */
    private function makePublic(string $fileId): void
    {
        $permission = new \Google\Service\Drive\Permission([
            'type' => 'anyone',
            'role' => 'reader',
        ]);

        $intentos = 0;

        while (true) {
            try {
                $this->service->permissions->create($fileId, $permission, ['supportsAllDrives' => true]);

                return;
            } catch (\Google\Service\Exception $e) {
                $intentos++;
                $esTransitorio = $e->getCode() >= 500;

                if (! $esTransitorio || $intentos >= 3) {
                    report($e);

                    return;
                }

                usleep(300000 * $intentos);
            }
        }
    }

    public function getClient(): Client
    {
        return $this->client;
    }

    /**
     * Descarga el contenido de un archivo directamente de la Drive API (autenticado
     * con la cuenta de servicio), reenviando el header Range recibido del navegador
     * para que soporte adelantar/atrasar sin descargar el archivo completo.
     * Se usa para hacer streaming propio en vez de depender del iframe público de Drive.
     */
    public function getMediaStream(string $fileId, ?string $range = null): \Psr\Http\Message\ResponseInterface
    {
        $http = $this->client->authorize();

        $headers = [];
        if ($range) {
            $headers['Range'] = $range;
        }

        return $http->request('GET', "https://www.googleapis.com/drive/v3/files/{$fileId}", [
            'query' => [
                'alt' => 'media',
                'supportsAllDrives' => 'true',
            ],
            'headers' => $headers,
            'stream' => true,
            'connect_timeout' => 15,
            'timeout' => 15,
            'http_errors' => false,
        ]);
    }

    public static function getUrl(string $fileId): string
    {
        return "https://drive.google.com/file/d/{$fileId}/view";
    }

    public static function getEmbedUrl(string $fileId): string
    {
        return "https://drive.google.com/uc?export=download&id={$fileId}";
    }

    public static function getPreviewUrl(string $fileId): string
    {
        return "https://drive.google.com/file/d/{$fileId}/preview";
    }

    public static function getThumbnailUrl(string $fileId, int $size = 120): string
    {
        return "https://drive.google.com/thumbnail?id={$fileId}&sz=w{$size}";
    }
}
