# Política de licenciamento do WinLU

**Situação:** política inicial da etapa 1  
**Licença do código original do WinLU:** GNU GPL-3.0-or-later  
**Texto integral:** arquivo `/LICENSE` na raiz do repositório.

## 1. Código original do WinLU

Salvo indicação explícita em contrário, scripts, ferramentas e componentes originais desenvolvidos para o WinLU são distribuídos sob GNU GPL versão 3 ou, à escolha de quem recebe, qualquer versão posterior.

Os arquivos-fonte devem preservar avisos de direitos autorais e identificadores SPDX. Cabeçalho recomendado:

```text
SPDX-License-Identifier: GPL-3.0-or-later
Copyright (C) 2026 Projeto WinLU
```

O ano e o titular devem ser ajustados quando necessário. Não atribuir direitos autorais a colaboradores sem confirmar a autoria e os termos acordados.

## 2. Componentes de terceiros

A licença GPL do WinLU **não substitui nem altera** as licenças de Debian, Linux, systemd, Xorg, Openbox, live-build, QEMU ou de qualquer outro projeto externo.

Cada componente de terceiros mantém seus próprios titulares, avisos, condições e licenças. A distribuição do WinLU deve preservar os avisos exigidos e disponibilizar os textos correspondentes quando aplicável.

Não copiar um componente para o repositório nem relicenciá-lo como GPL apenas porque ele é incluído na ISO.

## 3. Dependências da imagem inicial

A lista direta de pacotes da primeira imagem está em:

- `base/config/package-lists/winlu.list.chroot`

Essa lista não representa todas as dependências instaladas: o APT instala também dependências transitivas. Portanto, ela **não é uma lista jurídica completa** de componentes distribuídos.

Após cada build de release, gerar o inventário a partir dos pacotes efetivamente instalados na imagem e dos arquivos de copyright fornecidos pelos pacotes Debian, normalmente em `/usr/share/doc/<pacote>/copyright`. Preservar os textos originais; não resumir ou substituir esses avisos por uma licença genérica.

## 4. Inventário de terceiros por release

Cada release distribuída deve incluir um inventário contendo, no mínimo:

- nome e versão exata do pacote/componente;
- origem/projeto e URL, quando disponível;
- titular(es) dos direitos autorais;
- identificador e texto da licença;
- caminho do aviso de copyright/licença incluído na distribuição;
- alterações feitas pelo WinLU, se houver.

O inventário deve corresponder ao conteúdo real daquela ISO. Não declarar uma licença quando os metadados não permitirem confirmá-la; marcar o item para revisão.

## 5. Firmware, drivers, codecs e marcas

Firmware, microcódigo, drivers proprietários, codecs, fontes, imagens, ícones e marcas podem ter termos diferentes dos pacotes de código livre. Eles exigem análise individual antes de serem incluídos ou redistribuídos.

A configuração atual usa a área Debian `main`; qualquer inclusão futura de outras áreas ou repositórios deve passar por revisão de licenças e redistribuição.

## 6. Verificação antes de publicar

- [ ] Conferir o inventário dos pacotes realmente presentes na ISO.
- [ ] Preservar os arquivos `copyright` e textos de licença dos componentes.
- [ ] Verificar dependências transitivas, firmware e arquivos não empacotados.
- [ ] Confirmar que os avisos e fontes exigidos pelas licenças acompanham a distribuição.
- [ ] Revisar separadamente marcas, logos, fontes e materiais visuais.
- [ ] Registrar o inventário por versão da ISO.

> Este documento é uma política técnica de organização, não um parecer jurídico. A conformidade final depende dos componentes e versões efetivamente distribuídos.
