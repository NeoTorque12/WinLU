# 0004 — Instalador, drivers e aplicativos

**Status:** proposta na branch `etapa-4-instalador`.

- **Instalador:** Calamares (particionamento automático ou manual, usuário,
  senha com 4 ou mais caracteres, fuso, teclado, swap em arquivo, GRUB). Exige
  16 GB de disco. O atalho "Instalar WinLU" só aparece na sessão live.
- **Drivers:** firmware `non-free-firmware`, microcódigo Intel/AMD, Mesa e
  drivers do Xorg. Drivers de Windows não são usados pelo kernel Linux.
- **Navegador:** Brave (repositório oficial) no amd64; Firefox ESR no i386.
  Instaladores `.deb`, `.apk` e `.exe` em `/usr/share/winlu/instaladores/`.
- **Aplicativos:** gerenciador de tarefas próprio (`winlu-tarefas`,
  Ctrl+Shift+Esc), arquivos, bloco de notas, calculadora, imagens, PDF,
  compactados, vídeo, rede, som, bluetooth e impressoras.

## Antes de distribuir a ISO

Firmware não livre, a marca Brave e a imagem Android exigem a análise descrita
em `docs/LICENSING.md`.

## Problema conhecido

No amd64 a janela do Android (Weston) pode aparecer no login em vez de ficar
minimizada, ainda com o título "Weston Compositor".

## Teste automático

Instala em um disco virtual pela interface (`tests/instalar.sh`), inicia duas
vezes pelo disco, entra com o usuário criado e confere se um arquivo persistiu.
Cobre somente BIOS com "Formatar o disco".

## Memória em repouso (live, VM de 2 GB, 30/12/2026)

amd64: 894 MiB. i386: 484 MiB. ISO amd64: 3,1 GiB; i386: 1,1 GiB.
