#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (C) 2026 Projeto WinLU
"""Testa a ISO do WinLU no QEMU com 2 GB de RAM.

Modos:
  measure  boot direto do kernel com winlu.measure e coleta o relatório serial
  bios     boot pelo carregador da ISO (BIOS) e confere a tela de login
  uefi     o mesmo, com firmware UEFI (OVMF)
"""

import argparse
import os
import re
import socket
import subprocess
import sys
import tempfile
import time

# Cor de fundo de /usr/share/winlu/wallpaper.svg.
BACKGROUND = bytes((0x14, 0x21, 0x3D))
PASSWORD = "live"  # senha padrão do live-config
OVMF = "/usr/share/ovmf/OVMF.fd"


def extract_kernel(iso, dest):
    listing = subprocess.run(
        ["xorriso", "-indev", iso, "-find", "/live"],
        check=True, capture_output=True, text=True).stdout
    paths = [line.strip("'") for line in listing.splitlines()]
    result = []
    for prefix in ("/live/vmlinuz", "/live/initrd"):
        source = sorted(p for p in paths if p.startswith(prefix))[0]
        target = os.path.join(dest, os.path.basename(prefix))
        subprocess.run(
            ["xorriso", "-osirrox", "on", "-indev", iso,
             "-extract", source, target],
            check=True, capture_output=True)
        result.append(target)
    return result


def monitor(path, command):
    with socket.socket(socket.AF_UNIX) as sock:
        sock.connect(path)
        sock.recv(4096)
        sock.sendall(command.encode() + b"\n")
        time.sleep(3)


def background_ratio(ppm):
    """Fração da tela (PPM P6) ocupada pela cor de fundo do WinLU."""
    with open(ppm, "rb") as handle:
        data = handle.read()
    header = re.match(rb"P6\s+(\d+)\s+(\d+)\s+255\s", data)
    pixels = data[header.end():]
    total = len(pixels) // 3
    hits = sum(pixels[i:i + 3] == BACKGROUND for i in range(0, total * 3, 3))
    return hits / total


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("iso")
    parser.add_argument("--mode", choices=("measure", "bios", "uefi", "install", "disk"),
                        default="measure")
    parser.add_argument("--memory", default="2048", help="MiB")
    parser.add_argument("--cpu", help="modelo de CPU do QEMU (ex.: pentium3)")
    parser.add_argument("--out", default="test-results")
    parser.add_argument("--test-cd", help="ISO com os programas de teste")
    parser.add_argument("--timeout", type=int, default=900, help="segundos")
    parser.add_argument("--uefi", action="store_true", help="modos install e disk em UEFI")
    parser.add_argument("--disk", help="disco virtual (modos install e disk)")
    parser.add_argument("--password", default=PASSWORD)
    args = parser.parse_args()
    serial_mode = args.mode in ("measure", "install", "disk")

    os.makedirs(args.out, exist_ok=True)
    serial = os.path.join(args.out, f"serial-{args.mode}.log")
    screen = os.path.abspath(os.path.join(args.out, f"tela-{args.mode}.ppm"))
    open(serial, "w").close()

    with tempfile.TemporaryDirectory() as tmp:
        sock = os.path.join(tmp, "monitor.sock")
        command = [
            "qemu-system-x86_64", "-m", args.memory, "-smp", "2",
            "-vga", "std", "-display", "none",
            "-serial", f"file:{serial}",
            "-monitor", f"unix:{sock},server,nowait",
        ]
        if args.mode != "disk":
            command += ["-cdrom", args.iso]
        if args.disk:
            command += ["-drive", f"file={args.disk},if=virtio,format=qcow2"]
        if args.test_cd:
            command += ["-drive", f"file={args.test_cd},media=cdrom,index=3"]
        if os.access("/dev/kvm", os.W_OK):
            command += ["-enable-kvm"]
        else:
            print("Aviso: sem KVM, o teste será bem mais lento.")
        cpu = args.cpu or ("host" if "-enable-kvm" in command else None)
        if cpu:
            command += ["-cpu", cpu]
        if args.mode in ("measure", "install"):
            kernel, initrd = extract_kernel(args.iso, tmp)
            command += [
                "-kernel", kernel, "-initrd", initrd, "-append",
                "boot=live components username=winlu user-fullname=WinLU hostname=winlu "
                "locales=pt_BR.UTF-8 timezone=America/Sao_Paulo "
                "noautologin noxautologin overlay-size=75% "
                "console=ttyS0,115200 console=tty0 winlu.measure"
                + ("=instalar" if args.mode == "install" else ""),
            ]
        if args.mode == "uefi" or args.uefi:
            command += ["-bios", OVMF]

        vm = subprocess.Popen(command)
        ok = False
        ratio = 0.0
        logged_in = False
        unlocked = False
        seen = 0

        def shot(name):
            path = os.path.abspath(os.path.join(args.out, f"{name}.ppm"))
            monitor(sock, f"screendump {path}")
        try:
            deadline = time.time() + args.timeout
            while time.time() < deadline and vm.poll() is None:
                time.sleep(10)
                if serial_mode:
                    with open(serial, errors="replace") as handle:
                        text = handle.read()
                    names = re.findall(r"WINLU-SHOT ([\w-]+)\r?\n", text)
                    for name in names[seen:]:
                        shot(name)
                    seen = len(names)
                    if "WINLU-GREETER" in text and not logged_in:
                        shot("login")
                        for key in [*args.password, "ret"]:
                            monitor(sock, f"sendkey {key}")
                        logged_in = True
                    if "WINLU-DIGITAR" in text and not unlocked:
                        for key in ["shift", *args.password, "ret"]:
                            monitor(sock, f"sendkey {key}")
                        unlocked = True
                    if "WINLU-END" in text or "WINLU-FAIL" in text:
                        time.sleep(5)
                        ok = "WINLU-END" in text
                        if args.mode == "measure":
                            shot("desktop")
                            if ok:
                                monitor(sock, "sendkey meta_l")
                                time.sleep(10)
                                shot("menu")
                        else:
                            monitor(sock, "system_powerdown")
                            time.sleep(40)
                        break
                else:
                    monitor(sock, f"screendump {screen}")
                    if os.path.exists(screen):
                        ratio = background_ratio(screen)
                        if ratio > 0.3:
                            ok = True
                            break
            if not ok and vm.poll() is None:
                monitor(sock, f"screendump {screen}")
        finally:
            vm.kill()
            vm.wait()

    with open(serial, errors="replace") as handle:
        text = handle.read()
    if serial_mode:
        report = re.search(r"WINLU-BEGIN(.*?)WINLU-END", text, re.S)
        if report:
            body = report.group(1).replace("\r", "").strip()
            print(body)
            with open(os.path.join(args.out, f"{args.mode}.txt" if args.mode != "measure"
                                   else "memoria.txt"), "w") as handle:
                handle.write(body + "\n")
            if args.mode == "measure":
                ok = (ok and "FALTA" not in body and "SEM_ARQUIVO" not in body
                      and "desligar=yes" in body and "ferramenta_ausente" not in body)
            else:
                ok = ok and "FALTA" not in body
        else:
            print(text[-6000:])
    else:
        if os.path.exists(screen):
            ratio = background_ratio(screen)
        print(f"Tela com a cor de fundo do WinLU: {ratio:.0%}")
    print(f"RESULTADO ({args.mode}, {args.memory} MiB): "
          f"{'OK' if ok else 'FALHOU'}")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
