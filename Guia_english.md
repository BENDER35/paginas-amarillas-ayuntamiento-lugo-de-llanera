# Didactic guide — Yellow Pages of the Lugo de Llanera Town Council

This guide teaches you, **step by step and with no prior knowledge**,
how to install, use and test the program on Windows and Linux.
If you only want to use it, jump to Step 3.

## Step 0. What you get

A console search tool with 69 records from the Llanera Town Council
(the municipality of Lugo de Llanera): the Mayor (**Eva María Pérez
Fernández**, since 20-08-2025), the 1st/2nd/3rd deputy mayors, the
Local Government Board, the seven delegated departments (Finance and
Urban Planning, Social Welfare, Childhood and Economic Development,
Environment and Sport, Safety and Youth, Equality, Livestock and
Rural Affairs), the council groups and all 17 councillors of the
2023-2027 term, the Local Police (985 773 322), the Justice of the
Peace court, Social Services in Posada and in Lugo, the Local
Development and Placement Agencies, Tourism, the Posada and Lugo
culture houses, municipal schools, sports centres, study centres and
village social centres. Everything lives in a single readable file:
`datos_contactos.csv`.

> The municipality is officially called **Llanera** (capital: Posada
> de Llanera, Avda. Prudencio González 2, 985 770 007). Lugo de
> Llanera (La Estación / Llugo) is one of its settlements, with its own
> centres — search “lugo” to find them all.

## Step 1. Requirements

| System | What you need | How to check |
|---|---|---|
| Linux | Java 17 or newer | `java -version` in a terminal |
| Windows | The pre-built `.exe` from the release, or .NET 10 to rebuild | `dotnet --version` in CMD/PowerShell |

On Linux without Java: `sudo apt install default-jdk`.
The Windows `.exe` in the release is a single file; if Windows asks
for the runtime, install “Microsoft .NET Desktop Runtime” from
https://dotnet.microsoft.com/download .

## Step 2. Unzip and place the files

1. Unzip (`PaginasAmarillasAytoLugoLlanera-v1.0.0.zip`) into a folder,
   e.g. `~/Documentos/paginas-amarillas-ayuntamiento-lugo-de-llanera`.
2. **Do not separate** `datos_contactos.csv` from the executables: the
   program looks for it next to itself (also in parent folders, via
   `--csv PATH`, or the `PAGINAS_LUGO_LLANERA_CSV` environment
   variable). If it is missing, a minimal built-in dataset is used
   (Mayor and Local Police) and a warning is shown.

## Step 3. Daily use (the important part)

### Linux (Java)

```bash
./paginas-amarillas-lugo-de-llanera.sh --listar                    # everything (69 records)
./paginas-amarillas-lugo-de-llanera.sh --buscar lugo               # all things Lugo
./paginas-amarillas-lugo-de-llanera.sh --persona "Eva Perez"       # by person or role
./paginas-amarillas-lugo-de-llanera.sh --categoria Deportes        # by category
./paginas-amarillas-lugo-de-llanera.sh --telefono 985773322        # by phone
./paginas-amarillas-lugo-de-llanera.sh --detalle 30                # record 30 (Local Police)
```

### Windows (.NET)

```bat
buscar-lugo-de-llanera.cmd --listar
buscar-lugo-de-llanera.cmd --buscar policia
buscar-lugo-de-llanera.cmd --persona "Pilar Fernandez"
```

Or directly: `PaginasAmarillasAytoLugoLlanera.exe --buscar cultura`.
The launchers look for the executable in the folder root, in `bin\`
and in `dist\`, and fall back to the .NET project with `dotnet run`
(if you have the SDK).

### Handy tricks

- **No accents needed**: `policia`, `DEPORTES`, `Eva Perez` all work.
  Search ignores case and accents.
- **In `--persona` you don’t need the full name**: every word of your
  query must appear, in any order. “Eva Perez” finds Eva **María Pérez**
  Fernández; “Pilar Fernandez” finds **María Pilar Fernández** Suárez.
- **No options = menu**: 1 list · 2 search text · 3 category ·
  4 person · 5 phone · 0 quit.
- **Export**: `--exportar json out.json` (also `csv`, `txt`, `vcf` to
  import contacts into your phone). After a filter it exports only
  that filter: `--categoria Deportes --exportar vcf deportes.vcf`.
- **Exit codes**: no results → `1`; unknown option → `2`. Handy in scripts.

## Step 4. Testing it works

```bash
bash tests/probar.sh        # Linux: builds and runs ~20 checks
./paginas-amarillas-lugo-de-llanera.sh --probar   # quick built-in test
```

On Windows: `buscar-lugo-de-llanera.cmd --probar` should end with
`PRUEBA: 11/11 checks OK` (Java: 13/13). The built-in test covers
listing, searching with and without accents, searching by person,
category and phone, showing one record, exporting to JSON/VCF, and
the “no results → exit 1” rule.

## Step 5. The GitHub ⇄ GitLab mirror (for developers)

The code lives on GitHub and GitLab at the same time, kept in sync:

- **GitHub → GitLab:** every push triggers the workflow
  `.github/workflows/mirror-a-gitlab.yml` (`git push --mirror`).
- **GitLab → GitHub:** the `mirror-a-github` job in `.gitlab-ci.yml`
  on every pipeline, plus a scheduled mirror every 15 minutes
  (`.github/workflows/espejo-gitlab-a-github-programado.yml`).
- **Locally:** `bash scripts/mirror_push.sh` (pushes the branch to
  both) and `bash scripts/mirror_sync.sh` (two-way; fast-forwards
  whichever side is ahead, merges or warns if they diverge).

Required secrets: `GITLAB_MIRROR_TOKEN` (on GitHub) and
`GITHUB_TOKEN` (on GitLab). If they are missing, the workflows skip
gracefully. Step-by-step verification is in
`docs/MIRROR_VERIFICACION.md`.

## Step 6. Updating the data

Edit `datos_contactos.csv` with any text editor (it is a CSV with `;`
as separator: do not use `;` inside fields). Save as UTF-8. Every
record carries its source in the last column (Contact page, Municipal
Directory, Plenary, BOPA gazette, Transparency…), all verified at
https://www.llanera.es on 2026-12-10. Changes of office-holders
(resignations, inaugurations) are published under “Corporación
Municipal” in Transparency and in the BOPA: check them regularly.
**Always verify the data on the official website before official use.**

## Licence

MIT — see `LICENSE`.
