# Páginas Amarillas del Ayuntamiento de Lugo de Llanera

Buscador en consola de **datos de contacto y personas de referencia** del
Ayuntamiento de Llanera (Asturias), el concejo al que pertenece
**Lugo de Llanera** (La Estación / Llugo). La sede principal está en la
Casa Consistorial de Posada de Llanera (Avenida Prudencio González, 2,
33424 Posada · 985 770 007 · https://www.llanera.es), con la alcaldesa
**Eva María Pérez Fernández** (desde el 20-08-2025), sus tenencias de
alcaldía, las siete concejalías delegadas, los 17 concejales del Pleno
2023-2027 y el directorio de servicios y centros municipales (Casa de
Cultura de Lugo, Polideportivo José Martínez Sierra, Servicios
Sociales de Lugo, centros sociales de los pueblos…): **69 registros**.

- **Windows:** versión **.NET** (`PaginasAmarillasAytoLugoLlanera.exe`, `buscar-lugo-de-llanera.cmd`)
- **Linux:** versión **Java** (`PaginasAmarillasLugoLlanera.jar`, `paginas-amarillas-lugo-de-llanera.sh`)

> Idiomas: [Español](README.md) · [English](README_english.md) ·
> [Euskera](README_euskera.md) · [Bable / Asturiano](README_bable.md)
> — Guías didácticas completas en `Guia_espanol.md`, `Guia_english.md`,
> `Guia_euskera.md` y `Guia_bable.md`.

## Uso rápido

```bash
# Linux (Java)
./paginas-amarillas-lugo-de-llanera.sh --listar                  # todos los contactos
./paginas-amarillas-lugo-de-llanera.sh --buscar policia          # texto en cualquier campo
./paginas-amarillas-lugo-de-llanera.sh --persona "Eva Perez"     # sin acentos y sin el segundo nombre también vale
./paginas-amarillas-lugo-de-llanera.sh --categoria Deportes
./paginas-amarillas-lugo-de-llanera.sh --telefono 985770007
./paginas-amarillas-lugo-de-llanera.sh --detalle 30              # Policía Local
./paginas-amarillas-lugo-de-llanera.sh --exportar json contactos.json
./paginas-amarillas-lugo-de-llanera.sh --probar                  # prueba automática
```

```bat
:: Windows (.NET)
buscar-lugo-de-llanera.cmd --listar
buscar-lugo-de-llanera.cmd --buscar lugo
buscar-lugo-de-llanera.cmd --persona "Pilar Fernandez"
buscar-lugo-de-llanera.cmd --probar
```

Sin opciones entra en **modo interactivo** (menú 1-5, 0 salir).
Opciones: `--listar/-l`, `--buscar/-b <texto>`, `--categoria <texto>`,
`--persona <texto>`, `--telefono <texto>`, `--detalle <id>`,
`--exportar <txt|csv|json|vcf> <ruta>`, `--csv <ruta>`,
`--probar/--test`, `--version/-v`, `--ayuda/-h`.
La búsqueda ignora mayúsculas y acentos; en `--persona` basta con que
todas las palabras aparezcan (p. ej. «Eva Perez» encuentra a Eva María
Pérez Fernández). Código de salida `1` = sin resultados, `2` = uso/error.

## Datos

`datos_contactos.csv` (69 registros). Fuentes públicas verificadas el
2026-12-10 en la web oficial **https://www.llanera.es**: página de
Contacto, Directorio municipal, «Pleno y organización municipal»,
«Corporación Municipal» (Transparencia) y los anuncios del BOPA n.º 200
de 17-X-2025 (tenencias de alcaldía, Junta de Gobierno Local y
concejales delegados, resoluciones del 06-10-2025). Incluye los cambios
recientes: alcaldesa Eva María Pérez Fernández (Pleno del 20-08-2025,
tras la renuncia de Gerardo Sanz Pérez), Beatriz Ruiz Rincón y David del
Pozo Robledo (02-10-2025), Susana López Álvarez por el PP (05-03-2026)
y Olaya Asusta Alves por Vox (01-10-2026). Si un teléfono directo no
consta publicado, figura la centralita 985 770 007 y se indica en las
notas. **Verifica siempre en https://www.llanera.es antes de un uso
oficial**; los cargos pueden cambiar con nuevos nombramientos.

> Nota de nombre: el concejo oficial es **Llanera** (capital: Posada de
> Llanera); Lugo de Llanera es una de sus parroquias/núcleos principales
> (La Estación), con centros propios en el directorio (Casa de Cultura
> de Lugo, Complejo Deportivo Santi Cazorla, Servicios Sociales de
> Lugo…). El programa se llama como pediste: «Páginas Amarillas del
> Ayuntamiento de Lugo de Llanera».

## Compilar

```bash
bash scripts/compilar.sh     # Java (.jar) + .NET win-x64 si hay SDK
bash tests/probar.sh         # prueba automática completa (Java + .NET)
bash scripts/crear_release.sh 1.0.0   # dist/PaginasAmarillasAytoLugoLlanera-v1.0.0.zip
```

## Espejo GitHub ⇄ GitLab

GitHub: https://github.com/BENDER35/paginas-amarillas-ayuntamiento-lugo-de-llanera ·
GitLab: https://gitlab.com/BENDER_5000/paginas-amarillas-ayuntamiento-lugo-de-llanera

Espejo bidireccional automático: workflow de GitHub `GitHub → GitLab`
(`.github/workflows/mirror-a-gitlab.yml`), job de GitLab CI
`GitLab → GitHub` (`.gitlab-ci.yml`) y espejo programado cada 15 min
(`espejo-gitlab-a-github-programado.yml`). En local:
`scripts/mirror_push.sh` y `scripts/mirror_sync.sh`. Detalle y pruebas
en `docs/MIRROR_VERIFICACION.md`.

## Licencia

MIT — ver `LICENSE`.

<!-- PLATAFORMAS:INICIO -->
## Plataformas: Windows · Android (APK) · Termux y espejo GitHub <-> GitLab

| Plataforma | Versión en este repo | Uso |
|---|---|---|
| Linux | Programa principal del repo (`paginas-amarillas-lugo-de-llanera.sh`) | Ejecuta el programa como indica el README principal |
| Windows | `windows/paginas-amarillas-ayuntamiento-lugo-de-llanera.cmd` / `windows/paginas-amarillas-ayuntamiento-lugo-de-llanera.ps1`, o el proyecto .NET: `dotnet/PaginasAmarillasAytoLugoLlanera/PaginasAmarillasAytoLugoLlanera.csproj` | `powershell -ExecutionPolicy Bypass -File windows\paginas-amarillas-ayuntamiento-lugo-de-llanera.ps1 --list` · `windows\paginas-amarillas-ayuntamiento-lugo-de-llanera.cmd` |
| Android (APK) | `android/paginas-amarillas-ayuntamiento-lugo-de-llanera.apk` (WebView + puente a Termux) | Instala el APK y pulsa «Ejecutar en Termux» (requiere Termux de F-Droid) |
| Termux | `termux/paginas-amarillas-ayuntamiento-lugo-de-llanera.sh` | `bash termux/paginas-amarillas-ayuntamiento-lugo-de-llanera.sh --install` · `bash termux/paginas-amarillas-ayuntamiento-lugo-de-llanera.sh --list` · `bash termux/paginas-amarillas-ayuntamiento-lugo-de-llanera.sh --run 1` |

- **Espejo bidireccional automático:** GitHub: https://github.com/BENDER35/paginas-amarillas-ayuntamiento-lugo-de-llanera · GitLab: https://gitlab.com/BENDER_5000/paginas-amarillas-ayuntamiento-lugo-de-llanera
- GitLab → GitHub: *push mirror* nativo de GitLab (Settings → Repository → Mirroring) + respaldo `mirror-pull-gitlab.yml`.
- GitHub → GitLab: workflow `mirror-to-gitlab.yml` + `scripts/mirror.sh --to gitlab` (sin `--force`; si diverge, avisa).
- Verificar sin escribir: `bash scripts/mirror.sh --to gitlab --verify` y `bash scripts/mirror.sh --to github --verify`.
- Detalle completo y comandos de compilación: [`PLATAFORMAS.md`](PLATAFORMAS.md).
<!-- PLATAFORMAS:FIN -->
