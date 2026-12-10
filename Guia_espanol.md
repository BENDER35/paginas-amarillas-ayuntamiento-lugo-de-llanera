# Guía didáctica — Páginas Amarillas del Ayuntamiento de Lugo de Llanera

Esta guía enseña, **paso a paso y sin conocimientos previos**, a
instalar, usar y probar el programa en Windows y en Linux. Si solo
quieres usarlo, ve al Paso 3.

## Paso 0. Qué vas a obtener

Un buscador de consola con 69 registros del Ayuntamiento de Llanera
(el concejo de Lugo de Llanera): alcaldesa (**Eva María Pérez
Fernández**, desde el 20-08-2025), 1.ª/2.ª/3.ª tenencias de alcaldía,
Junta de Gobierno Local, las siete concejalías delegadas (Hacienda y
Urbanismo, Bienestar Social, Infancia y Desarrollo, Medio Ambiente y
Deportes, Seguridad y Juventud, Igualdad, Ganadería y Medio Rural),
los grupos municipales y los 17 concejales del Pleno 2023-2027,
Policía Local (985 773 322), Juzgado de Paz, Servicios Sociales de
Posada y de Lugo, Agencia de Desarrollo Local y de Colocación,
Turismo, Casas de Cultura de Posada y de Lugo, escuelas municipales,
polideportivos, centros de estudios y centros sociales de los pueblos.
Todo el contenido vive en un único fichero legible:
`datos_contactos.csv`.

> El concejo se llama oficialmente **Llanera** (capital: Posada de
> Llanera, Avda. Prudencio González 2, 985 770 007). Lugo de Llanera
> (La Estación / Llugo) es uno de sus núcleos, con centros propios que
> también encontrarás buscando «lugo».

## Paso 1. Requisitos

| Sistema | Qué necesitas | Cómo saber si lo tienes |
|---|---|---|
| Linux | Java 17 o superior | `java -version` en una terminal |
| Windows | El `.exe` ya compilado de la release, o .NET 10 para recompilar | `dotnet --version` en CMD/PowerShell |

Si en Linux te falta Java: `sudo apt install default-jdk`.
El `.exe` de Windows de la release es un único fichero; si Windows te
pide el runtime, instala «Microsoft .NET Desktop Runtime» desde
https://dotnet.microsoft.com/download .

## Paso 2. Descomprimir y colocar los ficheros

1. Descomprime el zip (`PaginasAmarillasAytoLugoLlanera-v1.0.0.zip`) en
   una carpeta, por ejemplo `~/Documentos/paginas-amarillas-ayuntamiento-lugo-de-llanera`.
2. **No separes** `datos_contactos.csv` de los ejecutables: el programa
   lo busca junto a sí mismo (también en las carpetas superiores, o con
   `--csv RUTA`, o con la variable de entorno
   `PAGINAS_LUGO_LLANERA_CSV`). Si no lo encuentra, usa unos datos
   mínimos incorporados (alcaldesa y Policía Local) y avisa.

## Paso 3. Uso diario (lo importante)

### Linux (Java)

```bash
./paginas-amarillas-lugo-de-llanera.sh --listar                    # ver todo (69 registros)
./paginas-amarillas-lugo-de-llanera.sh --buscar lugo               # todo lo de Lugo de Llanera
./paginas-amarillas-lugo-de-llanera.sh --persona "Eva Perez"       # por persona o cargo
./paginas-amarillas-lugo-de-llanera.sh --categoria Deportes        # por categoría
./paginas-amarillas-lugo-de-llanera.sh --telefono 985773322        # por teléfono
./paginas-amarillas-lugo-de-llanera.sh --detalle 30                # ficha nº 30 (Policía Local)
```

### Windows (.NET)

```bat
buscar-lugo-de-llanera.cmd --listar
buscar-lugo-de-llanera.cmd --buscar policia
buscar-lugo-de-llanera.cmd --persona "Pilar Fernandez"
```

O directamente: `PaginasAmarillasAytoLugoLlanera.exe --buscar cultura`.
Los lanzadores buscan el ejecutable en la raíz de la carpeta, en `bin\`,
en `dist\` y, si no hay ejecutable, usan el proyecto .NET con
`dotnet run` (si tienes el SDK instalado).

### Trucos que conviene saber

- **Sin acentos también funciona**: `policia`, `DEPORTES`, `Eva Perez`
  dan lo mismo. La búsqueda ignora mayúsculas y acentos.
- **En `--persona` no hace falta el nombre completo**: basta con que
  todas las palabras aparezcan en cualquier orden. «Eva Perez»
  encuentra a Eva **María Pérez** Fernández; «Pilar Fernandez» a
  **María Pilar Fernández** Suárez.
- **Sin opciones = menú**: 1 listar · 2 buscar texto · 3 categoría ·
  4 persona · 5 teléfono · 0 salir.
- **Exportar**: `--exportar json salida.json` (también `csv`, `txt`,
  `vcf` para importar contactos en el móvil). Si va tras un filtro,
  exporta solo ese filtro: `--categoria Deportes --exportar vcf deportes.vcf`.
- **Errores**: sin resultados sale con código `1`; opción desconocida,
  con código `2`. Útil en scripts.

## Paso 4. Probar que funciona

```bash
bash tests/probar.sh        # Linux: compila y hace ~20 comprobaciones
./paginas-amarillas-lugo-de-llanera.sh --probar   # prueba interna rápida
```

En Windows: `buscar-lugo-de-llanera.cmd --probar` debe terminar en
`PRUEBA: 11/11 checks OK` (Java: 13/13). La prueba interna comprueba
listar, buscar con y sin acentos, buscar por persona, por categoría,
por teléfono, el detalle de un registro, exportar a JSON/VCF y que
«sin resultados» sale con código 1.

## Paso 5. El espejo GitHub ⇄ GitLab (para quien desarrolle)

El código vive en GitHub y GitLab a la vez, sincronizados:

- **GitHub → GitLab:** cada push dispara el workflow
  `.github/workflows/mirror-a-gitlab.yml` (`git push --mirror`).
- **GitLab → GitHub:** el job `mirror-a-github` de `.gitlab-ci.yml` en
  cada pipeline, más un espejo programado cada 15 minutos
  (`.github/workflows/espejo-gitlab-a-github-programado.yml`).
- **En local:** `bash scripts/mirror_push.sh` (sube la rama a ambos) y
  `bash scripts/mirror_sync.sh` (bidireccional; si GitLab va por
  delante empuja a GitHub, si va GitHub empuja a GitLab, y si divergen
  crea una fusión o avisa si hay conflictos).

Los secretos necesarios son `GITLAB_MIRROR_TOKEN` (GitHub) y
`GITHUB_TOKEN` (GitLab). Si faltan, los workflows se omiten sin fallar.
La verificación paso a paso está en `docs/MIRROR_VERIFICACION.md`.

## Paso 6. Actualizar los datos

Edita `datos_contactos.csv` con cualquier editor de texto (es un CSV
con `;` como separador: no uses `;` dentro de los campos). Guarda como
UTF-8. Cada registro lleva su fuente en la última columna
(contacto, directorio municipal, Pleno, BOPA, Transparencia…), todo
verificado en https://www.llanera.es el 2026-12-10. Los cambios de
cargos (renuncias, tomas de posesión) se publican en la sección
«Corporación Municipal» de Transparencia y en el BOPA: revísalos
periódicamente. **Verifica siempre los datos en la web oficial antes
de un uso oficial.**

## Licencia

MIT — ver `LICENSE`.
