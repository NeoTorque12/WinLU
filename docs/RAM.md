# Consumo de RAM em repouso

## Resultado atual (tela de login + área de trabalho)

| Imagem | RAM usada | Disponível | Total visível | Tamanho da ISO |
|---|---|---|---|---|
| amd64 (Debian 13) | **324–333 MiB** | 1640–1648 MiB | 1973 MiB | 435 MiB |
| i386 (Debian 12) | **320 MiB** | 1690 MiB | 2011 MiB | 373 MiB |

Medido em 29/12/2026 no GitHub Actions (amd64: duas execuções; i386: uma, em CPU
Pentium III emulada).

Antes da área de trabalho (só Openbox e um terminal): amd64 266–284 MiB,
i386 309–315 MiB.

## Método

- QEMU/KVM com 2048 MiB e 2 CPUs, vídeo `std`, boot da ISO live.
- O teste digita a senha na tela de login e mede 90 s depois de o Openbox
  iniciar, sem janelas abertas.
- `RAM usada = MemTotal − MemAvailable` (`/proc/meminfo`). Sem swap.

## Maiores processos (amd64, RSS)

| Processo | MiB |
|---|---|
| Xorg | ~110 |
| pcmanfm | ~40 |
| tint2 | ~22 |
| openbox | ~19 |
| systemd (sistema) | ~14 |

RSS inclui memória compartilhada, então a soma não equivale ao total usado.

## Ressalvas

- É uma máquina virtual: drivers de hardware real podem mudar o valor.
- Em modo live, o que for gravado durante o uso ocupa RAM.
- Não mede o sistema sob carga.

## Repetir

```sh
scripts/test-qemu.py out/winlu-amd64.iso --mode measure
cat test-results/memoria.txt
```
