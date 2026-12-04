// Box.asm  -  Abhinav Krishna, Roll No. 2501730114, K = 14
// Start address = 16384 + 32*9 +10 = 16832  (row 14)
// Height = 20 rows (rows 14 to 33), Width = 16 * ((14 mod 4) + 1) = 48 pixels = 3 words
// Key pressed -> black box, key released -> box disappears


(MAIN_LOOP)
    @KBD
    D=M
    @PRESSED
    D;JNE

    @color
    M=0
    @DRAW
    0;JMP

(PRESSED)
    @color
    M=-1

(DRAW)
    @16682
    D=A
    @addr
    M=D

    @9
    D=A
    @rows
    M=D

(ROW_LOOP)
    @3
    D=A
    @cols
    M=D

    @addr
    D=M
    @p
    M=D

(COL_LOOP)
    @color
    D=M
    @p
    A=M
    M=D

    @p
    M=M+1

    @cols
    MD=M-1
    @COL_LOOP
    D;JGT

    @addr
    D=M
    @32
    D=D+A
    @addr
    M=D

    @rows
    MD=M-1
    @ROW_LOOP
    D;JGT

    @MAIN_LOOP
    0;JMP
