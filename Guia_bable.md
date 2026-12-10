# Guía didáctica — Páxines Amarilles del Conceyu de Lugo de Llanera

Esta guía enseña, **pasu a pasu y ensin conocimientos previos**, a
instalar, usar y probar el programa en Windows y en Linux. Si solo
quieres usalu, vete al Pasu 3.

## Pasu 0. Qué vas obtener

Un buscador de consola con 69 rexistros del Conceyu de Llanera (el
conceyu de Lugo de Llanera): alcaldesa (**Eva María Pérez Fernández**,
dende'l 20-08-2025), 1ª/2ª/3ª tenencies d'alcaldía, Xunta de Gobiernu
Llocal, les siete conceyalíes delegaes (Facienda y Urbanismu,
Bienestar Social, Infancia y Desarrollu, Mediu Ambiente y Deportes,
Seguridá y Mocedá, Igualdá, Ganadería y Mediu Rural), los grupos
municipales y los 17 conceyales del Plenu 2023-2027, Policía Llocal
(985 773 322), Xulgáu de Paz, Servicios Sociales de Posada y de Lugo,
Axencia de Desarrollu Llocal y de Colocación, Turismu, Cases de
Cultura de Posada y de Lugo, escueles municipales, polideportivos,
centros d'estudios y centros sociales de los pueblos. Todo'l conteníu
vive nun únicu ficheru llexible: `datos_contactos.csv`.

> El conceyu llámase oficialmente **Llanera** (capital: Posada de
> Llanera, Avda. Prudencio González 2, 985 770 007). Lugo de Llanera
> (La Estación / Llugo) ye unu de los sos nucleos, con centros propios
> que tamién atoparás buscando «lugo».

## Pasu 1. Requisitos

| Sistema | Qué precises | Cómo saber si lo tienes |
|---|---|---|
| Linux | Java 17 o superior | `java -version` nuna terminal |
| Windows | El `.exe` ya compiláu de la release, o .NET 10 pa recompilar | `dotnet --version` en CMD/PowerShell |

Si en Linux te falta Java: `sudo apt install default-jdk`.
El `.exe` de Windows de la release ye un únicu ficheru; si Windows te
pide'l runtime, instala «Microsoft .NET Desktop Runtime» dende
https://dotnet.microsoft.com/download .

## Pasu 2. Descomprimir y colocar los ficheros

1. Descomprime'l zip (`PaginasAmarillasAytoLugoLlanera-v1.0.0.zip`) nuna
   carpeta, por exemplu `~/Documentos/paginas-amarillas-ayuntamiento-lugo-de-llanera`.
2. **Nun separes** `datos_contactos.csv` de los executables: el programa
   búscalu xunto a sí mesmu (tamién nes carpetes cimeres, o con
   `--csv RUTA`, o cola variable d'entornu `PAGINAS_LUGO_LLANERA_CSV`).
   Si nun lu atopa, usa unos datos mínimos incorporaos (alcaldesa y
   Policía Llocal) y avísalo.

## Pasu 3. Usu diariu (lo importante)

### Linux (Java)

```bash
./paginas-amarillas-lugo-de-llanera.sh --listar                    # ver todo (69 rexistros)
./paginas-amarillas-lugo-de-llanera.sh --buscar lugo               # todo lo de Lugo de Llanera
./paginas-amarillas-lugo-de-llanera.sh --persona "Eva Perez"       # per persona o cargu
./paginas-amarillas-lugo-de-llanera.sh --categoria Deportes        # per categoría
./paginas-amarillas-lugo-de-llanera.sh --telefono 985773322        # per telefónu
./paginas-amarillas-lugo-de-llanera.sh --detalle 30                # ficha nº 30 (Policía Llocal)
```

### Windows (.NET)

```bat
buscar-lugo-de-llanera.cmd --listar
buscar-lugo-de-llanera.cmd --buscar policia
buscar-lugo-de-llanera.cmd --persona "Pilar Fernandez"
```

O direutamente: `PaginasAmarillasAytoLugoLlanera.exe --buscar cultura`.
Los llanzadores busquen l'executable na raíz de la carpeta, en `bin\`
y en `dist\`, y si nun hai executable usen el proyeutu .NET con
`dotnet run` (si tienes el SDK instaláu).

### Trucos que convién saber

- **Ensin acentos tamién funciona**: `policia`, `DEPORTES`, `Eva Perez`
  dan lo mismo. La busca ignora mayúscules y acentos.
- **En `--persona` nun fai falta'l nome completu**: basta con que
  toles pallabres apaezan en cualquier orden. «Eva Perez» atopa a Eva
  **María Pérez** Fernández; «Pilar Fernandez» a **María Pilar
  Fernández** Suárez.
- **Ensin opciones = menú**: 1 llistar · 2 buscar testu · 3 categoría ·
  4 persona · 5 telefónu · 0 salir.
- **Esportar**: `--exportar json salida.json` (tamién `csv`, `txt`,
  `vcf` pa importar contautos nel móvil). Si va tres un filtru,
  esporta solo esi filtru: `--categoria Deportes --exportar vcf deportes.vcf`.
- **Errores**: ensin resultaos sale con códigu `1`; opción desconocida,
  con códigu `2`. Útil en scripts.

## Pasu 4. Probar que funciona

```bash
bash tests/probar.sh        # Linux: compila y fai ~20 comprobaciones
./paginas-amarillas-lugo-de-llanera.sh --probar   # prueba interna rápida
```

En Windows: `buscar-lugo-de-llanera.cmd --probar` debe acabar en
`PRUEBA: 11/11 checks OK` (Java: 13/13). La prueba interna comprueba
llistar, buscar con y ensin acentos, buscar per persona, per categoría,
per telefónu, el detalle d'un rexistru, esportar a JSON/VCF y que
«ensin resultaos» sale con códigu 1.

## Pasu 5. L'espejo GitHub ⇄ GitLab (pa quien desarrolle)

El códigu vive en GitHub y GitLab a la vez, sincronizaos:

- **GitHub → GitLab:** cada push dispara'l workflow
  `.github/workflows/mirror-a-gitlab.yml` (`git push --mirror`).
- **GitLab → GitHub:** el job `mirror-a-github` de `.gitlab-ci.yml` en
  cada pipeline, más un espejo programáu cada 15 minutos
  (`.github/workflows/espejo-gitlab-a-github-programado.yml`).
- **En local:** `bash scripts/mirror_push.sh` (xube la rama a dambos) y
  `bash scripts/mirror_sync.sh` (bidireccional; si GitLab va per delantre
  empuja a GitHub, si va GitHub empuja a GitLab, y si diverxen crea una
  fusión o avísalo si hai conflictos).

Los secretos necesarios son `GITLAB_MIRROR_TOKEN` (GitHub) y
`GITHUB_TOKEN` (GitLab). Si falten, los workflows omítense ensin fallar.
La verificación pasu a pasu ta en `docs/MIRROR_VERIFICACION.md`.

## Pasu 6. Anovar los datos

Edita `datos_contactos.csv` con cualquier editor de testu (ye un CSV
con `;` como separador: nun uses `;` dientro de los campos). Guarda
como UTF-8. Cada rexistru lleva la so fonte na última columna
(contauto, direutoriu municipal, Plenu, BOPA, Tresparencia…), todo
verificáu en https://www.llanera.es el 2026-12-10. Los camudamientos
de cargos (renuncies, tomes de posesión) publíquense na sección
«Corporación Municipal» de Tresparencia y nel BOPA: revísalos
periódicamente. **Verifica siempre los datos na web oficial enantes
d'un usu oficial.**

## Llicencia

MIT — ver `LICENSE`.
