# 0002 — Tela de login e área de trabalho

**Status:** proposta na branch `etapa-2-login-desktop`.

| Função | Escolha |
|---|---|
| Login | LightDM + lightdm-gtk-greeter, com papel de parede do WinLU |
| Janelas | Openbox |
| Painel (barra de tarefas e relógio) | tint2 |
| Menu | jgmenu |
| Ícones na área de trabalho e arquivos | PCManFM |
| Terminal / editor | LXTerminal / Mousepad |

Componentes separados e pequenos foram preferidos a um ambiente completo para
poupar memória. O visual (papel de parede, logotipo e ícones) é original,
GPL-3.0-or-later. O logotipo de três anéis
(`usr/share/icons/hicolor/scalable/apps/winlu.svg`) foi aprovado pelo mantenedor
em 29/12/2026 como o logotipo do WinLU. O uso da marca segue `docs/TRADEMARKS.md`.

Substitui, em relação ao 0001, o login automático com `startx`.

## Onde alterar

Todos os caminhos ficam em `base/config/includes.chroot/`:

- `usr/share/winlu/`: papel de parede, menu e aparência do menu
- `etc/lightdm/`: tela de login
- `etc/skel/.config/`: painel e área de trabalho
- `usr/share/icons/hicolor/scalable/apps/`: logotipo e ícones
