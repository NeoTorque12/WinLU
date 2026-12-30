# Política de licenciamento do WinLU

**Situação:** política inicial; a conformidade de cada release depende da auditoria do conteúdo efetivamente distribuído.  
**Licença do código original do WinLU:** GNU GPL-3.0-or-later.  
**Texto integral:** arquivo [LICENSE](../LICENSE) na raiz do repositório.

## 1. Código original do WinLU

Salvo indicação explícita em contrário, scripts, ferramentas e componentes originais desenvolvidos para o WinLU são distribuídos sob GNU GPL versão 3 ou, à escolha de quem recebe, qualquer versão posterior.

Os arquivos-fonte devem preservar avisos de direitos autorais e identificadores SPDX. Cabeçalho recomendado:

```text
SPDX-License-Identifier: GPL-3.0-or-later
Copyright (C) 2026 Projeto WinLU
```

O ano e o titular devem ser ajustados quando necessário. Não atribuir direitos autorais a colaboradores sem confirmar a autoria e os termos acordados.

## 2. Componentes de terceiros

A GPL do WinLU **não substitui nem altera** as licenças de Debian, Linux, Wine, Waydroid, LineageOS, Brave ou qualquer outro projeto externo.

Cada componente mantém seus próprios titulares, avisos, condições e licenças. A presença de um componente na ISO não significa que ele esteja relicenciado sob GPL-3.0-or-later.

Consulte [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md) para a visão inicial dos projetos conhecidos, fontes oficiais e providências de revisão. Esse documento é deliberadamente preliminar: não é um inventário completo da ISO nem uma autorização de redistribuição.

Não copiar um componente para o repositório nem relicenciá-lo como GPL apenas porque ele é incluído na ISO.

## 3. Dependências da imagem

A lista direta de pacotes está em `base/config/package-lists/`. Ela não representa todas as dependências instaladas: o APT instala também dependências transitivas. Portanto, a lista direta **não é uma lista jurídica completa** de componentes distribuídos.

Após cada build de release, gerar o inventário a partir dos pacotes efetivamente instalados na imagem e dos arquivos de copyright fornecidos pelos pacotes Debian, normalmente em `/usr/share/doc/<pacote>/copyright`. Preservar os textos originais; não resumir ou substituir esses avisos por uma licença genérica.

Imagens e arquivos baixados fora do APT — incluindo imagens Android — precisam de inventário separado, com origem, versão, hash, avisos, licenças e condições de redistribuição.

## 4. Inventário de terceiros por release

Cada release distribuída deve incluir um inventário contendo, no mínimo:

- nome e versão exata do pacote/componente;
- origem/projeto e URL, quando disponível;
- titular(es) dos direitos autorais;
- identificador e texto da licença, quando verificáveis;
- caminho do aviso de copyright/licença incluído na distribuição;
- alterações feitas pelo WinLU, se houver;
- origem e hash de imagens ou artefatos externos;
- situação da revisão de redistribuição.

Preferir um SBOM em formato SPDX ou CycloneDX. Não declarar uma licença quando os metadados não permitirem confirmá-la; marcar o item para revisão.

## 5. Firmware, drivers, codecs e marcas

Firmware, microcódigo, drivers proprietários, codecs, fontes, imagens, ícones e marcas podem ter termos diferentes dos pacotes de código livre. Eles exigem análise individual antes de serem incluídos ou redistribuídos.

A configuração de build deve documentar quais repositórios e componentes Debian foram habilitados. Qualquer inclusão futura de outras áreas ou repositórios deve passar por revisão de licenças e redistribuição.

## 6. Verificação antes de publicar

- [ ] Conferir o inventário/SBOM dos componentes realmente presentes na ISO.
- [ ] Preservar os arquivos `copyright` e textos de licença dos componentes.
- [ ] Verificar dependências transitivas e arquivos não empacotados.
- [ ] Revisar separadamente imagens Android e componentes baixados externamente.
- [ ] Verificar firmware, drivers, codecs, fontes, ícones, temas e outros ativos.
- [ ] Confirmar que os avisos e fontes exigidos pelas licenças acompanham a distribuição.
- [ ] Confirmar as condições de redistribuição de cada artefato incluído.
- [ ] Registrar o inventário e os hashes por versão da ISO.
- [ ] Não publicar a release enquanto houver componentes de origem ou direitos de redistribuição desconhecidos.

> Este documento é uma política técnica de organização, não um parecer jurídico nem uma certificação. A conformidade final depende dos componentes e versões efetivamente distribuídos e deve ser revisada antes de uma distribuição pública ou comercial.
