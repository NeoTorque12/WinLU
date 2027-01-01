# Como construir a imagem

## Requisitos

- Linux x86-64 com Docker (recomendado), ou Debian nativo da mesma versão da
  imagem com o pacote `live-build`.
- Acesso aos repositórios do Debian.
- Cerca de 25 GB livres em disco (folga recomendada).
- No amd64, o build também baixa a imagem Android de `ota.waydro.id`.

## Com Docker

```sh
scripts/build-docker.sh amd64   # Debian 13, x86-64
scripts/build-docker.sh i386    # Debian 12, 32-bit
```

O contêiner roda com `--privileged`, necessário para o `debootstrap`.

## Em um Debian nativo

```sh
sudo apt install live-build ca-certificates
sudo base/build.sh amd64        # no trixie
sudo base/build.sh i386         # no bookworm
```

## Saída (`out/`)

| Arquivo | Conteúdo |
|---|---|
| `winlu-<arq>.iso` | ISO híbrida (CD/DVD ou pendrive) |
| `winlu-<arq>.iso.sha256` | Soma de verificação |
| `winlu-<arq>.packages` | Pacotes e versões instalados (base do inventário de `LICENSING.md`) |

Os pacotes vêm dos repositórios vigentes no momento do build, então duas
construções em datas diferentes podem não ser idênticas.

## Pelo GitHub Actions

O workflow `base` constrói e testa as duas arquiteturas quando `base/`,
`scripts/` ou o próprio workflow mudam. A ISO fica nos *artifacts* da execução
(aba **Actions**; exige login no GitHub e expira conforme a retenção do repositório).

## Onde alterar

| Caminho | Função |
|---|---|
| `base/config/package-lists/winlu.list.chroot` | Pacotes |
| `base/config/includes.chroot/` | Arquivos copiados para o sistema |
| `base/config/hooks/normal/` | Ajustes durante o build |
| `base/build.sh` | Opções do `live-build` |
