#include <cstdio>

consteval int square(int x)
{
    return x * x;
}

int main()
{
    constexpr int answer = square(7);

    static_assert(answer == 49);

    std::printf("C++23: %d\n", answer);

    return 0;
}
