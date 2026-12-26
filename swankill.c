#include <stdlib.h>
#include <stdio.h>
extern long swankill(int pid);

int main(int argc, char **argv)
{
    if (argc > 1) {
        swankill(atoi(argv[1]));
        return 0;
    }
    int pid;
    if (scanf("%d", &pid) == 1) {
        swankill(pid);
    }
    return 0;
}

