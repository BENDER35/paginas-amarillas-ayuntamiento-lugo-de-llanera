# Gida didaktikoa — Lugoko Llanerako Udalaren Orri Horiak

Gida honek **urratsez urrats eta aurreko ezagutzarik gabe** irakasten
dizu programa Windows-en eta Linux-en instalatzen, erabiltzen eta
probatzen. Erabili besterik nahi baduzu, joan 3. urratsera.

## 0. urratsa. Zer lortzen duzun

Kontsola-bilatzailea 69 erregistrorekin Llanerako Udaletik (Lugo de
Llanerako kontzejua): alkatesa (**Eva María Pérez Fernández**,
2025-08-20tik), 1./2./3. alkateordeak, Gobernu Batzordea,
delegatutako zazpi sailak (Ogasuna eta Hirigintza, Gizarte Ongizatea,
Haurtzaroa eta Garapen Ekonomikoa, Ingurumena eta Kirola,
Segurtasuna eta Gazteria, Berdintasuna, Abeltzaintza eta Landa
Ingurunea), udal taldeak eta 2023-2027ko Osoko Bilkurako 17
zinegotziak, Udaltzaingoa (985 773 322), Bake Epaitegia, Posadako eta
Lugoko Gizarte Zerbitzuak, Tokiko Garapen eta Lan Agentziak,
Turismoa, Posadako eta Lugoko Kultur Etxeak, udal-eskolak,
kiroldegiak, ikasketa-zentroak eta herrietako gizarte-zentroak.
Edukia fitxategi bakar irakurgarri batean dago: `datos_contactos.csv`.

> Kontzejuak ofizialki **Llanera** du izena (hiriburua: Posada de
> Llanera, Avda. Prudencio González 2, 985 770 007). Lugo de Llanera
> (La Estación / Llugo) bere herrietako bat da, eta bere zentroak
> ditu: bilatu «lugo» guztiak aurkitzeko.

## 1. urratsa. Baldintzak

| Sistema | Behar duzuna | Nola egiaztatu |
|---|---|---|
| Linux | Java 17 edo berriagoa | `java -version` terminalean |
| Windows | Releaseko `.exe` aurrekonpilatua, edo .NET 10 berkonpilatzeko | `dotnet --version` CMD/PowerShell-en |

Linux-en Java ez baduzu: `sudo apt install default-jdk`.
Releaseko Windows `.exe` fitxategi bakarra da; Windows-ek runtime-a
eskatzen badizu, instalatu «Microsoft .NET Desktop Runtime» helbidean:
https://dotnet.microsoft.com/download .

## 2. urratsa. Deskonprimitu eta jarri fitxategiak

1. Deskonprimitu zip-a (`PaginasAmarillasAytoLugoLlanera-v1.0.0.zip`)
   karpeta batean, adibidez
   `~/Documentos/paginas-amarillas-ayuntamiento-lugo-de-llanera`.
2. **Ez bereizi** `datos_contactos.csv` exekutagarrietatik: programa
   bere ondoan bilatzen du (goiko karpetetan ere bai, edo `--csv BIDEA`
   aukerarekin, edo `PAGINAS_LUGO_LLANERA_CSV` ingurune-aldagaiarekin).
   Aurkitzen ez badu, barneko oinarrizko datuak erabiltzen ditu
   (alkatesa eta Udaltzaingoa) eta abisua erakusten du.

## 3. urratsa. Eguneroko erabilera (garrantzitsuena)

### Linux (Java)

```bash
./paginas-amarillas-lugo-de-llanera.sh --listar                    # guztia (69 erregistro)
./paginas-amarillas-lugo-de-llanera.sh --buscar lugo               # Lugoko guztia
./paginas-amarillas-lugo-de-llanera.sh --persona "Eva Perez"       # pertsona edo karguaren arabera
./paginas-amarillas-lugo-de-llanera.sh --categoria Deportes        # kategoriaren arabera
./paginas-amarillas-lugo-de-llanera.sh --telefono 985773322        # telefonoz
./paginas-amarillas-lugo-de-llanera.sh --detalle 30                # 30. fitxa (Udaltzaingoa)
```

### Windows (.NET)

```bat
buscar-lugo-de-llanera.cmd --listar
buscar-lugo-de-llanera.cmd --buscar policia
buscar-lugo-de-llanera.cmd --persona "Pilar Fernandez"
```

