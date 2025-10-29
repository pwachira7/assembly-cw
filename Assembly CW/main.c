#include <stdio.h>

int factorial(int n); // declaration of external assembly function

int main() {
    int n;
    printf("Enter a number: ");
    scanf("%d", &n);

    int result = factorial(n);
    printf("Factorial of %d is %d\n", n, result);

    return 0;
}
