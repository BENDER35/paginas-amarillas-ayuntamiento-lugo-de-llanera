#!/bin/bash
# Prueba automática: Java (Linux) y .NET (donde haya SDK). Sale con código !=0 si algo falla.
set -u
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$DIR"
export PAGINAS_LUGO_LLANERA_CSV="$DIR/datos_contactos.csv"
FALLOS=0
LOG=/tmp/paginas-prueba.log

ok()   { echo "PASS $1"; }
fail() { echo "FAIL $1"; sed 's/^/    /' "$LOG" 2>/dev/null | head -n 20; FALLOS=$((FALLOS+1)); }

# ejecuta <nombre> <comando...>
ejecuta() { local n="$1"; shift; if "$@" >"$LOG" 2>&1; then ok "$n"; else fail "$n"; fi; }
# ejecuta_grep <nombre> <patron> <comando...>
ejecuta_grep() { local n="$1" p="$2"; shift 2; if "$@" >"$LOG" 2>&1 && grep -qi "$p" "$LOG"; then ok "$n"; else fail "$n"; fi; }

echo "== Compilar Java =="
javac -encoding UTF-8 -d java java/PaginasAmarillasLugoLlanera.java >"$LOG" 2>&1 || fail "compilar Java"

ejecuta       "java --version" java -cp java PaginasAmarillasLugoLlanera --version
ejecuta       "java --probar (interna)" java -cp java PaginasAmarillasLugoLlanera --probar
ejecuta       "java --listar" java -cp java PaginasAmarillasLugoLlanera --listar
ejecuta_grep  "java --buscar policia" "Policía Local" java -cp java PaginasAmarillasLugoLlanera --buscar policia
ejecuta       "java --buscar DEPORTES (mayúsculas)" java -cp java PaginasAmarillasLugoLlanera --buscar DEPORTES
ejecuta_grep  "java --persona 'Eva Perez' (sin acento)" "Eva María Pérez" java -cp java PaginasAmarillasLugoLlanera --persona "Eva Perez"
ejecuta       "java --categoria Cultura" java -cp java PaginasAmarillasLugoLlanera --categoria Cultura
ejecuta       "java --telefono 985" java -cp java PaginasAmarillasLugoLlanera --telefono 985
ejecuta_grep  "java --detalle 1" "Prudencio González" java -cp java PaginasAmarillasLugoLlanera --detalle 1
ejecuta       "java exportar json" java -cp java PaginasAmarillasLugoLlanera --buscar Llanera --exportar json /tmp/paginas-lugo-llanera.json
if [ -s /tmp/paginas-lugo-llanera.json ] && grep -q nombre /tmp/paginas-lugo-llanera.json; then ok "json contiene datos"; else echo "FAIL json contiene datos"; FALLOS=$((FALLOS+1)); fi
ejecuta       "java exportar vcf" java -cp java PaginasAmarillasLugoLlanera --exportar vcf /tmp/paginas-lugo-llanera.vcf
if grep -q VCARD /tmp/paginas-lugo-llanera.vcf 2>/dev/null; then ok "vcf contiene VCARD"; else echo "FAIL vcf contiene VCARD"; FALLOS=$((FALLOS+1)); fi

java -cp java PaginasAmarillasLugoLlanera --buscar zzzznoexiste >"$LOG" 2>&1; [ $? -eq 1 ] && ok "java sin resultados -> sale 1" || fail "java sin resultados -> sale 1"
java -cp java PaginasAmarillasLugoLlanera --inventado >"$LOG" 2>&1;        [ $? -eq 2 ] && ok "java opción desconocida -> sale 2" || fail "java opción desconocida -> sale 2"
printf '1\n0\n' | java -cp java PaginasAmarillasLugoLlanera >"$LOG" 2>&1;  [ $? -eq 0 ] && ok "java interactivo (tubería 1+0)" || fail "java interactivo (tubería 1+0)"
ejecuta       "lanzador paginas-amarillas-lugo-de-llanera.sh" ./paginas-amarillas-lugo-de-llanera.sh --buscar Turismo
./paginas-amarillas-lugo-de-llanera.sh --buscar lugo >/dev/null 2>&1 || fail "lanzador --buscar lugo"

if command -v dotnet >/dev/null 2>&1; then
  echo "== .NET =="
  ejecuta "dotnet build" dotnet build dotnet/PaginasAmarillasAytoLugoLlanera/PaginasAmarillasAytoLugoLlanera.csproj --nologo -v q
  ejecuta       "dotnet --probar (interna)" dotnet run --project dotnet/PaginasAmarillasAytoLugoLlanera/PaginasAmarillasAytoLugoLlanera.csproj --no-build -- --probar
  ejecuta_grep  "dotnet --buscar policia" "Policía Local" dotnet run --project dotnet/PaginasAmarillasAytoLugoLlanera/PaginasAmarillasAytoLugoLlanera.csproj --no-build -- --buscar policia
  ejecuta       "dotnet --persona 'Eva Perez'" dotnet run --project dotnet/PaginasAmarillasAytoLugoLlanera/PaginasAmarillasAytoLugoLlanera.csproj --no-build -- --persona "Eva Perez"
  ejecuta       "dotnet --listar" dotnet run --project dotnet/PaginasAmarillasAytoLugoLlanera/PaginasAmarillasAytoLugoLlanera.csproj --no-build -- --listar
  ejecuta       "dotnet exportar json" dotnet run --project dotnet/PaginasAmarillasAytoLugoLlanera/PaginasAmarillasAytoLugoLlanera.csproj --no-build -- --exportar json /tmp/paginas-lugo-llanera-dotnet.json
else
  echo "AVISO: dotnet no está instalado; se omite .NET."
fi

echo
if [ "$FALLOS" -eq 0 ]; then echo "RESULTADO: TODO CORRECTO ✔"; else echo "RESULTADO: $FALLOS FALLO(S) ✘"; exit 1; fi
