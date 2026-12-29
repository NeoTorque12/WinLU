#!/bin/bash
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (C) 2026 Projeto WinLU
#
# Constrói a ISO dentro de um contêiner Debian, a partir de qualquer Linux
# com Docker. Uso: scripts/build-docker.sh [amd64|i386]
set -euo pipefail

ARCH="${1:-amd64}"
case "$ARCH" in
  amd64) SUITE=trixie ;;
  i386)  SUITE=bookworm ;;
  *) echo "Arquitetura não suportada: $ARCH" >&2; exit 2 ;;
esac
ROOT="$(cd "$(dirname "$0")/.." && pwd)"

# --privileged é necessário para o debootstrap montar /proc e /dev.
docker run --rm --privileged -v "$ROOT:/src" "debian:$SUITE" bash -ec "
  apt-get update
  apt-get install -y --no-install-recommends live-build ca-certificates
  /src/base/build.sh $ARCH
"
