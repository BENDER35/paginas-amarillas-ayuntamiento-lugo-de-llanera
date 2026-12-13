# Páxines Amarilles del Conceyu de Lugo de Llanera

Buscador en consola de **datos de contauto y persones de referencia**
del Conceyu de Llanera (Asturies), el conceyu al que pertenez **Lugo
de Llanera** (La Estación / Llugo). La sede principal ye la Casa
Consistorial de Posada de Llanera (Avenida Prudencio González, 2,
33424 Posada · 985 770 007 · https://www.llanera.es), cola alcaldesa
**Eva María Pérez Fernández** (dende'l 20-08-2025), les tenencies
d'alcaldía, les siete conceyalíes delegaes, los 17 conceyales del
Plenu 2023-2027 y el direutoriu de servicios y centros municipales
(Casa de Cultura de Lugo, Polideportivu José Martínez Sierra,
Servicios Sociales de Lugo, centros sociales de los pueblos…):
**69 rexistros**.

- **Windows:** versión **.NET** (`PaginasAmarillasAytoLugoLlanera.exe`, `buscar-lugo-de-llanera.cmd`)
- **Linux:** versión **Java** (`PaginasAmarillasLugoLlanera.jar`, `paginas-amarillas-lugo-de-llanera.sh`)

> Idiomes: [Español](README.md) · [English](README_english.md) ·
> [Euskera](README_euskera.md) · [Bable / Asturianu](README_bable.md)
> — Guíes didáctiques completes en `Guia_espanol.md`, `Guia_english.md`,
> `Guia_euskera.md` y `Guia_bable.md`.

## Usu rápidu

```bash
# Linux (Java)
./paginas-amarillas-lugo-de-llanera.sh --listar                  # tolos contautos
./paginas-amarillas-lugo-de-llanera.sh --buscar policia          # testu en cualquier campu
./paginas-amarillas-lugo-de-llanera.sh --persona "Eva Perez"     # ensin acentos y ensin segundu nome tamién val
./paginas-amarillas-lugo-de-llanera.sh --categoria Deportes
./paginas-amarillas-lugo-de-llanera.sh --telefono 985770007
./paginas-amarillas-lugo-de-llanera.sh --detalle 30              # Policía Llocal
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

Ensin opciones entra en **manera interactiva** (menú 1-5, 0 salir).
Opciones: `--listar/-l`, `--buscar/-b <testu>`, `--categoria <testu>`,
`--persona <testu>`, `--telefono <testu>`, `--detalle <id>`,
`--exportar <txt|csv|json|vcf> <ruta>`, `--csv <ruta>`,
`--probar/--test`, `--version/-v`, `--ayuda/-h`.
La busca ignora mayúscules y acentos; en `--persona` basta con que
toles pallabres apaezan (p. ex. «Eva Perez» atopa a Eva María Pérez
Fernández). Códigu de salida `1` = ensin resultaos, `2` = usu/error.

## Datos

`datos_contactos.csv` (69 rexistros). Fontes públiques verificaes el
2026-12-10 na web oficial **https://www.llanera.es**: páxina de
Contauto, Direutoriu municipal, «Plenu y organización municipal»,
«Corporación Municipal» (Tresparencia) y los anuncios del BOPA n.º 200
del 17-X-2025 (tenencies d'alcaldía, Xunta de Gobiernu Local y
conceyales delegaos, resoluciones del 06-10-2025). Inclúi los camudamientos
recentes: alcaldesa Eva María Pérez Fernández (Plenu del 20-08-2025,
tres la renuncia de Gerardo Sanz Pérez), Beatriz Ruiz Rincón y David del
Pozo Robledo (02-10-2025), Susana López Álvarez pol PP (05-03-2026)
y Olaya Asusta Alves por Vox (01-10-2026). Si un telefónu directu nun
consta publicáu, apaez la centralina 985 770 007. **Verifica siempre en
https://www.llanera.es enantes d'un usu oficial**; los cargos pueden
camudar con nuevos nomamientos.

> Nota de nome: el conceyu oficial ye **Llanera** (capital: Posada de
> Llanera); Lugo de Llanera ye una de les sos parroquies/nucleos
> principales (La Estación), con centros propios nel direutoriu (Casa
> de Cultura de Lugo, Complexu Deportivu Santi Cazorla, Servicios
> Sociales de Lugo…). El programa llámase como pedisti: «Páxines
> Amarilles del Conceyu de Lugo de Llanera».

## Compilar

```bash
bash scripts/compilar.sh     # Java (.jar) + .NET win-x64 si hay SDK
bash tests/probar.sh         # prueba automática completa (Java + .NET)
bash scripts/crear_release.sh 1.0.0   # dist/PaginasAmarillasAytoLugoLlanera-v1.0.0.zip
```

## Espejo GitHub ⇄ GitLab

GitHub: https://github.com/BENDER35/paginas-amarillas-ayuntamiento-lugo-de-llanera ·
GitLab: https://gitlab.com/BENDER_5000/paginas-amarillas-ayuntamiento-lugo-de-llanera

Espejo bidireccional automáticu: workflow de GitHub `GitHub → GitLab`
(`.github/workflows/mirror-a-gitlab.yml`), job de GitLab CI
`GitLab → GitHub` (`.gitlab-ci.yml`) y espejo programáu cada 15 min
(`espejo-gitlab-a-github-programado.yml`). En local:
`scripts/mirror_push.sh` y `scripts/mirror_sync.sh`. Detalle y pruebes
en `docs/MIRROR_VERIFICACION.md`.

## Llicencia

MIT — ver `LICENSE`.

---

## Avisu llegal

- **Carácter non oficial:** Esti proyeutu ye una iniciativa ciudadana ya informativa, ensin vinculación cola alministración, organismu o empresa de la que se recueyen los datos. Nun ye un canal oficial d'atención nin de tramitación.
- **Veracidá y actualización:** Los datos vienen de fontes públiques y oficiales cuando asina s'indica, pero pueden contener fallos o quedar desactualizaos ensin preavisu. Verifica siempre la información na fonte oficial enantes de cualquier usu oficial o relevante.
- **Datos personales:** Solo s'inclúin datos de contautu públicos (cargos, teléfonos de centralina/servicios y webs institucionales). Si yes una persona afeutada y quies solicitar la correición, actualización o eliminación de los tos datos, abre un *issue* nesti repositoriu o contauta cola persona titular del proyeutu. El tratamientu realízase conforme al Reglamentu (UE) 2016/679 (RGPD) y la Llei Orgánica 3/2018 (LOPDGDD).
- **Propiedá intelectual y reutilización:** El códigu distribúise baxo la llicencia indicada en `LICENSE`, si esiste. Los datos y conteníos de terceros pertenecen a los sos correspondientes titulares y tienen que reutilizase respetando les condiciones publicaes por cada fonte (por exemplu, términos d'*open data* o llicencia ODbL cuando proceda).
- **Responsabilidá:** La persona autora nun responde del usu que se faiga de la información nin de los daños derivaos de decisiones tomaes basándose nella, nin de los conteníos de los sitios enllazaos. L'usu d'esti proyeutu implica aceptar esti avisu.
- **Emerxencies y unviu de currículums:** Nun uses los teléfonos, correos electrónicos nin direiciones d'esti direutoriu pa casos d'emerxencia nin pa unviar el tos currículum al departamentu de recursos humanos de nengún organismu nin empresa. Nuna emerxencia llama al 112 o contauta direutamente col serviciu oficial correspondiente, y pa unviar el tos currículum usa namái los canales oficiales d'emplegu de cada organismu o empresa. Esti proyeutu ye namái un direutoriu informativu y nun ye un canal oficial d'atención, tramitación nin selección de personal.

<!-- email-linkedin-v1.1.0 -->
## Busca por corréu electrónicu y LinkedIn (v1.1.0, 2026-12-13)

Toles les bases de datos d'esta serie acepten busca por corréu electrónicu y por cuenta de LinkedIn. Ferramienta común ensin dependencies:

```bash
python3 buscar_contactos.py --email testu
python3 buscar_contactos.py --linkedin empresa
python3 buscar_contactos.py --con-email
python3 buscar_contactos.py --con-linkedin
```

La columna `email_verificacion` amuesa l'estáu de cada corréu (`ok_mx`, `sintaxis_ok_sin_mx`, `sintaxis_invalida`, `sin_correo_publicado`) y la columna `linkedin` contién la páxina corporativa verificada cuando esiste. Detalle por repositoriu: `VERIFICACION_EMAIL_LINKEDIN_2026-12-13.md`.
