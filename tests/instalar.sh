#!/bin/sh
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (C) 2026 Projeto WinLU
#
# Roteiro do teste automático (roda na VM, chamado pelo winlu-measure).
# Na sessão live instala em disco pela interface; no sistema instalado confere
# o usuário criado, a persistência e os programas. $1 = porta serial.
OUT=$1
USUARIO=$(who | awk '$2 ~ /^(:0|seat0|tty)/{print $1; exit}')
[ -n "$USUARIO" ] || USUARIO=$(ps -o user= -C openbox | head -n1)
u() {
    runuser -u "$USUARIO" -- env DISPLAY=:0 XAUTHORITY="/home/$USUARIO/.Xauthority" \
        XDG_RUNTIME_DIR="/run/user/$(id -u "$USUARIO")" HOME="/home/$USUARIO" "$@"
}
diz() { echo "$1" >"$OUT"; }
foto() { sleep 4; diz "WINLU-SHOT $1"; sleep 8; }
tecla() { u xdotool key --clearmodifiers "$@"; sleep 1; }
texto() { u xdotool type --delay 80 "$1"; sleep 1; }

if ! grep -q boot=live /proc/cmdline; then
    diz "usuario=$USUARIO"
    diz "raiz=$(findmnt -no SOURCE,FSTYPE /)"
    if [ -f "/home/$USUARIO/persistiu" ]; then
        diz "persistencia=ok"
    else
        echo sim >"/home/$USUARIO/persistiu"
        diz "persistencia=primeiro_boot"
    fi
    dpkg -s live-boot >/dev/null 2>&1 && diz "live_boot=FALTA_REMOVER"
    # As lojas escolhidas reiniciam o Android: espera terminarem.
    n=0
    while [ -s /var/lib/winlu/lojas-pendentes ] && [ "$n" -lt 180 ]; do
        n=$((n + 1)); sleep 10
    done
    for p in winlu-tarefas galculator mousepad pcmanfm brave-browser firefox-esr; do
        command -v "$p" >/dev/null && diz "tem_$p=ok"
    done
    # Espera a janela aparecer (no máximo 2 minutos).
    janela() {
        n=0
        until u wmctrl -l | grep -qi "$1"; do
            n=$((n + 1)); [ "$n" -le 60 ] || return 1; sleep 2
        done
    }
    u winlu-tarefas >/tmp/tarefas.log 2>&1 &
    if janela "Gerenciador de tarefas"; then
        diz "tarefas=ok"; foto tarefas
    else
        diz "tarefas=FALTA"; tail -n 8 /tmp/tarefas.log >"$OUT"
    fi
    u wmctrl -c "Gerenciador de tarefas"
    u winlu-navegador --no-first-run about:blank >/tmp/nav.log 2>&1 &
    sleep 30
    foto navegador
    if command -v waydroid >/dev/null; then
        n=0
        until u waydroid app list 2>/dev/null | grep -q com.brave; do
            n=$((n + 1)); [ "$n" -le 60 ] || break; sleep 10
        done
        [ "$n" -le 60 ] && diz "brave_android=ok" || diz "brave_android=FALTA"

        # Pasta compartilhada nos dois sentidos.
        n=0
        until mountpoint -q "/home/$USUARIO/.local/share/waydroid/data/media/0/Compartilhado" || [ "$n" -ge 30 ]; do
            n=$((n + 1)); sleep 5
        done
        u sh -c 'echo linux >"$HOME/Compartilhado/do_linux"'
        [ "$(waydroid shell -- cat /sdcard/Compartilhado/do_linux 2>/dev/null)" = linux ] &&
            diz "pasta_no_android=ok" || diz "pasta_no_android=FALTA"
        waydroid shell -- sh -c 'echo android >/sdcard/Compartilhado/do_android' >/dev/null 2>&1
        u grep -q android "/home/$USUARIO/Compartilhado/do_android" &&
            diz "pasta_do_android=ok" || diz "pasta_do_android=FALTA"
        diz "android_idioma=$(waydroid shell -- getprop persist.sys.locale 2>/dev/null)"
    fi

    # Bloqueio: trava, o teste digita a senha e a sessão tem que voltar.
    vt=$(cat /sys/class/tty/tty0/active)
    u light-locker-command -l
    sleep 25
    [ "$(cat /sys/class/tty/tty0/active)" != "$vt" ] && diz "bloqueou=ok" || diz "bloqueou=FALTA"
    foto bloqueio
    diz "WINLU-DIGITAR"
    sleep 40
    [ "$(cat /sys/class/tty/tty0/active)" = "$vt" ] && diz "desbloqueou=ok" || diz "desbloqueou=FALTA"
    chvt "${vt#tty}"; sleep 3

    # Lojas: as escolhidas instalam sozinhas; as outras ficam como atalho.
    escolha=$(cat /mnt/testes/lojas 2>/dev/null)
    u winlu-lojas atalhos
    for f in "/home/$USUARIO/Desktop"/instalar-loja-*.desktop "/home/$USUARIO/Área de Trabalho"/instalar-loja-*.desktop; do
        [ -f "$f" ] && diz "atalho=$(basename "$f")"
    done
    journalctl -b --no-pager -u winlu-lojas | tail -n 6 >"$OUT"
    command -v gnome-software >/dev/null && diz "loja_debian_instalada=sim"
    [ -f /var/lib/winlu/play-instalada ] && diz "loja_play_instalada=sim"
    foto lojas
    if [ "$escolha" = nenhuma ] && ! command -v gnome-software >/dev/null &&
        [ "$(cat /var/lib/winlu/lojas-feito 2>/dev/null)" != 1 ]; then
        # Testa também o caminho do atalho da área de trabalho.
        /usr/local/sbin/winlu-lojas-root debian >/tmp/loja.log 2>&1 &&
            diz "loja_debian=ok" || { diz "loja_debian=FALTA"; tail -n 8 /tmp/loja.log >"$OUT"; }
        echo 1 >/var/lib/winlu/lojas-feito
    fi
    sync
    exit 0
