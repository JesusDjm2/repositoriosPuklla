<?php

namespace App\Http\Controllers;

use App\Models\Canciones;
use App\Models\sisipedia\Aportacion;
use App\Models\sisipedia\AportacionArchivo;
use App\Models\sisipedia\CategoryFile;
use App\Models\Video;
use App\Services\Contador;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;

/**
 * Cuenta una reproducción cuando alguien pulsa "play" en un audio o video
 * (public/js/estadisticas-reproduccion.js manda la dirección del archivo).
 *
 * Se cuenta desde el navegador y no al servir el archivo porque: el reproductor
 * pide el audio en varios pedazos (adelantar = otra petición), los que tienen
 * preload se descargan sin que nadie pulse play, y la caché del hosting puede
 * servirlos sin pasar por PHP. Kawsay ya cuenta así sus materiales.
 */
class ReproduccionController extends Controller
{
    /** Ruta del reproductor → modelo del elemento. */
    private const MODELOS = [
        'sisipedia.audio.stream' => CategoryFile::class,
        'sisipedia.video.stream' => CategoryFile::class,
        'sisipedia.audio.aportacion.stream' => AportacionArchivo::class,
        'sisipedia.video.aportacion.stream' => AportacionArchivo::class,
        'sisipedia.audio.aportacion-directa.stream' => Aportacion::class,
        'canciones.stream' => Canciones::class,
        'videos.stream' => Video::class,
    ];

    public function store(Request $request)
    {
        $ruta = parse_url((string) $request->input('src'), PHP_URL_PATH);
        if (! $ruta) {
            return response()->noContent();
        }
        // Si el sitio vive en una subcarpeta (local: /repositoriosPuklla/public), se quita.
        $base = rtrim((string) parse_url(url('/'), PHP_URL_PATH), '/');
        if ($base !== '' && str_starts_with($ruta, $base)) {
            $ruta = substr($ruta, strlen($base)) ?: '/';
        }

        try {
            $coincide = Route::getRoutes()->match(Request::create($ruta, 'GET'));
        } catch (\Throwable $e) {
            return response()->noContent(); // no es un reproductor de este sitio
        }

        $modelo = self::MODELOS[$coincide->getName()] ?? null;
        $id = collect($coincide->parameters())->first();
        $elemento = $modelo && ctype_digit((string) $id) ? $modelo::find($id) : null;

        if ($elemento) {
            Contador::evento($elemento, 'reproduccion', 'reproducidos.'.$elemento->getTable(), $request);
        }

        return response()->noContent();
    }
}
