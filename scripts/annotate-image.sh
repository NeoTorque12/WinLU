#!/bin/bash
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (C) 2026 Projeto WinLU
#
# Publica uma imagem como anotações do GitHub Actions (base64 em pedaços).
set -euo pipefail
[ -s "$1" ] || exit 0
i=0
base64 -w0 "$1" | fold -w 3500 | head -n "${3:-9}" | while read -r chunk || [ -n "$chunk" ]; do
    echo "::notice title=img-$2-$i::$chunk"
    i=$((i + 1))
done
