# Páginas Amarillas del Ayuntamiento de Lugo de Llanera — lanzador Windows (.NET / PowerShell)
# Uso: .\buscar-lugo-de-llanera.ps1 --buscar policia
$Dir = Split-Path -Parent $MyInvocation.MyCommand.Path
$env:PAGINAS_LUGO_LLANERA_CSV = Join-Path $Dir "datos_contactos.csv"
foreach ($candidata in @(
  (Join-Path $Dir "PaginasAmarillasAytoLugoLlanera.exe"),
  (Join-Path $Dir "bin\PaginasAmarillasAytoLugoLlanera.exe"),
  (Join-Path $Dir "dist\PaginasAmarillasAytoLugoLlanera.exe"),
  (Join-Path $Dir "dist\win-x64\PaginasAmarillasAytoLugoLlanera.exe")
)) {
  if (Test-Path $candidata) { & $candidata @args; exit $LASTEXITCODE }
}
$Proj = Join-Path $Dir "dotnet\PaginasAmarillasAytoLugoLlanera\PaginasAmarillasAytoLugoLlanera.csproj"
if (Test-Path $Proj) { dotnet run --project $Proj -- @args; exit $LASTEXITCODE }
Write-Error "No se encontro el ejecutable ni el proyecto .NET. Revisa Guia_espanol.md"
exit 2
