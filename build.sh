#!/usr/bin/env bash
set -ex

input=(
    modules/Top.sv
    modules/UartSerialize.sv
    modules/UartDeserialize.sv
    modules/HexDisplay.sv
    modules/SegmentDisplay.sv
    modules/Vga.sv
    modules/Bitmap.sv
)

mkdir -p output

if [ "$1" = "--metaprogram" ]; then
    clang -Wall -fsanitize=undefined -o output/Metaprogram code/Metaprogram.c
    output/Metaprogram
    exit 0
fi

# -Q Hides the license notice printed at the start.
if [ "$1" = "--simulate-uart" ]; then
    yosys -Q modules/UartSerialize.sv <<< "chparam -set CLOCKS_PER_BIT 2 UartSerialize; write_cxxrtl output/UartSerialize.hpp;"
    clang++ -std=c++20 -I . -o output/UartSerialize code/UartSerialize.cpp
    ./output/UartSerialize
elif [ "$1" = "--simulate-vga" ]; then
    yosys -Q modules/VgaTop.sv modules/Vga.sv << END
chparam -set TOTAL_COLUMNS          7 VgaTop;
chparam -set TOTAL_ROWS             5 VgaTop;
chparam -set ACTIVE_COLUMNS         2 VgaTop;
chparam -set ACTIVE_ROWS            2 VgaTop;
chparam -set FRONT_PORCH_HORIZONTAL 1 VgaTop;
chparam -set BACK_PORCH_HORIZONTAL  2 VgaTop;
chparam -set FRONT_PORCH_VERTICAL   1 VgaTop;
chparam -set BACK_PORCH_VERTICAL    1 VgaTop;
write_cxxrtl output/Vga.hpp;
END
    clang++ -std=c++20 -I . -o output/Vga code/Vga.cpp
    output/Vga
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
