# Windows — Páginas Amarillas del Ayuntamiento de Lugo de Llanera

Versión Windows de este repo.

- Proyecto .NET (Windows): `dotnet/PaginasAmarillasAytoLugoLlanera/PaginasAmarillasAytoLugoLlanera.csproj`
- Lanzador/es en raíz: `buscar-lugo-de-llanera.cmd`, `buscar-lugo-de-llanera.ps1`

Uso:

```powershell
 powershell -ExecutionPolicy Bypass -File windows\paginas-amarillas-ayuntamiento-lugo-de-llanera.ps1 --list
 windows\paginas-amarillas-ayuntamiento-lugo-de-llanera.cmd
```

El lanzador detecta .exe publicado, proyecto .NET, lanzador PowerShell/CMD de la raíz, Python, Java o shell vía WSL (ver PLATAFORMAS.md).
