/* SPDX-License-Identifier: GPL-3.0-or-later
 * Copyright (C) 2026 Projeto WinLU
 *
 * Programa Windows mínimo usado nos testes: mostra uma janela cujo título
 * informa se ele foi compilado para 32 ou 64 bits.
 */
#include <windows.h>

int WINAPI WinMain(HINSTANCE inst, HINSTANCE prev, LPSTR cmd, int show)
{
    const char *titulo = sizeof(void *) == 8 ? "WinLU teste 64" : "WinLU teste 32";

    MessageBoxA(NULL, "Programa do Windows rodando no WinLU.", titulo, MB_OK);
    return 0;
}
