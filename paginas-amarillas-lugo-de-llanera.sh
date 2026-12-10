#!/bin/bash
# Páginas Amarillas del Ayuntamiento de Lugo de Llanera — lanzador Linux (Java)
# Uso: ./paginas-amarillas-lugo-de-llanera.sh [--buscar policia | --listar | --probar ...]
set -e
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
export PAGINAS_LUGO_LLANERA_CSV="${PAGINAS_LUGO_LLANERA_CSV:-$DIR/datos_contactos.csv}"

for JAR in "$DIR/dist/PaginasAmarillasLugoLlanera.jar" "$DIR/PaginasAmarillasLugoLlanera.jar" "$DIR/bin/PaginasAmarillasLugoLlanera.jar"; do
  if [ -f "$JAR" ]; then
    exec java -jar "$JAR" "$@"
  fi
done

SRC="$DIR/java/PaginasAmarillasLugoLlanera.java"
CLASSDIR="$DIR/java"
if [ ! -f "$CLASSDIR/PaginasAmarillasLugoLlanera.class" ] || [ "$SRC" -nt "$CLASSDIR/PaginasAmarillasLugoLlanera.class" ]; then
  echo "Compilando versión Java…" >&2
  javac -encoding UTF-8 -d "$CLASSDIR" "$SRC"
fi
exec java -cp "$CLASSDIR" PaginasAmarillasLugoLlanera "$@"
