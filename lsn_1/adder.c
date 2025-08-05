#include <stdint.h>
#include <stdio.h> 

//Declare internal asm function 
extern void x264_add_values_sse2(uint8_t *src, const uint8_t *src2);

#define add_values x264_add_values_sse2
int main() 
{
    // Initialize 16 bytes of input data
    uint8_t a[16] = {
        1, 2, 3, 4,
        5, 6, 7, 8,
        9, 10, 11, 12,
        13, 14, 15, 16
    };
    uint8_t b[16] = {
        16, 15, 14, 13,
        12, 11, 10, 9,
        8, 7, 6, 5,
        4, 3, 2, 1
    };


    // call simd func
    add_values(a,b ); 

     // Print the result
    printf("Result:\n");
    for (int i = 0; i < 16; ++i) {
        printf("%d ", a[i]);
    }
    printf("\n");

    return 0;
}
