
.intel_syntax noprefix                   # Use Intel syntax ( no %reg prefixes ).

.section .text                           # Start the executable code section.
.globl sum_b                             # Export symbol 'sum' for the linker,
                                         # so 'sum' is visible the linker from
                                         # other files like C.
.type sum_b, @function                   # Mark 'sum' as a function.

sum_b:                                   # Function entry label.
    push rbx                             # Save callee - saved RBX AND align stack for calls
                                         # That is, fix stack aligment before calling malloc( )

    xor eax, eax                         # Set i = 0  ( use EAX as the loop counter )

.Lloop:                                  # Loop label.
    cmp eax, ecx                         # Compare i ( EAX ) with len ( ECX ).
    jge .Lafter_loop                     # if i >>= len, exit loop,
                                         # Jump to label if greater of equal.

                                         # rax is the longer register nomenclature of eax
    movsd xmm0, qword ptr [rdi + rax*8]  # xmm0 = a[ i ]   ( a in RDI ), load a[ i ] from memory into xmm0
    movsd xmm1, qword ptr [rsi + rax*8]  # xmm1 = b[ i ]   ( b in RSI ), load b[ i ] from memory into xmm1
    addsd xmm0, xmm1                     # xmm0 = xmm0 + xmm1   add double xmm0 = a[ i ] + b [ i ]
    movsd qword ptr [rdx + rax*8], xmm0  # c[i] = xmm0   ( c in RDX ),
                                         # store result that is in xmm0 into memory c[ i ]

    inc eax                              # i++
    jmp .Lloop                           # repeat loop
                                         # Unconditional Jumo to the label .Lloop

.Lafter_loop:                            # Label after the LOOP.
    lea rax, [rip + .Lhello_bla]         # RAX = load address of literal "Hello_Bla!" into RAX register.
    mov qword ptr [r8], rax              # *response = "Hello_Bla!" ( response is char** in R8 )

    mov edi, 6                           # argument to malloc: 6 bytes ( sizeof( "Hello" ) ) includes \0
    call malloc                          # res = malloc( 6 ); returns pointer in RAX

    test rax, rax                        # check if res == NULL
                                         # set flags based on whether pointer is NULL.
    je .Lmalloc_fail                     # if NULL, return NULL

    mov rbx, rax                         # save base pointer 'res' in RBX ( callee-saved )
                                         # Don't forget that rax has the return addres
                                         # of the malloc allocated memmory.

    # Write "Hello\0" into the allocated buffer.
    # This is equivalent to my_ptr increments, but done with fixed offsets.
    mov byte ptr [rbx + 0], 'H'          # res[ 0 ] = 'H'
    mov byte ptr [rbx + 1], 'e'          # res[ 1 ] = 'e'
    mov byte ptr [rbx + 2], 'l'          # res[ 2 ] = 'l'
    mov byte ptr [rbx + 3], 'l'          # res[ 3 ] = 'l'
    mov byte ptr [rbx + 4], 'o'          # res[ 4 ] = 'o'
    mov byte ptr [rbx + 5], 0            # res[ 5 ] = '\0'

    mov rax, rbx                         # return value = res ( put pointer in RAX )

    pop rbx                              # restore RBX
    ret                                  # return

.Lmalloc_fail:                           # Label for failaire of the malloc( )
    xor eax, eax                         # return NULL (RAX = 0)
    pop rbx                              # restore RBX
    ret                                  # return

.Lsum_b_end:                             # end label ( still in .text )
.size sum_b, .Lsum_b_end - sum_b         # size = end - start ( constant within .text )
                                         # Emit symbol size for debugging/tools
                                         # Record function size metadata.


                                         # Put constants in read only memory.
.section .rodata                         # Read-only data section ( string literals )
.Lhello_bla:
    .asciz "Hellope!"                   # "Hellope!\0"
                                         # Emits bytes for the string plus \0.