fi

u winlu-instalar >/tmp/calamares.log 2>&1 &
sleep 25
foto i1-boas-vindas
tecla alt+p; foto i2-local
tecla alt+p; foto i3-teclado
tecla alt+p; sleep 10; foto i4-particoes
u xdotool mousemove 420 150 click 1; foto i5-apagar
tecla alt+p; foto i6-usuario
texto teste; tecla Tab; tecla Tab; tecla Tab; texto teste123; tecla Tab; texto teste123
foto i7-preenchido
tecla alt+p; sleep 5; foto i7b-lojas
if [ "$(cat /mnt/testes/lojas 2>/dev/null)" = todas ]; then
    u xdotool mousemove 300 160 click 1; sleep 1
    u xdotool mousemove 300 180 click 1; foto i7c-escolhidas
fi
tecla alt+p; foto i8-resumo
tecla alt+i; foto i9-confirmar
tecla alt+i
# Se a instalação não começar em 3 minutos, não adianta esperar mais.
n=0
until grep -q 'Starting job' /tmp/calamares.log || [ "$n" -ge 18 ]; do
    n=$((n + 1)); sleep 10
done
[ "$n" -lt 18 ] || diz "instalacao=FALTA_NAO_COMECOU"
[ "$n" -lt 18 ] || n=999
[ "$n" -eq 999 ] || n=0
until grep -qiE 'ViewManager.*finished|Installation failed|Starting job "?umount' /tmp/calamares.log; do
    n=$((n + 1))
    [ "$n" -le 150 ] || break
    sleep 10
done
sleep 45
foto i99-fim
grep -vi smart /tmp/calamares.log | grep -iE 'error|fail|Starting job|requirement|ViewStep|not satisfied' | tail -n 25 >"$OUT"

# Prepara o disco instalado para o teste relatar pela porta serial.
disco=$(lsblk -lnpo NAME,FSTYPE | awk '$1 ~ /vda/ && $2=="ext4"{print $1; exit}')
mkdir -p /mnt/alvo
if ! grep -q "Installation failed" /tmp/calamares.log && [ -n "$disco" ] && mount "$disco" /mnt/alvo; then
    sed -i 's|^\([[:space:]]*linux[[:space:]].*\)$|\1 console=ttyS0 console=tty0 winlu.measure|' /mnt/alvo/boot/grub/grub.cfg
    diz "lojas_escolhidas=$(cat /mnt/alvo/var/lib/winlu/lojas-pendentes 2>/dev/null)"
    diz "instalado=ok"
    umount /mnt/alvo
else
    diz "instalado=FALTA"
fi
