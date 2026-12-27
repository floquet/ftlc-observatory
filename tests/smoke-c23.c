#include <stdio.h>

int main(void)
{
    constexpr int answer = 42;

    static_assert(answer == 42);

    printf("C23: %d\n", answer);

    return 0;
}
