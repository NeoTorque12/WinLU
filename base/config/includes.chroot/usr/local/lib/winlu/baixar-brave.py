#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (C) 2026 Projeto WinLU
"""Baixa os instaladores oficiais do Brave para Windows e Android."""

import json
import re
import shutil
import sys
import urllib.request

API = "https://api.github.com/repos/brave/brave-browser/releases?per_page=40"
ARQUIVOS = {
    "BraveSetup.exe": r"^BraveBrowserStandaloneSetup\.exe$",
    "Brave.apk": r"^(Brave)?Mono(x64|X64)\.apk$",
}


def abrir(url):
    pedido = urllib.request.Request(url, headers={"User-Agent": "winlu-build"})
    return urllib.request.urlopen(pedido, timeout=120)


def main(destino):
    with abrir(API) as resposta:
        versoes = [v for v in json.load(resposta) if not v["prerelease"]]
    for nome, padrao in ARQUIVOS.items():
        item = next((a for v in versoes for a in v["assets"]
                     if re.match(padrao, a["name"], re.I)), None)
        if item is None:
            nomes = sorted(a["name"] for v in versoes[:3] for a in v["assets"]
                           if a["name"].endswith((".apk", ".exe")))
            sys.exit(f"{nome} não encontrado. Disponíveis: {nomes}")
        with abrir(item["browser_download_url"]) as origem:
            with open(f"{destino}/{nome}", "wb") as saida:
                shutil.copyfileobj(origem, saida)
        print(f"Brave: {item['name']} -> {nome}")


if __name__ == "__main__":
    main(sys.argv[1])
