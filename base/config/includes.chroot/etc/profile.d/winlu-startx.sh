# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (C) 2026 Projeto WinLU
# Inicia a sessão gráfica no login automático do tty1 (feito pelo live-config).
if [ -z "${DISPLAY:-}" ] && [ "$(tty)" = "/dev/tty1" ] && [ "$(id -u)" -ne 0 ]; then
    # Sem "exec": se o X falhar, o usuário continua com um shell no console.
    startx
fi
