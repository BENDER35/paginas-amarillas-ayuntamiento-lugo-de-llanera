#!/bin/bash
# Crea PaginasAmarillasAytoLugoLlanera-v<VERSION>.zip listo para adjuntar a una release.
# Uso: bash scripts/crear_release.sh [version]   (por defecto: 1.0.0)
set -e
VERSION="${1:-1.0.0}"
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$DIR"
STAGE="dist/stage-v$VERSION"
ZIP="dist/PaginasAmarillasAytoLugoLlanera-v$VERSION.zip"
rm -rf "$STAGE"

bash scripts/compilar.sh
mkdir -p "$STAGE/bin" "$STAGE/java" "$STAGE/dotnet/PaginasAmarillasAytoLugoLlanera" "$STAGE/scripts" "$STAGE/tests" "$STAGE/docs" "$STAGE/.github/workflows"

# Documentación y datos (raíz)
cp README*.md Guia_*.md LICENSE datos_contactos.csv "$STAGE/"
cp paginas-amarillas-lugo-de-llanera.sh buscar-lugo-de-llanera.cmd buscar-lugo-de-llanera.ps1 "$STAGE/"
# Código fuente
cp java/PaginasAmarillasLugoLlanera.java "$STAGE/java/"
cp dotnet/PaginasAmarillasAytoLugoLlanera/Program.cs dotnet/PaginasAmarillasAytoLugoLlanera/PaginasAmarillasAytoLugoLlanera.csproj "$STAGE/dotnet/PaginasAmarillasAytoLugoLlanera/"
cp scripts/*.sh "$STAGE/scripts/"
cp tests/probar.sh "$STAGE/tests/"
cp docs/*.md "$STAGE/docs/" 2>/dev/null || true
cp .github/workflows/*.yml "$STAGE/.github/workflows/"
cp .gitlab-ci.yml "$STAGE/"
# Binarios
cp dist/PaginasAmarillasLugoLlanera.jar "$STAGE/bin/"
cp dist/PaginasAmarillasLugoLlanera.jar "$STAGE/PaginasAmarillasLugoLlanera.jar"
if [ -f dist/win-x64/PaginasAmarillasAytoLugoLlanera.exe ]; then
  cp dist/win-x64/PaginasAmarillasAytoLugoLlanera.exe "$STAGE/bin/"
  cp dist/win-x64/PaginasAmarillasAytoLugoLlanera.exe "$STAGE/PaginasAmarillasAytoLugoLlanera.exe"
fi
cp datos_contactos.csv "$STAGE/bin/" 2>/dev/null || true

cat > "$STAGE/LEEME_RELEASE.txt" <<EOF
Páginas Amarillas del Ayuntamiento de Lugo de Llanera v$VERSION
=====================================================
Linux (Java):  ./paginas-amarillas-lugo-de-llanera.sh        (o: java -jar PaginasAmarillasLugoLlanera.jar --listar)
Windows (.NET): buscar-lugo-de-llanera.cmd                   (o: PaginasAmarillasAytoLugoLlanera.exe --listar)
Datos:           datos_contactos.csv  (debe quedar junto a los ejecutables)
Guía:            Guia_espanol.md (también EN / Euskera / Bable)
Prueba rápida:   --probar   Ejemplo: --buscar policia
Verifica siempre los datos en https://www.llanera.es antes de un uso oficial.
EOF

# Sumas de comprobación de los binarios
( cd "$STAGE" && sha256sum bin/PaginasAmarillasLugoLlanera.jar bin/PaginasAmarillasAytoLugoLlanera.exe datos_contactos.csv > CHECKSUMS_SHA256.txt 2>/dev/null || sha256sum bin/PaginasAmarillasLugoLlanera.jar datos_contactos.csv > CHECKSUMS_SHA256.txt )

rm -f "$ZIP"
(cd dist && zip -r -q "PaginasAmarillasAytoLugoLlanera-v$VERSION.zip" "stage-v$VERSION")
sha256sum "$ZIP" > "$ZIP.sha256"
echo "Creado: $ZIP"
ls -lh "$ZIP"
