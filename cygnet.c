#include <stdio.h>
extern void cygnet(const char *proc);
int main(void)
{
    char proc [256];
    scanf("%255s", proc);
    cygnet(proc);
}