Edo zuzenean: `PaginasAmarillasAytoLugoLlanera.exe --buscar cultura`.
Abiarazleek exekutagarria karpetaren erroan, `bin\` karpetan eta
`dist\` karpetan bilatzen dute; exekutagarririk ez badago, .NET
proiektua erabiltzen dute `dotnet run` bidez (SDKa baduzu).

### Jakin beharreko trikimailuak

- **Azenturik gabe ere balio du**: `policia`, `DEPORTES`, `Eva Perez`
  berdinak dira. Bilaketak kasua eta azentuak baztertzen ditu.
- **`--persona` aukeran ez duzu izen osoa behar**: zure kontsultako
  hitz guztiak agertu behar dira, edozein ordenatan. «Eva Perez»-ek
  Eva **María Pérez** Fernández aurkitzen du; «Pilar Fernandez»-ek
  **María Pilar Fernández** Suárez.
- **Aukerarik gabe = menua**: 1 zerrendatu · 2 testua bilatu ·
  3 kategoria · 4 pertsona · 5 telefonoa · 0 irten.
- **Esportatu**: `--exportar json irteera.json` (baita `csv`, `txt`,
  `vcf` ere, mugikorrean kontaktuak inportatzeko). Iragazki baten
  ondoren badago, iragazki hori bakarrik esportatzen du:
  `--categoria Deportes --exportar vcf deportes.vcf`.
- **Erroreak**: emaitzarik ez badago irteera-kodea `1` da; aukera
  ezezaguna bada, `2`. Scriptetan erabilgarria.

## 4. urratsa. Proba ezazu

```bash
bash tests/probar.sh        # Linux: konpilatu eta ~20 egiaztapen
./paginas-amarillas-lugo-de-llanera.sh --probar   # barneko proba azkarra
```

Windows-en: `buscar-lugo-de-llanera.cmd --probar` komandoak
`PRUEBA: 11/11 checks OK` eman behar du (Java: 13/13). Barneko zonak
zerrendatzea, azentuarekin eta azenturik gabe bilatzea, pertsonaren,
kategoriaren eta telefonoaren arabera bilatzea, erregistro baten
xehetasuna, JSON/VCF esportazioa eta «emaitzarik ez = 1» araua
egiaztatzen ditu.

## 5. urratsa. GitHub ⇄ GitLab ispilua (garatzaileentzat)

Kodea GitHub-en eta GitLab-en dago batera, sinkronizatuta:

- **GitHub → GitLab:** push bakoitzean `.github/workflows/mirror-a-gitlab.yml`
  workflowak `git push --mirror` egiten du.
- **GitLab → GitHub:** `.gitlab-ci.yml`-ko `mirror-a-github` lanak
  pipeline bakoitzean, gehi 15 minutuko ispilua
  (`.github/workflows/espejo-gitlab-a-github-programado.yml`).
- **Tokian tokikoa:** `bash scripts/mirror_push.sh` (adara bi
  aldeetara igotzen du) eta `bash scripts/mirror_sync.sh`
  (bi norabidekoa; aurreratuta dagoen aldea bestera eramaten du, edo
  dibergitzen badute, fusioa sortzen du edo gatazkak abisetzen ditu).

Beharrezko sekretuak: `GITLAB_MIRROR_TOKEN` (GitHub-en) eta
`GITHUB_TOKEN` (GitLab-en). Falta badira, workflowak hutsegite gabe
saltatzen dira. Egiaztapenaren xehetasunak
`docs/MIRROR_VERIFICACION.md` dokumentuan daude.

## 6. urratsa. Datuak eguneratu

Editatu `datos_contactos.csv` testu-editore batekin (`;` bereizleko
CSV bat da: ez erabili `;` eremuen barruan). Gorde UTF-8 gisa.
Erregistro bakoitzak bere iturria darama azken zutabean (Harreman
orria, Udal Direktorioa, Osoko Bilkura, BOPA, Gardentasuna…),
https://www.llanera.es helbidean 2026-12-10ean egiaztatuta.
Kargudunen aldaketak («Corporación Municipal» Gardentasunean eta
BOPAn) aldiro berrikusi. **Egiaztatu beti datuak webgune ofizialean
erabilera ofizialaren aurretik.**

## Lizentzia

MIT — ikusi `LICENSE`.
