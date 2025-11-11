#include <stdio.h>
#include <stdint.h>

#define STB_IMAGE_IMPLEMENTATION
#include "stb_image.h"

typedef unsigned char uchar;
typedef uint64_t      Glyph;

static Glyph make_glpyh(uchar* pixels, int width, int depth, int row, int column) {
    Glyph glyph = 0;
    for (int row_offset = 0; row_offset < 8; row_offset++) {
        for (int column_offset = 0; column_offset < 8; column_offset++) {
            int pixel_i = depth * (width * (row + row_offset) + column + column_offset);
            int color   = pixels[pixel_i] & 1;
            glyph      |= (uint64_t) color << (8 * row_offset + column_offset);
        }
    }
    return glyph;
}

static void print_glyph(Glyph glyph, FILE* output) {
    for (int bit = 56; bit >= 0; bit -= 8) {
        int byte = (glyph >> bit) & 0xFF;
        fprintf(output, "%02x", byte);
    }
    fputc('\n', output);
}

int main() {
    int    width  = 0;
    int    height = 0;
    int    depth  = 0;
    uchar* pixels = stbi_load("ascii.png", &width, &height, &depth, 0);
    assert(pixels != NULL);

    printf("width = %d height = %d depth = %d\n", width, height, depth);

    FILE* output = fopen("output/bitmap.mem", "w+");
    assert(output != NULL);

    int glyph_size = 8;
    for (int row = 0; row < height; row += glyph_size) {
        for (int column = 0; column < width; column += glyph_size) {
            Glyph glyph = make_glpyh(pixels, width, depth, row, column);
            print_glyph(glyph, output);
        }
    }
}
