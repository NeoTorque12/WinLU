# WinLU

**Sistema operacional que integra os ecossistemas Windows, Linux e Android em uma única experiência.**

O WinLU não é apenas mais uma distro Linux com visual de Windows. O objetivo é criar uma plataforma própria, com identidade, interface, ferramentas e tecnologias desenvolvidas especificamente para ela, permitindo executar aplicações dos três ambientes sem reiniciar ou trocar de sistema.

## Visão

- Executar programas Linux nativos, aplicativos Windows (via Wine + melhorias próprias) e apps Android (camada leve) no mesmo sistema.
- Interface própria, moderna e personalizável.
- Controle real do usuário: nada inicia sem autorização, serviços desativados permanecem desativados, atualizações não reativam o que foi bloqueado.
- Suporte desde PCs muito fracos até máquinas potentes.
- Base: Debian + kernel Linux.

## Status atual

Base bootável (Debian live) com tela de login, área de trabalho, programas Windows (Wine) e aplicativos Android (Waydroid, só x86-64). Experimental, testado apenas em máquina virtual.

- [Como construir](docs/BUILD.md)
- [Como testar](docs/TESTING.md)
- [Consumo de RAM](docs/RAM.md)
- [Decisões técnicas](architecture/)

## Arquitetura planejada (resumo)

- **Base**: Debian
- **Linux**: nativo (DEB/APT)
- **Windows**: Wine + Proton + possível subsistema próprio de compatibilidade
- **Android**: camada leve (estilo Waydroid)
- **VM Windows**: opcional (para casos que o Wine não resolve)
- **Interface**: própria
- **Controle do usuário**: princípio central do projeto

## Estrutura do repositório

```
WinLU/
├── base/                  # Configuração e build da imagem
├── scripts/               # Build em Docker e testes
├── docs/                  # Documentação e visão do projeto
├── architecture/          # Decisões e diagramas de arquitetura
├── design/                # Identidade visual, logos, conceitos de UI (Gemini)
├── research/              # Pesquisas técnicas e auditorias
├── LICENSE
└── README.md
```

## Como contribuir

O projeto ainda está em fase de organização. Se quiser ajudar:

1. Leia a documentação em `docs/`
2. Abra uma Issue com ideias, críticas ou propostas
3. Pull Requests são bem-vindos, especialmente em documentação e pesquisa no momento

## Equipe / Papéis (atual)

- **Organização e visão**: GPT + Maestro
- **Código**: Claude
- **Auditoria técnica, erros e soluções**: Grok
- **Design e imagens**: Gemini

## Aviso importante

Este é um projeto ambicioso. Compatibilidade total com todos os programas Windows, Linux e Android não é garantida (especialmente anti-cheats de kernel e softwares que dependem de drivers proprietários específicos).

## Licença

Ainda a definir (provavelmente GPL-3.0 ou MIT). Veja o arquivo LICENSE.

---

Feito com a intenção de dar mais controle e liberdade ao usuário.
