#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (C) 2026 Projeto WinLU
"""Baixa as imagens Android oficiais do Waydroid e confere o SHA-256."""

import hashlib
import json
import os
import sys
import urllib.request
import zipfile

CANAIS = (
    "https://ota.waydro.id/system/lineage/waydroid_x86_64/VANILLA.json",
    "https://ota.waydro.id/vendor/waydroid_x86_64/MAINLINE.json",
)


def abrir(url):
    pedido = urllib.request.Request(url, headers={"User-Agent": "winlu-build"})
    return urllib.request.urlopen(pedido, timeout=120)


def main(destino):
    os.makedirs(destino, exist_ok=True)
    for canal in CANAIS:
        with abrir(canal) as resposta:
            item = max(json.load(resposta)["response"], key=lambda i: i["datetime"])
        arquivo = os.path.join("/var/tmp", item["filename"])
        soma = hashlib.sha256()
        with abrir(item["url"]) as origem, open(arquivo, "wb") as saida:
            while bloco := origem.read(1 << 20):
                soma.update(bloco)
                saida.write(bloco)
        if soma.hexdigest() != item["id"]:
            sys.exit(f"SHA-256 incorreto em {item['filename']}")
        with zipfile.ZipFile(arquivo) as pacote:
            pacote.extractall(destino)
        os.remove(arquivo)
        print(f"Android: {item['filename']} ({item['id']})")


if __name__ == "__main__":
    main(sys.argv[1])
