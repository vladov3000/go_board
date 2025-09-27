#!/usr/bin/env bash
set -ex

input=(
    modules/Top.sv
    modules/UartSerialize.sv
    modules/UartDeserialize.sv
    modules/HexDisplay.sv
    modules/SegmentDisplay.sv
)

mkdir -p output

# -Q Hides the license notice printed at the start.
if [ "$1" = "--simulate" ]; then
    yosys -Q modules/UartSerialize.sv <<< "chparam -set CLOCKS_PER_BIT 2 UartSerialize; write_cxxrtl output/UartSerialize.hpp;"
    clang++ -std=c++20 -I . -o output/UartSerialize tests/UartSerialize.cpp
    ./output/UartSerialize
else
    yosys -Q "${input[@]}" <<< "synth_ice40 -json output/Top.json -top Top;"
fi

if [ "$1" = "--pack" ] || [ "$1" = "--program" ]; then
    nextpnr-ice40 --hx1k --package vq100 --pcf nandland_go_board.pcf --asc output/Top.asc --json output/Top.json --freq 25
    icepack output/Top.asc output/Top.bin
fi

if [ "$1" = "--program" ]; then
    iceprog output/Top.bin
fi
