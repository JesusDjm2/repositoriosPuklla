<?php

namespace App\Services;

/**
 * Filtro de lenguaje ofensivo para formularios públicos (comentarios y aportes).
 *
 * Normaliza tildes, mayúsculas, sustituciones tipo leetspeak (@ -> a, 3 -> e, etc.)
 * y letras repetidas en exceso antes de evaluar coincidencias por palabra completa,
 * evitando falsos positivos dentro de palabras legítimas (ej. "computadora").
 */
class FiltroMalasPalabras
{
    /** @var string|null */
    private ?string $patron = null;

    /**
     * Indica si el texto contiene alguna palabra prohibida.
     */
    public function contiene(string $texto): bool
    {
        if (trim($texto) === '') {
            return false;
        }

        $patron = $this->patronRegex();
        if ($patron === null) {
            return false;
        }

        $normalizado = $this->normalizar($texto);
        if (preg_match($patron, $normalizado) === 1) {
            return true;
        }

        // Segunda pasada: detecta palabras partidas con puntos/guiones/espacios (ej. "p.u.t.a", "p u t a")
        $sinSeparadores = $this->colapsarSeparadores($normalizado);

        return $sinSeparadores !== $normalizado && preg_match($patron, $sinSeparadores) === 1;
    }

    /**
     * Evalúa varios textos a la vez y devuelve true si alguno contiene palabras prohibidas.
     *
     * @param  array<int, string|null>  $textos
     */
    public function algunoContiene(array $textos): bool
    {
        foreach ($textos as $texto) {
            if (is_string($texto) && $this->contiene($texto)) {
                return true;
            }
        }

        return false;
    }

    private function normalizar(string $texto): string
    {
        $texto = mb_strtolower(strip_tags($texto), 'UTF-8');

        // Quitar tildes y diéresis
        $texto = strtr($texto, [
            'á' => 'a', 'à' => 'a', 'ä' => 'a', 'â' => 'a',
            'é' => 'e', 'è' => 'e', 'ë' => 'e', 'ê' => 'e',
            'í' => 'i', 'ì' => 'i', 'ï' => 'i', 'î' => 'i',
            'ó' => 'o', 'ò' => 'o', 'ö' => 'o', 'ô' => 'o',
            'ú' => 'u', 'ù' => 'u', 'ü' => 'u', 'û' => 'u',
            'ñ' => 'n',
        ]);

        // Sustituciones comunes de evasión (leetspeak) solo cuando rodean letras o símbolos
        $texto = strtr($texto, [
            '@' => 'a',
            '4' => 'a',
            '3' => 'e',
            '1' => 'i',
            '!' => 'i',
            '0' => 'o',
            '$' => 's',
            '5' => 's',
        ]);

        // Reducir repeticiones excesivas de una misma letra (ej. "mierrrda" -> "mierda")
        $texto = preg_replace('/([a-z])\1{2,}/', '$1', $texto) ?? $texto;

        return $texto;
    }

    /**
     * Une secuencias de letras sueltas separadas por espacios, puntos o guiones (ej. "p u t a" -> "puta").
     */
    private function colapsarSeparadores(string $normalizado): string
    {
        return preg_replace_callback(
            '/(?<![a-z0-9])(?:[a-z][\s._*-]+){2,}[a-z](?![a-z0-9])/',
            static fn (array $m) => preg_replace('/[\s._*-]+/', '', $m[0]) ?? $m[0],
            $normalizado
        ) ?? $normalizado;
    }

    private function patronRegex(): ?string
    {
        if ($this->patron !== null) {
            return $this->patron;
        }

        $palabras = config('filtro_palabras.palabras', []);
        $limpias = [];
        foreach ($palabras as $palabra) {
            $p = $this->normalizar((string) $palabra);
            if ($p !== '') {
                $limpias[] = preg_quote($p, '/');
            }
        }

        if ($limpias === []) {
            return null;
        }

        // Límites de palabra completos para evitar falsos positivos en subcadenas
        $this->patron = '/(?<![a-z0-9])(?:' . implode('|', $limpias) . ')(?![a-z0-9])/u';

        return $this->patron;
    }
}
