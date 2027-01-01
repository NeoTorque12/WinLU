#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (C) 2026 Projeto WinLU
"""Baixa os instaladores oficiais do Brave para Windows e Android."""

import json
import re
import shutil
import sys
import urllib.request

API = "https://api.github.com/repos/brave/brave-browser/releases?per_page=100&page={}"
ARQUIVOS = {
    "BraveSetup.exe": r"^BraveBrowserStandaloneSetup\.exe$",
    "Brave.apk": r"^(Brave)?Mono(x64|X64)\.apk$",
}


def abrir(url):
    pedido = urllib.request.Request(url, headers={"User-Agent": "winlu-build"})
    return urllib.request.urlopen(pedido, timeout=120)


def versoes_estaveis():
    """Versões do canal estável, da mais nova para a mais antiga.

    O Brave publica muitas versões Beta e Nightly, às vezes sem marcá-las como
    prévias; a estável pode estar várias páginas atrás.
    """
    for pagina in range(1, 11):
        with abrir(API.format(pagina)) as resposta:
            lote = json.load(resposta)
        if not lote:
            return
        for versao in lote:
            if not versao["prerelease"] and (versao["name"] or "").startswith("Release"):
                yield versao


def main(destino):
    versoes = []
    fonte = versoes_estaveis()
    for nome, padrao in ARQUIVOS.items():
        def achar(lista):
            return next((a for v in lista for a in v["assets"]
                         if re.match(padrao, a["name"], re.I)), None)
        item = achar(versoes)
        while item is None:
            versao = next(fonte, None)
            if versao is None:
                sys.exit(f"{nome} não encontrado nas versões estáveis do Brave")
            versoes.append(versao)
            item = achar([versao])
        with abrir(item["browser_download_url"]) as origem:
            with open(f"{destino}/{nome}", "wb") as saida:
                shutil.copyfileobj(origem, saida)
        print(f"Brave: {item['name']} -> {nome}")


if __name__ == "__main__":
    main(sys.argv[1])
