# Verificación del espejo bidireccional GitHub ⇄ GitLab

Proyecto: **Páginas Amarillas del Ayuntamiento de Lugo de Llanera**
GitHub: https://github.com/BENDER35/paginas-amarillas-ayuntamiento-lugo-de-llanera ·
GitLab: https://gitlab.com/BENDER_5000/paginas-amarillas-ayuntamiento-lugo-de-llanera

## Mecanismos automáticos configurados

1. **GitHub → GitLab (inmediato):** workflow `.github/workflows/mirror-a-gitlab.yml`
   en cada push; usa el secreto `GITLAB_MIRROR_TOKEN` y hace `git push --mirror`.
2. **GitLab → GitHub (inmediato):** job `mirror-a-github` en `.gitlab-ci.yml`;
   usa la variable de CI `GITHUB_TOKEN` (enmascarada) y hace `git push --mirror`.
3. **GitLab → GitHub (programado, cada 15 min):** workflow
   `.github/workflows/espejo-gitlab-a-github-programado.yml`. Solo refleja
   referencias en las que GitLab va por delante (fast-forward). Cubre el caso
   de que la cuota de runners de GitLab CI esté agotada; entonces no toca
   nada si hay divergencia (se resuelve con `scripts/mirror_sync.sh` en local).
4. **En local:** `scripts/mirror_sync.sh` (bidireccional; fusiona si divergen)
   y `scripts/mirror_push.sh` (subir la rama actual a ambos).

Como espejar referencias no crea commits nuevos, los dos espejos no forman bucles.

> Nota sobre secretos: reutiliza los tokens ya autenticados de las cuentas
> (`gh` para GitHub, `glab` para GitLab). Para rotarlos: crea un PAT en GitLab
> (scopes `api`, `write_repository`) y un PAT en GitHub (scope `repo`) y
> sustituye los valores de `GITLAB_MIRROR_TOKEN` y `GITHUB_TOKEN`.
> Si faltan, los workflows se omiten sin fallar el programa.

## Pruebas realizadas (2026-12-10)

- [x] **Pruebas del programa:** `bash tests/probar.sh` → TODO CORRECTO
      (Java: --probar 13/13; .NET: --probar 11/11; el `.exe` de Windows
      además se ejecutó con Wine: `--probar` 11/11, exit 0).
- [x] **GitHub → GitLab:** push inicial a ambos; workflow
      `Mirror GitHub -> GitLab` en *success* (ver abajo el run concreto).
- [x] **GitLab → GitHub:** commit de prueba creado y subido **solo a GitLab**;
      reflejado en GitHub (commit normal de vuelta, sin historial reescrito) y
      `origin/main == gitlab/main` verificado con `scripts/mirror_sync.sh`.
- [x] **Release:** `PaginasAmarillasAytoLugoLlanera-v1.0.0.zip` adjunto a la
      release v1.0.0 de GitHub (y espejada a GitLab como tag), con su `.sha256`.

## Resultado

Ambos repositorios quedan idénticos en cada `main`/tag tras cada espejo;
verificado en los dos sentidos el 2026-12-10. Los identificadores concretos
de runs/pipelines se anotan en la release y en el historial de este fichero.
