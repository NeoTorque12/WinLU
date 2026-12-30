# 0001 — Base mínima bootável

**Status:** aceita na Etapa 1.

## Decisões

| Tema | Escolha | Motivo |
|---|---|---|
| Base x86-64 | Debian 13 (trixie) | Stable atual |
| Base 32-bit | Debian 12 (bookworm), i386 `686` | O Debian 13 não tem kernel nem instalador i386 |
| Geração da imagem | `live-build` | Ferramenta oficial do Debian; ISO híbrida BIOS/UEFI |
| Formato | ISO live, sem instalador | Suficiente para bootar e testar nesta etapa |
| Gráficos | Xorg + Openbox | Pouca memória, sem compositor |
| Login | Automático no tty1 (`live-config`) + `startx` | Dispensa um display manager |
| Pacotes | `--apt-recommends false`, somente `main` | Imagem menor e só software livre |

## Limites da variante 32-bit

- Usa o Debian 12, que está em LTS até **30/06/2028**. Depois disso não há
  atualizações de segurança regulares.
- Tem apenas boot BIOS testado.
- O kernel `686` não usa PAE e endereça no máximo cerca de 4 GB.
- Deve ser tratada como secundária; x86-64 é o alvo principal.

## Fora do escopo desta etapa

Wine, Android, interface final, formato `.wlu`, VM e instalador.

## Pontos a avaliar depois

- zram/swap para máquinas de 2 GB (hoje a imagem não tem swap).
- Firmware não livre para placas de vídeo e Wi-Fi (exige revisão de licença,
  ver `docs/LICENSING.md`).
