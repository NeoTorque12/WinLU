# Consumo de RAM em repouso

## Resultado atual (com Windows e Android)

VM com 2048 MiB (1973 MiB visíveis). Medido em 30/12/2026.

| Situação | amd64 | i386 (sem Android) |
|---|---|---|
| Em repouso, 90 s após o login | **861–1072 MiB** | 409–445 MiB |
| Com um app Android aberto (F-Droid) | 1225–1438 MiB + 511–551 MiB em zram | — |
| Tamanho da ISO | cerca de 1,9 GB | 596 MiB |

O Android é o principal responsável pelo aumento. Os valores do amd64 variam
porque o Android ainda pode estar terminando de iniciar na hora da medição.

Antes (login e área de trabalho, sem Windows/Android): amd64 324–333 MiB,
i386 320 MiB.

## Método

- QEMU/KVM com 2048 MiB e 2 CPUs, vídeo `std`, boot da ISO live.
- O teste digita a senha na tela de login e mede 90 s depois de o Openbox
  iniciar, sem janelas abertas.
  O wineserver e o Android ficam ligados.
- `RAM usada = MemTotal − MemAvailable` (`/proc/meminfo`). O swap é zram (dentro da própria RAM).

## Ressalvas

- É uma máquina virtual: drivers de hardware real podem mudar o valor.
- Em modo live, o que for gravado durante o uso ocupa RAM.
- Não mede o sistema sob carga.

## Repetir

```sh
scripts/test-qemu.py out/winlu-amd64.iso --mode measure
cat test-results/memoria.txt
```
