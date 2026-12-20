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

---

## Aviso legal

- **Carácter no oficial:** Este proyecto es una iniciativa ciudadana e informativa, sin vinculación con la administración, organismo o empresa cuyos datos se recopilan. No es un canal oficial de atención ni de tramitación.
- **Veracidad y actualización:** Los datos proceden de fuentes públicas y oficiales cuando así se indica, pero pueden contener errores o quedar desactualizados sin previo aviso. Verifica siempre la información en la fuente oficial antes de cualquier uso oficial o relevante.
- **Datos personales:** Solo se incluyen datos de contacto públicos (cargos, teléfonos de centralita/servicios y webs institucionales). Si eres una persona afectada y quieres solicitar la corrección, actualización o eliminación de tus datos, abre un *issue* en este repositorio o contacta con la persona titular del proyecto. El tratamiento se realiza conforme al Reglamento (UE) 2016/679 (RGPD) y la Ley Orgánica 3/2018 (LOPDGDD).
- **Propiedad intelectual y reutilización:** El código se distribuye bajo la licencia indicada en `LICENSE`, si existe. Los datos y contenidos de terceros pertenecen a sus respectivos titulares y deben reutilizarse respetando las condiciones publicadas por cada fuente (por ejemplo, términos de *open data* o licencia ODbL cuando proceda).
- **Responsabilidad:** La persona autora no responde del uso que se haga de la información ni de los daños derivados de decisiones tomadas basándose en ella, ni de los contenidos de los sitios enlazados. El uso de este proyecto implica aceptar este aviso.
- **Emergencias y envío de currículums:** No utilices los teléfonos, correos electrónicos ni direcciones de este directorio para casos de emergencia ni para enviar tu currículum al departamento de recursos humanos de ningún organismo o empresa. En caso de emergencia llama al 112 o contacta directamente con el servicio oficial correspondiente, y para enviar tu currículum utiliza únicamente los canales oficiales de empleo de cada organismo o empresa. Este proyecto es solo un directorio informativo y no es un canal oficial de atención, tramitación ni selección de personal.

<!-- email-linkedin-v1.1.0 -->
## Búsqueda por correo y LinkedIn (v1.1.0, 2026-12-13)

Todas las bases de datos de esta serie aceptan búsqueda por correo electrónico y por cuenta de LinkedIn. Herramienta común sin dependencias:

```bash
python3 buscar_contactos.py --email texto
python3 buscar_contactos.py --linkedin empresa
python3 buscar_contactos.py --con-email
python3 buscar_contactos.py --con-linkedin
```

La columna `email_verificacion` indica el estado de cada correo (`ok_mx`, `sintaxis_ok_sin_mx`, `sintaxis_invalida`, `sin_correo_publicado`) y la columna `linkedin` contiene la página corporativa verificada cuando existe. Detalle por repositorio: `VERIFICACION_EMAIL_LINKEDIN_2026-12-13.md`.

---

## Versión para Linux de bajos recursos / equipos antiguos (release aparte)

Se publica una release separada **`v2026.12.20-lowres`** pensada para equipos con pocos recursos o hardware antiguo.

### Qué incluye (cuando aplica)
- `*-lowres-linux-x86_64.zip` / `.tar.gz`: paquete portable para Linux (incluye scripts `.py`/`.sh`, `.jar` Java si existe, y datos). Funciona en PCs antiguos con Linux 32/64-bit y pocos recursos.
- `*_lowres_amd64.deb`: paquete Debian/Ubuntu (amd64) que instala el contenido en `/opt/<app>/` y un lanzador en `/usr/local/bin/`.
- Para repos con Java: se incluye JAR ejecutable (`java -jar ...`) compatible con JRE 8+ (apto para equipos antiguos).
- Para repos con Python: script ejecutable con Python 3 (sin dependencias pesadas).
- Para repos con .NET: se incluye código fuente y se recomienda la build framework-dependent para bajo consumo; binarios self-contained solo en arquitecturas soportadas.

### Recomendaciones para equipos antiguos / bajos recursos
- Linux: usar el `.deb` o el `.tar.gz` portable. Preferir el JAR/script (mínimo consumo de RAM).
- Windows antiguo: usar el `.jar` con JRE 8+ o el `.exe` si se incluye.
- Evitar ejecutar varias búsquedas en paralelo; usar `--help` para opciones de límite.
- No requiere GPU ni servicios en segundo plano.
