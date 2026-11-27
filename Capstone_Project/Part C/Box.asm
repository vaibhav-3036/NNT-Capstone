
// Capstone Project - Part C
// Student K = 27
// Box starts at row 27 (16384 + 27*32 = 17248)
// Height = 20 rows
// Width = 16 x ((27 mod 4) + 1) = 64 pixels (four screen words)

// Continuously check keyboard
(START)
    @KBD
    D=M
    @DRAW_SETUP
    D;JGT

    @CLEAR_SETUP
    0;JMP

// Draw black box
(DRAW_SETUP)
    @17248
    D=A
    @address
    M=D

    @20
    D=A
    @count
    M=D

(DRAW_LOOP)
    @4
    D=A
    @width
    M=D

(DRAW_WORD_LOOP)
    @address
    A=M
    M=-1

    @address
    M=M+1

    @width
    MD=M-1
    @DRAW_WORD_LOOP
    D;JGT

    @address
    D=M
    @28
    D=D+A
    @address
    M=D

    @count
    MD=M-1
    @DRAW_LOOP
    D;JGT

    @START
    0;JMP

// Clear box when key is released
(CLEAR_SETUP)
    @17248
    D=A
    @address
    M=D

    @20
    D=A
    @count
    M=D

(CLEAR_LOOP)
    @4
    D=A
    @width
    M=D

(CLEAR_WORD_LOOP)
    @address
    A=M
    M=0

    @address
    M=M+1

    @width
    MD=M-1
    @CLEAR_WORD_LOOP
    D;JGT

    @address
    D=M
    @28
    D=D+A
    @address
    M=D

    @count
    MD=M-1
    @CLEAR_LOOP
    D;JGT

    @START
    0;JMP
