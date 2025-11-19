#include <stdio.h>
#include "soma.h"
#include "subtrai.h"
#include "fatorial.h"
#include "maximo.h"
#include "minimo.h"
#include "potencia.h"

int main(void)
{
    int a = 4, b = 6;
    int r_soma = soma(a, b);
    int r_sub = subtrai(a, b);
    int r_fat = fatorial(5);
    int r_max = maximo(10, 7);
    int r_min = minimo(10, 7);
    int r_pow = potencia(2, 8);

    printf("soma(%d, %d) = %d\n", a, b, r_soma);
    printf("subtrai(%d, %d) = %d\n", a, b, r_sub);
    printf("fatorial(5) = %d\n", r_fat);
    printf("maximo(10, 7) = %d\n", r_max);
    printf("minimo(10, 7) = %d\n", r_min);
    printf("potencia(2, 8) = %d\n", r_pow);

    return 0;
}
