# 1 "SevenSeg.c"
# 1 "<built-in>"
# 1 "<command-line>"
# 1 "SevenSeg.c"
# 1 "SevenSeg.h" 1
# 2 "SevenSeg.c" 2

int SevenSeg()
{
 unsigned int * seg0_addr = (unsigned int *) 0xFFFF2000 + 3;

 *seg0_addr = 0x12;

 while(1);

 return 0;
}
