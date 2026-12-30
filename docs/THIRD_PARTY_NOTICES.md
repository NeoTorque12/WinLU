# Avisos de terceiros e licenças

**Status:** inventário inicial — não é uma lista completa da ISO nem um parecer jurídico.  
**Escopo:** componentes conhecidos pela configuração e documentação do projeto.  
**Regra:** a licença aplicável é sempre a indicada pelo projeto de origem e pelos arquivos de copyright da versão efetivamente distribuída.

## 1. Código original do WinLU

O código original identificado como pertencente ao projeto é licenciado sob **GNU GPL-3.0-or-later**, conforme o arquivo [LICENSE](../LICENSE). Isso não altera as licenças de componentes independentes incluídos na distribuição.

## 2. Componentes e projetos externos

A tabela abaixo identifica projetos conhecidos na arquitetura. Ela não substitui o inventário por pacote, não concede direitos adicionais e não afirma que todos já estejam presentes em todas as imagens.

| Componente | Função no WinLU | Licenciamento / providência |
|---|---|---|
| Debian | Sistema-base e pacotes | Licenças variam por pacote. Preservar os arquivos `copyright` de `/usr/share/doc/*/copyright` e gerar inventário da ISO. |
| Linux kernel | Kernel do sistema | Principalmente GPL-2.0-only, com arquivos sob licenças compatíveis e exceções identificadas nos próprios fontes. Usar os avisos do kernel correspondente. |
| Wine | Compatibilidade com programas Windows | Projeto Wine usa LGPL-2.1-or-later; verificar também bibliotecas, componentes e patches empacotados na versão distribuída. |
| Waydroid | Camada de execução Android | Verificar a licença e avisos da versão exata instalada, além de todos os componentes Android fornecidos separadamente. |
| LineageOS / imagens Android do Waydroid | Imagem Android Vanilla baixada no build | Composição de múltiplos projetos e licenças. Não tratar a imagem inteira como uma única licença. Preservar avisos e identificar componentes, fontes e eventuais blobs da imagem exata. |
| Weston | Compositor Wayland usado na integração Android | Verificar licença e avisos do pacote Debian exato instalado. |
| X.Org, Openbox, LightDM, PCManFM, GTK e utilitários | Servidor gráfico, sessão e aplicativos | Licenças variam por projeto e pacote. Usar metadados e arquivos de copyright do pacote exato. |
| Brave Browser | Navegador planejado | **Não declarar como incluído até ser integrado.** Antes da distribuição, revisar licença do código, componentes empacotados, marcas, termos de redistribuição e avisos da versão escolhida. |
| Firmware e drivers | Suporte a dispositivos | Revisão individual obrigatória. A disponibilidade em um repositório não deve ser interpretada como autorização irrestrita para redistribuir fora dos termos do pacote. |

Links oficiais para iniciar a revisão (confirmar a versão e os termos aplicáveis no momento do release):

- Debian: https://www.debian.org/legal/licenses/
- Linux kernel: https://www.kernel.org/doc/html/latest/process/license-rules.html
- Wine: https://gitlab.winehq.org/wine/wine
- Waydroid: https://github.com/waydroid/waydroid
- LineageOS: https://github.com/LineageOS
- Weston: https://gitlab.freedesktop.org/wayland/weston
- Brave: https://github.com/brave/brave-browser

## 3. O que deve acompanhar cada ISO publicada

Para cada versão, gerar e publicar junto da ISO:

1. Inventário SBOM em formato SPDX ou CycloneDX, com nome, versão, origem e identificador de licença de cada pacote/componente identificado.
2. Lista exata de pacotes Debian instalados, por exemplo, saída de `dpkg-query` obtida dentro da imagem final.
3. Arquivos de copyright e textos de licença fornecidos pelos pacotes, preservados sem substituir avisos originais.
4. Avisos e fontes correspondentes às imagens Android e demais componentes baixados fora do APT.
5. Relação de firmware, blobs, fontes, ícones, temas e outros arquivos não cobertos pelo inventário de pacotes.
6. Registro das modificações feitas pelo WinLU e links para o código-fonte correspondente quando exigido pela licença.

Não marcar um componente como "aprovado" se a licença, a origem, a versão ou os direitos de redistribuição não tiverem sido verificados.

## 4. Aviso sobre marcas

Nomes e logotipos de Debian, Linux, Wine, Waydroid, LineageOS, Brave, Microsoft, Google e fabricantes pertencem aos respectivos titulares. A menção serve apenas para identificar tecnologias e compatibilidade; não implica afiliação, patrocínio ou aprovação.

## 5. Atualização

Este documento deve ser atualizado a cada release. O inventário efetivo da ISO prevalece sobre esta visão inicial. Consulte também [LICENSING.md](LICENSING.md) e [TRADEMARKS.md](TRADEMARKS.md).

Este documento é informativo e não constitui aconselhamento jurídico nem certificação de conformidade.
