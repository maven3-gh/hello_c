#include <stdio.h>
#include <stdlib.h>

#define ARRAY_LEN(arr) (sizeof(arr) / sizeof((arr)[0]))

static void print_stats(const int *data, int n) {
    int min = data[0], max = data[0], sum = 0;
    for (int i = 0; i < n; i++) {
        if (data[i] < min) min = data[i];
        if (data[i] > max) max = data[i];
        sum += data[i];
    }
    printf("  count : %d\n", n);
    printf("  min   : %d\n", min);
    printf("  max   : %d\n", max);
    printf("  mean  : %.2f\n", (double)sum / n);
}

int main(void) {
    int scores[] = {42, 87, 19, 65, 93, 31, 78, 55, 12, 100};
    int n = (int)ARRAY_LEN(scores);

    printf("=== Score Stats ===\n");
    print_stats(scores, n);
    printf("===================\n");

    return EXIT_SUCCESS;
}
