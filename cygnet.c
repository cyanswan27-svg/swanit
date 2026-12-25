#include <stdio.h>
extern void cygnet(const char *proc);

int main(int argc, char **argv)
{
    if (argc > 1) {
        cygnet(argv[1]);
        return 0;
    }
    char proc[256];
    if (scanf("%255s", proc) == 1) {
        cygnet(proc);
    }
    return 0;
}

