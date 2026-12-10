@echo off
rem Paginas Amarillas del Ayuntamiento de Lugo de Llanera - lanzador Windows (.NET)
setlocal
set "DIR=%~dp0"
set "PAGINAS_LUGO_LLANERA_CSV=%DIR%datos_contactos.csv"
rem La release descomprimida deja el .exe en la raiz y en bin\; en desarrollo, en dist\
if exist "%DIR%PaginasAmarillasAytoLugoLlanera.exe" (
  "%DIR%PaginasAmarillasAytoLugoLlanera.exe" %*
  exit /b %ERRORLEVEL%
)
if exist "%DIR%bin\PaginasAmarillasAytoLugoLlanera.exe" (
  "%DIR%bin\PaginasAmarillasAytoLugoLlanera.exe" %*
  exit /b %ERRORLEVEL%
)
if exist "%DIR%dist\PaginasAmarillasAytoLugoLlanera.exe" (
  "%DIR%dist\PaginasAmarillasAytoLugoLlanera.exe" %*
  exit /b %ERRORLEVEL%
)
if exist "%DIR%dist\win-x64\PaginasAmarillasAytoLugoLlanera.exe" (
  "%DIR%dist\win-x64\PaginasAmarillasAytoLugoLlanera.exe" %*
  exit /b %ERRORLEVEL%
)
if exist "%DIR%dotnet\PaginasAmarillasAytoLugoLlanera\PaginasAmarillasAytoLugoLlanera.csproj" (
  dotnet run --project "%DIR%dotnet\PaginasAmarillasAytoLugoLlanera\PaginasAmarillasAytoLugoLlanera.csproj" -- %*
  exit /b %ERRORLEVEL%
)
echo No se encontro el ejecutable ni el proyecto .NET. Revisa la Guia_espanol.md
exit /b 2
