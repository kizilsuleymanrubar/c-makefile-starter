#include <time.h>


void delay_ms(unsigned int ms)
{
    clock_t start = clock();
    double ticks = (double)ms * CLOCKS_PER_SEC / 1000.0;
    while ((double)(clock() - start) < ticks);
}
