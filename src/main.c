#include <stdio.h>
#include "delay.h"
#include "rand.h"


#define SAMPLE_COUNT    5
#define DELAY_MS        500


int main(void)
{
    rand_init();

    for (int i = 1; i <= SAMPLE_COUNT; i++) {
        fprintf(stdout, "%2d: %d\n", i, rand_range(1, 100));
        delay_ms(DELAY_MS);
    }

    return 0;
}
