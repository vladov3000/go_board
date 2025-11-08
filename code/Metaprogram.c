#include <stdio.h>
#include <stdint.h>

#define STB_IMAGE_IMPLEMENTATION
#include "stb_image.h"

#define length(array) (sizeof(array) / sizeof((array)[0]))

typedef unsigned char uchar;
typedef uint64_t      Glyph;

static Glyph make_glpyh(uchar* pixels, int width, int depth, int row, int column) {
    Glyph glyph = 0;
    for (int row_offset = 0; row_offset < 8; row_offset++) {
        for (int column_offset = 0; column_offset < 8; column_offset++) {
            // printf("%d %d\n", row + row_offset, column + column_offset);
            int pixel_i = depth * (width * (row + row_offset) + column + column_offset);
            int color   = pixels[pixel_i] & 1;
            glyph      |= (uint64_t) color << (8 * row_offset + column_offset);
        }
    }
    return glyph;
}

static void print_glyphs(Glyph* glyphs, int count, int* printed) {
    int vector = *printed % 16;
    printf("%c .INIT_%X(256'h", vector == 0 ? '(' : ',', vector);
    for (int i = count - 1; i >= 0; i--) {
        Glyph glyph = glyphs[i];
        printf("%016llX", glyph);
    }
    puts(")");
    (*printed)++;
}

int main() {
    int    width  = 0;
    int    height = 0;
    int    depth  = 0;
    uchar* pixels = stbi_load("ascii.png", &width, &height, &depth, 0);

    printf("width = %d height = %d depth = %d\n", width, height, depth);

    Glyph glyphs[4]   = {};
    int   glyph_count = 0;
    int   printed     = 0;

    int glyph_size = 8;
    for (int row = 0; row < height; row += glyph_size) {
        for (int column = 0; column < width; column += glyph_size) {
            glyphs[glyph_count] = make_glpyh(pixels, width, depth, row, column);
            glyph_count++;

            if (glyph_count == length(glyphs)) {
                print_glyphs(glyphs, glyph_count, &printed);
                glyph_count = 0;
            }
        }
    }
}
