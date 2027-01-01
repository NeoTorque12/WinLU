#!/bin/bash
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (C) 2026 Projeto WinLU
#
# Publica uma imagem como anotações do GitHub Actions (base64 em pedaços).
set -euo pipefail
[ -s "$1" ] || exit 0
# $3 = primeiro pedaço a publicar (o GitHub aceita 10 anotações por etapa).
i=${3:-0}
base64 -w0 "$1" | fold -w 3900 | { tail -n +$((i + 1)); echo; } | { grep . || true; } |
    awk 'NR <= 9' | while read -r chunk; do
    echo "::notice title=img-$2-$i::$chunk"
    i=$((i + 1))
done
