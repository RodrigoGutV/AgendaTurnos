#!/usr/bin/env bash
# Prueba de humo HTTP y de contenido. Cualquier fallo termina con código distinto de cero.
set -euo pipefail
base_url="${1:-http://127.0.0.1:8080}"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

check_http() {
  local url="$1" file="$2" code
  code="$(curl --silent --show-error --fail --retry 15 --retry-connrefused --retry-delay 1 --max-time 5 --output "$file" --write-out '%{http_code}' "$url")"
  printf '%s HTTP %s\n' "$url" "$code"
  test "$code" = 200
}

check_http "$base_url/" "$tmp/index.html"
grep -Fq 'AgendaTurnos' "$tmp/index.html"
grep -Fq 'id="especialidades"' "$tmp/index.html"
grep -Fq 'id="solicitud"' "$tmp/index.html"
grep -Fq 'id="estado-servicio"' "$tmp/index.html"
check_http "$base_url/styles.css" "$tmp/styles.css"
grep -Fq '.hero' "$tmp/styles.css"
check_http "$base_url/verificacion.html" "$tmp/verificacion.html"
grep -Fq 'AGENDA_TURNOS_OK' "$tmp/verificacion.html"
echo 'OK: portal, estilos y ruta de verificación responden con el contenido esperado.'
