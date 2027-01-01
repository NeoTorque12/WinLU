#!/bin/bash
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (C) 2026 Projeto WinLU
#
# Gera a imagem live (ISO híbrida) do WinLU. Deve rodar como root em um
# Debian da mesma versão da imagem (ou use scripts/build-docker.sh).
#
# Uso: base/build.sh [amd64|i386]
set -euo pipefail

ARCH="${1:-amd64}"
case "$ARCH" in
  amd64) SUITE=trixie;   FLAVOUR=amd64 ;;
  # O Debian 13 não tem kernel i386; 32-bit fica no Debian 12.
  i386)  SUITE=bookworm; FLAVOUR=686 ;;
  *) echo "Arquitetura não suportada: $ARCH (use amd64 ou i386)" >&2; exit 2 ;;
esac

[ "$(id -u)" -eq 0 ] || { echo "Rode como root." >&2; exit 1; }
command -v lb >/dev/null || { echo "Instale o pacote live-build." >&2; exit 1; }
. /etc/os-release
[ "${VERSION_CODENAME:-}" = "$SUITE" ] || {
  echo "A imagem $ARCH precisa ser construída no Debian $SUITE (use scripts/build-docker.sh)." >&2
  exit 1
}

SRC="$(cd "$(dirname "$0")" && pwd)"
OUT="${OUT:-$SRC/../out}"
WORK="${WORK:-/var/tmp/winlu-build-$ARCH}"

# live-build precisa de um sistema de arquivos que aceite device nodes,
# por isso o trabalho é feito fora da árvore do repositório.
rm -rf "$WORK"
mkdir -p "$WORK" "$OUT"
cp -a "$SRC/config" "$WORK/config"
cd "$WORK"

lb config \
  --mode debian \
  --distribution "$SUITE" \
  --architectures "$ARCH" \
  --linux-flavours "$FLAVOUR" \
  --archive-areas "main non-free-firmware" \
  --apt-recommends false \
  --apt-indices false \
  --security true \
  --updates true \
  --debian-installer none \
  --memtest none \
  --binary-images iso-hybrid \
  --iso-volume "WinLU $ARCH" \
  --bootappend-live "boot=live components quiet username=winlu user-fullname=WinLU hostname=winlu locales=pt_BR.UTF-8 timezone=America/Sao_Paulo noautologin noxautologin overlay-size=75%"

lb build

ISO=$(find . -maxdepth 1 -name '*.iso' | head -n1)
[ -n "$ISO" ] || { echo "Nenhuma ISO foi gerada." >&2; exit 1; }
mv "$ISO" "$OUT/winlu-$ARCH.iso"
cp ./*.packages "$OUT/winlu-$ARCH.packages" 2>/dev/null || true
(cd "$OUT" && sha256sum "winlu-$ARCH.iso" > "winlu-$ARCH.iso.sha256")
echo "Imagem pronta: $OUT/winlu-$ARCH.iso"
