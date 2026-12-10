# Lugoko Llanerako Udalaren Orri Horiak

Llanerako Udaleko (Asturias) **kontaktu-datuak eta erreferentziazko
pertsonak** bilatzeko kontsola-programa da hau. Llanerako kontzejua da
**Lugo de Llanera** (La Estación / Llugo) dagokion udalerria. Egoitza
nagusia Posada de Llanerako Udaletxean dago (Avenida Prudencio
González, 2, 33424 Posada · 985 770 007 · https://www.llanera.es);
alkatesa **Eva María Pérez Fernández** da (2025-08-20tik), eta harekin
daude alkateordeak, delegatutako zazpi sailak, 2023-2027ko Osoko
Bilkurako 17 zinegotziak eta udal-zerbitzu eta -zentroen direktorioa
(Lugoko Kultur Etxea, José Martínez Sierra kiroldegia, Lugoko Gizarte
Zerbitzuak, herrietako gizarte-zentroak…): **69 erregistro**.

- **Windows:** **.NET** bertsioa (`PaginasAmarillasAytoLugoLlanera.exe`, `buscar-lugo-de-llanera.cmd`)
- **Linux:** **Java** bertsioa (`PaginasAmarillasLugoLlanera.jar`, `paginas-amarillas-lugo-de-llanera.sh`)

> Hizkuntzak: [Español](README.md) · [English](README_english.md) ·
> [Euskara](README_euskera.md) · [Bable / Asturiano](README_bable.md)
> — Gida didaktiko osoak: `Guia_espanol.md`, `Guia_english.md`,
> `Guia_euskera.md` eta `Guia_bable.md`.

## Erabilera azkarra

```bash
# Linux (Java)
./paginas-amarillas-lugo-de-llanera.sh --listar                  # kontaktu guztiak
./paginas-amarillas-lugo-de-llanera.sh --buscar policia          # edozein eremutan bilatu
./paginas-amarillas-lugo-de-llanera.sh --persona "Eva Perez"     # azenturik gabe eta bigarren izenik gabe ere balio du
./paginas-amarillas-lugo-de-llanera.sh --categoria Deportes
./paginas-amarillas-lugo-de-llanera.sh --telefono 985770007
./paginas-amarillas-lugo-de-llanera.sh --detalle 30              # Udaltzaingoa
./paginas-amarillas-lugo-de-llanera.sh --exportar json contactos.json
./paginas-amarillas-lugo-de-llanera.sh --probar                  # barneko proba automatikoa
```

```bat
:: Windows (.NET)
buscar-lugo-de-llanera.cmd --listar
buscar-lugo-de-llanera.cmd --buscar lugo
buscar-lugo-de-llanera.cmd --persona "Pilar Fernandez"
buscar-lugo-de-llanera.cmd --probar
```

Aukerarik gabe **menu interaktiboa** irekitzen da (1-5, 0 irten).
Aukerak: `--listar/-l`, `--buscar/-b <testua>`, `--categoria <testua>`,
`--persona <testua>`, `--telefono <testua>`, `--detalle <id>`,
`--exportar <txt|csv|json|vcf> <bidea>`, `--csv <bidea>`,
`--probar/--test`, `--version/-v`, `--ayuda/-h`.
Bilaketak kasua eta azentuak baztertzen ditu; `--persona` aukeran
nahikoa da zure kontsultako hitz guztiak agertzea (adib. «Eva Perez»
Eva María Pérez Fernández da). Irteera-kodea `1` = emaitzarik ez,
`2` = erabilera/errorea.

## Datuak

`datos_contactos.csv` (69 erregistro). Iturri publikoz egiaztatuak
2026-12-10ean **https://www.llanera.es** webgune ofizialean: Harreman
orria, Udal Direktorioa, «Pleno y organización municipal»,
«Corporación Municipal» (Gardentasuna) eta Asturiasko Aldizkari
Ofizialeko (BOPA) 200. zenbakia, 2025-X-17koa (alkateordetzak,
Gobernu Batzordea eta zinegotzi delegatuak, 2025-10-06ko ebazpenak).
Azken aldaketak ere sartuta daude: alkatesa Eva María Pérez Fernández
(2025-08-20ko Osoko Bilkura, Gerardo Sanz Pérezek dimisioa eman
ondoren), Beatriz Ruiz Rincón eta David del Pozo Robledo
(2025-10-02), Susana López Álvarez PPren aldetik (2026-03-05) eta
Olaya Asusta Alves Voxen aldetik (2026-10-01). Telefono zuzenik
argitaratuta ez badago, 985 770 007 zentrala adierazten da.
**Egiaztatu beti https://www.llanera.es helbidean erabilera
ofizialaren aurretik**; karguak alda daitezke izendapen berriekin.

> Izenari buruzko oharra: kontzejuaren izen ofiziala **Llanera** da
> (hiriburua: Posada de Llanera); Lugo de Llanera bere parrokia/herri
> nagusietako bat da (La Estación), eta direktorioan bere zentroak
> ditu (Lugoko Kultur Etxea, Santi Cazorla Kirol Konplexua, Lugoko
> Gizarte Zerbitzuak…). Programak eskatutako izena du: «Páginas
> Amarillas del Ayuntamiento de Lugo de Llanera».

## Konpilatu

```bash
bash scripts/compilar.sh     # Java (.jar) + .NET win-x64 SDKa badago
bash tests/probar.sh         # proba automatiko osoa (Java + .NET)
bash scripts/crear_release.sh 1.0.0   # dist/PaginasAmarillasAytoLugoLlanera-v1.0.0.zip
```

## GitHub ⇄ GitLab ispilua

GitHub: https://github.com/BENDER35/paginas-amarillas-ayuntamiento-lugo-de-llanera ·
GitLab: https://gitlab.com/BENDER_5000/paginas-amarillas-ayuntamiento-lugo-de-llanera

Bi norabideko ispilu automatikoa: GitHub workflow `GitHub → GitLab`
(`.github/workflows/mirror-a-gitlab.yml`), GitLab CI lanpostua
`GitLab → GitHub` (`.gitlab-ci.yml`) eta 15 minutuko ispilua
(`espejo-gitlab-a-github-programado.yml`). Tokian tokikoa:
`scripts/mirror_push.sh` eta `scripts/mirror_sync.sh`. Xehetasunak eta
proben frogak `docs/MIRROR_VERIFICACION.md` dokumentuan.

## Lizentzia

MIT — ikusi `LICENSE`.
