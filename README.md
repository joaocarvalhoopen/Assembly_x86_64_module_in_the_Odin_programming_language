# Assembly x86_64 module in the Odin programming language
A simple example, of making a function in assembly and calling it from Odin.

## Description
I made this simple example because I searched for it online and didn't found any example on the internet for the Odin programming language. This is for Linux, and it uses GCC as the assembler, to transform a assembly .s file into a compiled object .o file. Then Odin makes the bindings and when it compiles it links the assembly compiled object to the Odin main and other code and generates the executable. The assembly code call the malloc function that is on libc, but because Odin links it to the libc it all works just like if a main.c in C was compiled and linked with GCC. You have the C code version of the assembly code, that you should read first and then the assembly .s version that is very well commented that you should read next, read the ABI - Aplication Binary Interface PDF on the References to learn about the calling convertions on Linux for x86_64. The small list of registers used to pass the arguments to the assembly function and return value is documented below and in the comments of the assembly code.


## Compile and run

``` bash
make

as   -o assembly_x86_64_module/sum_b.o assembly_x86_64_module/sum_b.s
odin build . -out:assembly_x86_64_in_odin.exe

make run

./assembly_x86_64_in_odin.exe

Start call to assembly x86_64:
a : [0, 1, 2, 3, 4]
b : [0, 1, 2, 3, 4]
c[ i ] = a[ i ] + b[ i ]
c : [0, 2, 4, 6, 8]
response : [ Hellope! ]
res : [ Hello ]
...the end!

```


## How to compile the assembly file into a object file on Linux.

``` bash
# We can use GCC for that.

gcc -c sum.s -o sum.o

```

## How to link with a C file into a program.

``` bash
gcc main.c sum.o -o test.exe

# Use gcc ( not ld ) for linking because malloc lives in libc and gcc wires up the right startup + libraries.

```

## ABI registers Calling convention for the sum_b function

```
On x86-64 System V ABI, the first args arrive in registers:

a -> RDI

b -> RSI

c -> RDX

len -> RCX ( 32-bit part: ECX )

response -> R8 ( pointer to pointer )

Return value is in RAX.

Also: before calling another function ( like malloc ), the stack must be 16-byte aligned. The push rbx makes that alignment correct for the call malloc.

```

## Linux ABI - Aplication Binary Interface for x86_64 

- ABI do Linux <br>
  System V Application Binary Interface AMD64 Architecture Processor Supplement Draft Version 0.99.6 <br>
  [https://refspecs.linuxbase.org/elf/x86_64-abi-0.99.pdf](https://refspecs.linuxbase.org/elf/x86_64-abi-0.99.pdf)

- Stack Overflow - Where is the x86-64 System V ABI documented? <br>
  [https://stackoverflow.com/questions/18133812/where-is-the-x86-64-system-v-abi-documented](https://stackoverflow.com/questions/18133812/where-is-the-x86-64-system-v-abi-documented)  

- System V ABI <br>
  [https://wiki.osdev.org/System_V_ABI](https://wiki.osdev.org/System_V_ABI) 

- x86 calling conventions <br>
  [https://en.wikipedia.org/wiki/X86_calling_conventions](https://en.wikipedia.org/wiki/X86_calling_conventions) 


## Good books on Assembly

I only have some what old books on assembly, but a good current and updated book on x86_64 and SIMD for Linux and Windows mite be the following, once I show a very nice interview with the author about the book:

- Modern X86 Assembly Language Programming : Covers X86 64-bit, AVX, AVX2, and AVX-512 Third Edition <br>
  by Daniel Kusswurm


## License
MIT Open Source License

## Have fun
Best regards, <br>
Joao Carvalho
