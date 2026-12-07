#!/usr/bin/env bash
set -eu

# Esempi d'uso
#   ./simula_es01.sh sim      Esegue entrambi i testbench
#   ./simula_es01.sh wave-2   Simula il MUX 2:1 e apre GTKWave
#   ./simula_es01.sh wave-4   Simula il MUX 4:1 e apre GTKWave
#
# Dopo la simulazione puoi anche aprire direttamente i file già generati
#   gtkwave build/tb_mux_2to1.vcd es01/tb_mux_2to1.gtkw
#   gtkwave build/tb_mux_4to1.vcd es01/tb_mux_4to1.gtkw
#
# Lo script usa il Makefile dalla radice del progetto.
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"

case "${1:-sim}" in
    sim)    exec make es01 ;;
    wave-2) exec make wave TOP=tb_mux_2to1 ;;
    wave-4) exec make wave TOP=tb_mux_4to1 ;;
    -h|--help) printf 'Uso: %s [sim|wave-2|wave-4]\n' "$0" ;;
    *)
        printf 'Uso: %s [sim|wave-2|wave-4]\n' "$0" >&2
        exit 2
        ;;
esac
