# 0003 — Programas Windows e Android dentro do sistema

**Status:** proposta na branch `etapa-3-compat`.

Os dois suportes vêm na ISO, ligam junto com o sistema e abrem o programa com
dois cliques no arquivo.

## Windows (amd64 e i386)

- Wine dos repositórios do Debian (10.0 no amd64, 8.0 no i386).
- O ambiente Windows do usuário é criado no build (criá-lo no primeiro login
  ocupava cerca de 1 GB de RAM). DLLs idênticas às do pacote viram links.
- O `wineserver` fica residente desde o login (`winlu-windows`).
- `.exe` e `.msi` abrem por `winlu-exe` (tipo de arquivo e `binfmt_misc`).
- Sem `wine-mono` e `wine-gecko`: programas .NET ou com navegador embutido podem
  não funcionar.

## Android (somente amd64)

- Waydroid de `trixie-backports`, com a imagem LineageOS oficial do Waydroid
  (sem serviços do Google), baixada no build e conferida por SHA-256.
- `winlu-android.service` prepara o contêiner no boot; a sessão Android liga no
  login (`winlu-android-session`).
- Como a área de trabalho usa X11, o Android desenha dentro de um Weston em uma
  janela, minimizada até um aplicativo ser aberto. Os aplicativos aparecem
  dentro dessa janela, não em janelas separadas.
- `.apk` é instalado e aberto por `winlu-apk`.
- zram (tamanho igual à RAM) foi adicionado para aliviar a memória.

## Pendências

- Inventário de licenças da imagem Android antes de distribuir a ISO
  (ver `docs/LICENSING.md`). A compilação baixa a versão mais recente.
- Memória apertada em máquinas de 2 GB (ver `docs/RAM.md`).
- Título da janela do Android ainda é o do Weston.
