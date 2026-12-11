#include <stdlib.h> 
#include <stdio.h>
extern long swankill(int pid);
int main(void) 
{
    int pid;
    scanf("%d",&pid);
    swankill(pid);
}
