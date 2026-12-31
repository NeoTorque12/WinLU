# WinLU OS

> [!WARNING]
> **PROJETO EM DESENVOLVIMENTO — NÃO É UMA VERSÃO FINAL.**
> O WinLU OS ainda está em construção. Recursos, compatibilidade, desempenho e documentação podem mudar; podem existir falhas e funcionalidades incompletas. Não é recomendado para uso em produção ou como sistema principal neste estágio.

**Sistema operacional que integra os ecossistemas Windows, Linux e Android em uma única experiência.**

O WinLU OS não é apenas mais uma distro Linux com visual de Windows. O objetivo é criar uma plataforma própria, com identidade, interface, ferramentas e tecnologias desenvolvidas especificamente para ela, permitindo executar aplicações dos três ambientes sem reiniciar ou trocar de sistema.

## Downloads

**[Abrir a central de downloads do WinLU OS](https://neotorque12.github.io/WinLU/)**

A página apresenta os downloads de 32 e 64 bits e procura automaticamente os artefatos da compilação bem-sucedida mais recente da branch principal. Os arquivos são disponibilizados em ZIP pelo GitHub Actions e podem expirar; consulte o aviso de desenvolvimento antes de instalar.

## Visão

- Executar programas Linux nativos, aplicativos Windows (via Wine + melhorias próprias) e apps Android (camada leve) no mesmo sistema.
- Interface própria, moderna e personalizável.
- Controle real do usuário: nada inicia sem autorização, serviços desativados permanecem desativados, atualizações não reativam o que foi bloqueado.
- Suporte desde PCs muito fracos até máquinas potentes.
- Base: Debian + kernel Linux.

## Status atual

Projeto em fase inicial de definição de arquitetura e documentação.

Ainda não há código funcional na branch principal. A implementação inicial está sendo desenvolvida separadamente na branch `etapa-1-base`.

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
├── docs/                  # Documentação, licenças e visão do projeto
├── architecture/          # Decisões e diagramas de arquitetura
├── design/                # Identidade visual, logos e conceitos de interface
├── research/              # Pesquisas técnicas e auditorias
├── LICENSE
└── README.md
```

## Como contribuir

O projeto está em desenvolvimento. Se quiser ajudar:

1. Leia a documentação em `docs/`
2. Abra uma Issue com ideias, críticas ou propostas
3. Pull Requests são bem-vindos

## Aviso importante

Compatibilidade total com todos os programas Windows, Linux e Android não é garantida (especialmente anti-cheats de kernel e softwares que dependem de drivers proprietários específicos).

## Licença e avisos de terceiros

O código original do WinLU OS é distribuído sob a **GNU General Public License v3.0 ou posterior (GPL-3.0-or-later)**. Isso não altera as licenças dos componentes de terceiros incluídos na distribuição.

- [Licença do código original](LICENSE)
- [Política de licenciamento](docs/LICENSING.md)
- [Avisos iniciais de terceiros](docs/THIRD_PARTY_NOTICES.md)
- [Política de marcas](docs/TRADEMARKS.md)
- [Avisos e limitações](docs/DISCLAIMER.md)

Os avisos de terceiros são preliminares e não representam um inventário completo nem uma certificação jurídica da ISO. Cada release deverá publicar um inventário/SBOM correspondente aos componentes e versões realmente distribuídos.

---

Feito com a intenção de dar mais controle e liberdade ao usuário.
