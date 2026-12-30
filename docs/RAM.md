# Consumo de RAM em repouso

## Resultado

| Imagem | RAM usada | Disponível | Total visível | Tamanho da ISO |
|---|---|---|---|---|
| amd64 (Debian 13) | **266–284 MiB** | 1689–1707 MiB | 1973 MiB | 397 MiB |
| i386 (Debian 12) | **309–315 MiB** | 1696–1702 MiB | 2011 MiB | 338 MiB |

Medido em 29/12/2026, em três execuções do workflow `base` no GitHub Actions.
Na i386, as duas primeiras usaram a CPU do host (64-bit); a terceira usou uma
CPU emulada Pentium III (313 MiB), que também passou no boot BIOS.

## Método

- QEMU/KVM com 2048 MiB e 2 CPUs, vídeo `std`, boot da ISO live.
- Medição 90 s depois de o Openbox iniciar, com login automático e o terminal
  de diagnóstico aberto (a sessão padrão).
- `RAM usada = MemTotal − MemAvailable` (`/proc/meminfo`). Sem swap.

## Maiores processos (amd64, RSS)

| Processo | MiB |
|---|---|
| Xorg | ~95 |
| openbox | ~19 |
| systemd (sistema) | ~14 |
| systemd (usuário) | ~12 |
| systemd-udevd | ~10 |

RSS inclui memória compartilhada, então a soma não equivale ao total usado.

## Ressalvas

- É uma máquina virtual: drivers de hardware real podem mudar o valor.
- Em modo live, o que for gravado durante o uso ocupa RAM.
- Não mede o sistema sob carga (navegador, por exemplo).

## Repetir

```sh
scripts/test-qemu.py out/winlu-amd64.iso --mode measure
cat test-results/memoria.txt
```
