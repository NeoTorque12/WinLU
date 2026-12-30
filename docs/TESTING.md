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
2. Aparece a tela de login. Usuário **WinLU**, senha `live`.
3. A área de trabalho mostra o papel de parede, três ícones e o painel embaixo.
4. O botão do painel, a tecla Windows/Super ou o clique direito (→ Menu WinLU)
   abrem o menu.
5. Terminal, Arquivos, Editor de texto, Diagnóstico e Processos abrem.
6. Janelas abertas aparecem no painel.
7. Sair da sessão volta à tela de login; Reiniciar e Desligar funcionam.

O teste automático cobre os passos 2 e 3 e a abertura do menu pela tecla Super.
Os passos 5 a 7 precisam ser conferidos à mão.

## Windows e Android

O teste automático abre programas Windows de 32 e 64 bits
(`tests/janela-windows.c`), e no amd64 instala e abre o F-Droid. Esses arquivos
vão em um segundo CD, como no workflow `base`
(`scripts/test-qemu.py ... --test-cd testes.iso`).

À mão: dê dois cliques em um `.exe` ou `.apk`. No amd64, o menu tem a opção
**Android**, que mostra a janela. Fechar essa janela reinicia o Android.

## Sessão live

- Usuário interno `winlu`, senha `live` (padrão do `live-config`), com `sudo`
  sem senha. **Não use como sistema de produção.**
- Nada é salvo após reiniciar.
- Teclado ABNT2; para US: `setxkbmap us`.
- Idioma pt_BR, fuso `America/Sao_Paulo`.

## Não testado

Hardware real, Secure Boot, Wi-Fi e placas que dependem de firmware não livre.
