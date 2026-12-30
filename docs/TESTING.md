# Como testar

## Teste automático (QEMU)

```sh
sudo apt install qemu-system-x86 ovmf xorriso python3

scripts/test-qemu.py out/winlu-amd64.iso --mode measure   # RAM e ferramentas
scripts/test-qemu.py out/winlu-amd64.iso --mode bios      # boot pelo menu (BIOS)
scripts/test-qemu.py out/winlu-amd64.iso --mode uefi      # boot pelo menu (UEFI)
scripts/test-qemu.py out/winlu-i386.iso --mode measure --cpu pentium3
```

Todos usam 2048 MiB por padrão. Sem acesso a `/dev/kvm` o teste funciona, mas
fica muito mais lento (aumente `--timeout`). Relatórios e capturas de tela vão
para `test-results/`.

## Teste manual

```sh
qemu-system-x86_64 -enable-kvm -m 2048 -cdrom out/winlu-amd64.iso
```

Em hardware real, grave a ISO em um pendrive (**apaga o pendrive**; confira o
nome do dispositivo com `lsblk`):

```sh
sudo dd if=out/winlu-amd64.iso of=/dev/sdX bs=4M status=progress conv=fsync
```

Checklist:

1. O menu de boot inicia sozinho em 5 segundos.
2. Aparece o fundo azul com um terminal mostrando o diagnóstico.
3. Clique direito no fundo: Terminal, Diagnóstico, Processos, Reiniciar, Desligar.
4. `winlu-diag`, `free -h`, `htop`, `lspci`, `lsusb`, `sudo lshw -short` funcionam.

## Sessão live

- Usuário `winlu`, senha `live` (padrão do `live-config`), com `sudo` sem senha.
  **Não use como sistema de produção.**
- Nada é salvo após reiniciar.
- Teclado ABNT2; para US: `setxkbmap us`.
- Idioma dos pacotes Debian em inglês (sem localização pt_BR ainda).

## Não testado

Hardware real, Secure Boot, Wi-Fi e placas que dependem de firmware não livre.
