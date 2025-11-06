#include <cxxrtl/cxxrtl.h>
#include <cxxrtl/cxxrtl_vcd.h>
#include <fstream>

#include "../output/Vga.hpp"

int main() {
    cxxrtl_design::p_VgaTop top;

    cxxrtl::debug_items all_debug_items;
    top.debug_info(&all_debug_items, nullptr, "");

    cxxrtl::vcd_writer vcd;
    vcd.timescale(1, "us");
    vcd.add_without_memories(all_debug_items);

    std::ofstream waves("output/waves.vcd");

    value<1>& clock = top.p_i__clock;

    for (uint64_t step = 0; step < 1000; step++) {
        clock.set(true);
    
        top.step();
        vcd.sample(2 * step + 1);

        clock.set(false);

        top.step();
        vcd.sample(2 * step + 2);

        waves << vcd.buffer;
        vcd.buffer.clear();
    }
}
