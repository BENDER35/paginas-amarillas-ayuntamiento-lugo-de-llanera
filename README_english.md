# Yellow Pages of the Lugo de Llanera Town Council

A command-line search tool for the **contact details and reference
people** of the Llanera Town Council (Asturias, Spain) — the municipality
to which **Lugo de Llanera** (La Estación / Llugo) belongs. The main
office is the Casa Consistorial in Posada de Llanera (Avenida Prudencio
González, 2, 33424 Posada · +34 985 770 007 · https://www.llanera.es),
with Mayor **Eva María Pérez Fernández** (since 20-08-2025), her deputy
mayors, the seven delegated departments, all 17 councillors of the
2023-2027 council and the municipal services and centres directory
(Lugo culture house, José Martínez Sierra sports centre, Lugo social
services, village social centres…): **69 records**.

- **Windows:** **.NET** version (`PaginasAmarillasAytoLugoLlanera.exe`, `buscar-lugo-de-llanera.cmd`)
- **Linux:** **Java** version (`PaginasAmarillasLugoLlanera.jar`, `paginas-amarillas-lugo-de-llanera.sh`)

> Languages: [Español](README.md) · [English](README_english.md) ·
> [Euskera](README_euskera.md) · [Bable / Asturian](README_bable.md)
> — Full didactic guides in `Guia_espanol.md`, `Guia_english.md`,
> `Guia_euskera.md` and `Guia_bable.md`.

## Quick start

```bash
# Linux (Java)
./paginas-amarillas-lugo-de-llanera.sh --listar                  # list every contact
./paginas-amarillas-lugo-de-llanera.sh --buscar policia          # search all fields
./paginas-amarillas-lugo-de-llanera.sh --persona "Eva Perez"     # accents/middle names optional
./paginas-amarillas-lugo-de-llanera.sh --categoria Deportes
./paginas-amarillas-lugo-de-llanera.sh --telefono 985770007
./paginas-amarillas-lugo-de-llanera.sh --detalle 30              # Local Police
./paginas-amarillas-lugo-de-llanera.sh --exportar json contactos.json
./paginas-amarillas-lugo-de-llanera.sh --probar                  # built-in self-test
```

```bat
:: Windows (.NET)
buscar-lugo-de-llanera.cmd --listar
buscar-lugo-de-llanera.cmd --buscar lugo
buscar-lugo-de-llanera.cmd --persona "Pilar Fernandez"
buscar-lugo-de-llanera.cmd --probar
```

With no options it starts an **interactive menu** (1-5, 0 to quit).
Options: `--listar/-l`, `--buscar/-b <text>`, `--categoria <text>`,
`--persona <text>`, `--telefono <text>`, `--detalle <id>`,
`--exportar <txt|csv|json|vcf> <path>`, `--csv <path>`,
`--probar/--test`, `--version/-v`, `--ayuda/-h`.
Search is case- and accent-insensitive; for `--persona` every word in
your query just has to appear somewhere (e.g. “Eva Perez” finds Eva
María Pérez Fernández). Exit code `1` = no results, `2` = usage/error.

## Data

`datos_contactos.csv` (69 records). Public sources verified on
2026-12-10 at the official website **https://www.llanera.es**: Contact
page, Municipal Directory, “Pleno y organización municipal”,
“Corporación Municipal” (Transparency) and the Official Gazette of
Asturias (BOPA) No. 200 of 17-X-2025 (deputy mayors, Local Government
Board and delegated councillors, resolutions of 06-10-2025). Recent
changes are included: Mayor Eva María Pérez Fernández (plenary of
20-08-2025, after Gerardo Sanz Pérez resigned), Beatriz Ruiz Rincón
and David del Pozo Robledo (02-10-2025), Susana López Álvarez for the
PP (05-03-2026) and Olaya Asusta Alves for Vox (01-10-2026). Where no
direct number is published, the switchboard 985 770 007 is given.
**Always check https://www.llanera.es before any official use**;
office-holders can change when new appointments are published.

> Name note: the municipality’s official name is **Llanera** (capital:
> Posada de Llanera); Lugo de Llanera is one of its main parishes/
> settlements (La Estación), with its own centres in the directory
> (Lugo culture house, Santi Cazorla sports complex, Lugo social
> services…). The program is named, as requested, “Páginas Amarillas
> del Ayuntamiento de Lugo de Llanera” (Yellow Pages of the Lugo de
> Llanera Town Council).

## Building

```bash
bash scripts/compilar.sh     # Java (.jar) + .NET win-x64 if the SDK is present
bash tests/probar.sh         # full automated test (Java + .NET)
bash scripts/crear_release.sh 1.0.0   # dist/PaginasAmarillasAytoLugoLlanera-v1.0.0.zip
```

## GitHub ⇄ GitLab mirror

GitHub: https://github.com/BENDER35/paginas-amarillas-ayuntamiento-lugo-de-llanera ·
GitLab: https://gitlab.com/BENDER_5000/paginas-amarillas-ayuntamiento-lugo-de-llanera

Automatic two-way mirror: GitHub workflow `GitHub → GitLab`
(`.github/workflows/mirror-a-gitlab.yml`), GitLab CI job
`GitLab → GitHub` (`.gitlab-ci.yml`) and a scheduled mirror every
15 minutes (`espejo-gitlab-a-github-programado.yml`). Locally:
`scripts/mirror_push.sh` and `scripts/mirror_sync.sh`. Details and
test evidence in `docs/MIRROR_VERIFICACION.md`.

## Licence

MIT — see `LICENSE`.

---

## Legal notice

- **Unofficial nature:** This is a citizen, information-only initiative, with no affiliation to the administration, body or company whose data are collected here. It is not an official service or processing channel.
- **Accuracy and updates:** The data come from public, official sources where stated, but may contain errors or become outdated without prior notice. Always verify the information at the official source before any official or relevant use.
- **Personal data:** Only public contact data are included (public offices, switchboard/service phone numbers and institutional websites). If you are an affected person and wish to request correction, updating or deletion of your data, please open an issue in this repository or contact the project owner. Processing complies with Regulation (EU) 2016/679 (GDPR) and Spanish Organic Law 3/2018 (LOPDGDD).
- **Intellectual property and reuse:** The code is distributed under the licence stated in `LICENSE`, if any. Third-party data and content belong to their respective owners and must be reused in accordance with the terms published by each source (for example, open data terms or the ODbL licence where applicable).
- **Liability:** The author is not liable for how the information is used, for damage arising from decisions based on it, or for the content of linked sites. Using this project implies acceptance of this notice.
- **Emergencies and submitting CVs:** Do not use the phone numbers, email addresses or postal addresses in this directory for emergencies or to send your CV to the human resources department of any body or company listed here. In an emergency call 112 or contact the relevant official service directly, and to submit your CV use only the official employment channels of each body or company. This project is only an information directory and is not an official channel for assistance, processing or staff recruitment.

<!-- email-linkedin-v1.1.0 -->
## Search by email and LinkedIn (v1.1.0, 2026-12-13)

Every database in this series supports searching by email address and by LinkedIn account. Common dependency-free tool:

```bash
python3 buscar_contactos.py --email text
python3 buscar_contactos.py --linkedin company
python3 buscar_contactos.py --con-email
python3 buscar_contactos.py --con-linkedin
```

The `email_verificacion` column shows each email's status (`ok_mx`, `sintaxis_ok_sin_mx`, `sintaxis_invalida`, `sin_correo_publicado`) and the `linkedin` column holds the verified corporate page when one exists. Per-repository detail: `VERIFICACION_EMAIL_LINKEDIN_2026-12-13.md`.
