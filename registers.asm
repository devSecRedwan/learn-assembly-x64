; What are registers

; registers are place we can store numbers

; AL (8-bits) AH(8-bits) 
; AX (16-bits) (AH | AL >> 8)

mov ax, 0xfff4
; AL = F4
; AH = FF

mov ah, 0xf3
; AX = F3F4

; EAX = 32 bits | AX (Lower 16 bits)
mov eax, 0xf4f4ffff
; AX = FFFF
; EAX = F4F4 (can't access E separately)

; RAX = 64 bits 
; R | EAX
; R (upper 32 bits) EAX (lower 32 bits)
mov rax, 0xf4f4f4f4ffffffff
; EAX = ffffffff
; R = f4f4f4f4 (R can't be accessed alone)

; AX, CX, DX, BX
; CX (CH | CL) ; 16 bits ECX (32 bits) RCX (64 bits)
; AX (AH | AL) ; 16 bits EAX (32 bits) RAX (64 bits)
; DX (DH | DL) ; 16 bits EDX (32 bits) RDX (64 bits)
; BX (BH | BL) ; 16 bits EBX (32 bits) RBX (64 bits)


; RAX EAX AX AH AL = Mathematical operations, i.e. addition, multiplication, etc.
; RCX ECX CX CH CL = Loop counters, shift counts, etc.
; RDX EDX DX DH DL = I/O operations, e.g. sys_write, sys_read, etc.
; RBX EBX BX BH BL = Base pointer for data access in memory, e.g. accessing global variables, etc.


; Stack pointer
; RSP(64 bit), ESP(32 bit), AND SP(16 bit)
; Points to anywhere in memory
; push instruction called decrements by one word
; pop instruction called increments by one word

; RBp (64 bit), EBP(32 bit), and BP(16 bit)
; Points to an old stack pointer.
; Can also relatively address on the  stack

; RDI (64 BIT) EDI (32 BIT) DI (16 BIT)
; Used for string or data copying instructions
; for output  

; RSI (64 bit) ESI (32 bit) SI (16 bit)
; Used for string or data copying instructions
; for input.