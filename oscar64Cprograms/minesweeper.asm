; Compiled with 1.32.272
--------------------------------------------------------------------
startup: ; startup
0801 : 0b __ __ INV
0802 : 08 __ __ PHP
0803 : 0a __ __ ASL
0804 : 00 __ __ BRK
0805 : 9e __ __ INV
0806 : 32 __ __ INV
0807 : 30 36 __ BMI $083f ; (startup + 62)
0809 : 31 00 __ AND ($00),y 
080b : 00 __ __ BRK
080c : 00 __ __ BRK
080d : ba __ __ TSX
080e : 8e f5 21 STX $21f5 ; (spentry + 0)
0811 : a2 22 __ LDX #$22
0813 : a0 1e __ LDY #$1e
0815 : a9 00 __ LDA #$00
0817 : 85 19 __ STA IP + 0 
0819 : 86 1a __ STX IP + 1 
081b : e0 22 __ CPX #$22
081d : f0 0b __ BEQ $082a ; (startup + 41)
081f : 91 19 __ STA (IP + 0),y 
0821 : c8 __ __ INY
0822 : d0 fb __ BNE $081f ; (startup + 30)
0824 : e8 __ __ INX
0825 : d0 f2 __ BNE $0819 ; (startup + 24)
0827 : 91 19 __ STA (IP + 0),y 
0829 : c8 __ __ INY
082a : c0 82 __ CPY #$82
082c : d0 f9 __ BNE $0827 ; (startup + 38)
082e : a9 00 __ LDA #$00
0830 : a2 f7 __ LDX #$f7
0832 : d0 03 __ BNE $0837 ; (startup + 54)
0834 : 95 00 __ STA $00,x 
0836 : e8 __ __ INX
0837 : e0 f7 __ CPX #$f7
0839 : d0 f9 __ BNE $0834 ; (startup + 51)
083b : a9 5d __ LDA #$5d
083d : 85 23 __ STA SP + 0 
083f : a9 9e __ LDA #$9e
0841 : 85 24 __ STA SP + 1 
0843 : 20 80 08 JSR $0880 ; (main.s1 + 0)
0846 : a9 4c __ LDA #$4c
0848 : 85 54 __ STA $54 
084a : a9 00 __ LDA #$00
084c : 85 13 __ STA P6 
084e : a9 19 __ LDA #$19
0850 : 85 16 __ STA P9 
0852 : 60 __ __ RTS
--------------------------------------------------------------------
main: ; main()->i16
; 155, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64Cprograms/minesweeper.c"
.s1:
0880 : a2 03 __ LDX #$03
0882 : b5 53 __ LDA T1 + 0,x 
0884 : 9d 5f 9e STA $9e5f,x ; (main@stack + 0)
0887 : ca __ __ DEX
0888 : 10 f8 __ BPL $0882 ; (main.s1 + 2)
.s4:
088a : 20 76 0b JSR $0b76 ; (clrscr.s4 + 0)
088d : a9 3c __ LDA #$3c
088f : 8d fc 9f STA $9ffc ; (sstack + 8)
0892 : a9 18 __ LDA #$18
0894 : 8d fd 9f STA $9ffd ; (sstack + 9)
0897 : 20 80 0b JSR $0b80 ; (printf.s4 + 0)
089a : a9 55 __ LDA #$55
089c : 8d fc 9f STA $9ffc ; (sstack + 8)
089f : a9 18 __ LDA #$18
08a1 : 8d fd 9f STA $9ffd ; (sstack + 9)
08a4 : 20 80 0b JSR $0b80 ; (printf.s4 + 0)
08a7 : a9 75 __ LDA #$75
08a9 : 8d fc 9f STA $9ffc ; (sstack + 8)
08ac : a9 18 __ LDA #$18
08ae : 8d fd 9f STA $9ffd ; (sstack + 9)
08b1 : 20 80 0b JSR $0b80 ; (printf.s4 + 0)
08b4 : a9 99 __ LDA #$99
08b6 : 8d fc 9f STA $9ffc ; (sstack + 8)
08b9 : a9 18 __ LDA #$18
08bb : 8d fd 9f STA $9ffd ; (sstack + 9)
08be : 20 80 0b JSR $0b80 ; (printf.s4 + 0)
08c1 : 20 b5 18 JSR $18b5 ; (init_board.s4 + 0)
08c4 : a9 00 __ LDA #$00
08c6 : 85 56 __ STA T7 + 0 
.l5:
08c8 : 20 d9 18 JSR $18d9 ; (draw_board.s4 + 0)
08cb : ad fb 21 LDA $21fb ; (hit_mine + 0)
08ce : 0d fc 21 ORA $21fc ; (hit_mine + 1)
08d1 : f0 1e __ BEQ $08f1 ; (main.s6 + 0)
.s72:
08d3 : a9 af __ LDA #$af
08d5 : 8d fc 9f STA $9ffc ; (sstack + 8)
08d8 : a9 19 __ LDA #$19
.s3:
08da : 8d fd 9f STA $9ffd ; (sstack + 9)
08dd : 20 80 0b JSR $0b80 ; (printf.s4 + 0)
08e0 : a9 00 __ LDA #$00
08e2 : 85 1b __ STA ACCU + 0 
08e4 : 85 1c __ STA ACCU + 1 
08e6 : a2 03 __ LDX #$03
08e8 : bd 5f 9e LDA $9e5f,x ; (main@stack + 0)
08eb : 95 53 __ STA T1 + 0,x 
08ed : ca __ __ DEX
08ee : 10 f8 __ BPL $08e8 ; (main.s3 + 14)
08f0 : 60 __ __ RTS
.s6:
08f1 : 20 cb 19 JSR $19cb ; (check_win.s4 + 0)
08f4 : a5 1b __ LDA ACCU + 0 
08f6 : 05 1c __ ORA ACCU + 1 
08f8 : f0 0a __ BEQ $0904 ; (main.s7 + 0)
.s71:
08fa : a9 04 __ LDA #$04
08fc : 8d fc 9f STA $9ffc ; (sstack + 8)
08ff : a9 1a __ LDA #$1a
0901 : 4c da 08 JMP $08da ; (main.s3 + 0)
.s7:
0904 : 85 53 __ STA T1 + 0 
0906 : 85 54 __ STA T1 + 1 
.l80:
0908 : 20 17 1a JSR $1a17 ; (kbhit.s4 + 0)
090b : aa __ __ TAX
090c : f0 03 __ BEQ $0911 ; (main.s8 + 0)
090e : 4c 62 0b JMP $0b62 ; (main.s70 + 0)
.s8:
0911 : ad 00 dc LDA $dc00 
0914 : 49 1f __ EOR #$1f
0916 : 29 1f __ AND #$1f
0918 : d0 03 __ BNE $091d ; (main.s11 + 0)
091a : 4c 54 0b JMP $0b54 ; (main.s9 + 0)
.s11:
091d : c5 56 __ CMP T7 + 0 
091f : d0 03 __ BNE $0924 ; (main.s13 + 0)
0921 : 4c 51 0b JMP $0b51 ; (main.s12 + 0)
.s13:
0924 : 85 56 __ STA T7 + 0 
0926 : a8 __ __ TAY
0927 : ad fd 21 LDA $21fd ; (first_turn + 0)
092a : a2 00 __ LDX #$00
092c : 0d fe 21 ORA $21fe ; (first_turn + 1)
092f : d0 0b __ BNE $093c ; (main.s67 + 0)
.s14:
0931 : 85 43 __ STA T0 + 0 
0933 : 85 44 __ STA T0 + 1 
0935 : 85 53 __ STA T1 + 0 
0937 : 85 55 __ STA T6 + 0 
0939 : 4c 69 09 JMP $0969 ; (main.s17 + 0)
.s67:
093c : a5 53 __ LDA T1 + 0 
093e : 05 54 __ ORA T1 + 1 
0940 : f0 0a __ BEQ $094c ; (main.s68 + 0)
.s69:
0942 : a5 53 __ LDA T1 + 0 
0944 : 8d 1c 22 STA $221c ; (seed + 0)
0947 : a5 54 __ LDA T1 + 1 
0949 : 8d 1d 22 STA $221d ; (seed + 1)
.s68:
094c : a9 00 __ LDA #$00
094e : 85 43 __ STA T0 + 0 
0950 : 85 44 __ STA T0 + 1 
0952 : 85 53 __ STA T1 + 0 
0954 : 85 55 __ STA T6 + 0 
0956 : e0 77 __ CPX #$77
0958 : f0 04 __ BEQ $095e ; (main.s66 + 0)
.s15:
095a : e0 57 __ CPX #$57
095c : d0 04 __ BNE $0962 ; (main.s16 + 0)
.s66:
095e : a9 ff __ LDA #$ff
0960 : d0 07 __ BNE $0969 ; (main.s17 + 0)
.s16:
0962 : e0 73 __ CPX #$73
0964 : d0 03 __ BNE $0969 ; (main.s17 + 0)
0966 : 4c 3e 0b JMP $0b3e ; (main.s65 + 0)
.s17:
0969 : 85 45 __ STA T2 + 0 
096b : 85 46 __ STA T2 + 1 
096d : 8a __ __ TXA
096e : e0 53 __ CPX #$53
0970 : f0 f4 __ BEQ $0966 ; (main.s16 + 4)
.s18:
0972 : c9 61 __ CMP #$61
0974 : f0 04 __ BEQ $097a ; (main.s64 + 0)
.s19:
0976 : c9 41 __ CMP #$41
0978 : d0 07 __ BNE $0981 ; (main.s20 + 0)
.s64:
097a : c6 43 __ DEC T0 + 0 
097c : c6 44 __ DEC T0 + 1 
097e : 4c 85 09 JMP $0985 ; (main.s21 + 0)
.s20:
0981 : e0 64 __ CPX #$64
0983 : f0 04 __ BEQ $0989 ; (main.s63 + 0)
.s21:
0985 : e0 44 __ CPX #$44
0987 : d0 0c __ BNE $0995 ; (main.s22 + 0)
.s63:
0989 : a9 01 __ LDA #$01
098b : 85 43 __ STA T0 + 0 
098d : a9 00 __ LDA #$00
098f : 85 44 __ STA T0 + 1 
0991 : 8a __ __ TXA
0992 : 4c 99 09 JMP $0999 ; (main.s23 + 0)
.s22:
0995 : c9 66 __ CMP #$66
0997 : f0 04 __ BEQ $099d ; (main.s62 + 0)
.s23:
0999 : c9 46 __ CMP #$46
099b : d0 05 __ BNE $09a2 ; (main.s24 + 0)
.s62:
099d : e6 55 __ INC T6 + 0 
099f : 4c aa 09 JMP $09aa ; (main.s26 + 0)
.s24:
09a2 : c9 20 __ CMP #$20
09a4 : f0 08 __ BEQ $09ae ; (main.s61 + 0)
.s25:
09a6 : c9 72 __ CMP #$72
09a8 : f0 04 __ BEQ $09ae ; (main.s61 + 0)
.s26:
09aa : c9 52 __ CMP #$52
09ac : d0 05 __ BNE $09b3 ; (main.s27 + 0)
.s61:
09ae : e6 53 __ INC T1 + 0 
09b0 : 4c b7 09 JMP $09b7 ; (main.s28 + 0)
.s27:
09b3 : c9 71 __ CMP #$71
09b5 : f0 04 __ BEQ $09bb ; (main.s60 + 0)
.s28:
09b7 : c9 51 __ CMP #$51
09b9 : d0 0a __ BNE $09c5 ; (main.s29 + 0)
.s60:
09bb : a9 5a __ LDA #$5a
09bd : 8d fc 9f STA $9ffc ; (sstack + 8)
09c0 : a9 1a __ LDA #$1a
09c2 : 4c da 08 JMP $08da ; (main.s3 + 0)
.s29:
09c5 : 98 __ __ TYA
09c6 : 4a __ __ LSR
09c7 : 98 __ __ TYA
09c8 : 29 02 __ AND #$02
09ca : 90 03 __ BCC $09cf ; (main.s30 + 0)
09cc : 4c 32 0b JMP $0b32 ; (main.s58 + 0)
.s30:
09cf : f0 08 __ BEQ $09d9 ; (main.s31 + 0)
.s57:
09d1 : a9 01 __ LDA #$01
09d3 : 85 45 __ STA T2 + 0 
09d5 : a9 00 __ LDA #$00
.s73:
09d7 : 85 46 __ STA T2 + 1 
.s31:
09d9 : 98 __ __ TYA
09da : 29 08 __ AND #$08
09dc : aa __ __ TAX
09dd : 98 __ __ TYA
09de : 29 04 __ AND #$04
09e0 : f0 03 __ BEQ $09e5 ; (main.s32 + 0)
09e2 : 4c 25 0b JMP $0b25 ; (main.s55 + 0)
.s32:
09e5 : 8a __ __ TXA
09e6 : f0 08 __ BEQ $09f0 ; (main.s33 + 0)
.s54:
09e8 : a9 01 __ LDA #$01
09ea : 85 43 __ STA T0 + 0 
09ec : a9 00 __ LDA #$00
.s74:
09ee : 85 44 __ STA T0 + 1 
.s33:
09f0 : 98 __ __ TYA
09f1 : 29 10 __ AND #$10
09f3 : f0 04 __ BEQ $09f9 ; (main.s34 + 0)
.s53:
09f5 : a9 01 __ LDA #$01
09f7 : 85 53 __ STA T1 + 0 
.s34:
09f9 : ad f7 21 LDA $21f7 ; (cursor_x + 0)
09fc : 18 __ __ CLC
09fd : 65 43 __ ADC T0 + 0 
09ff : 8d f7 21 STA $21f7 ; (cursor_x + 0)
0a02 : ad f8 21 LDA $21f8 ; (cursor_x + 1)
0a05 : 65 44 __ ADC T0 + 1 
0a07 : 8d f8 21 STA $21f8 ; (cursor_x + 1)
0a0a : ad f9 21 LDA $21f9 ; (cursor_y + 0)
0a0d : 18 __ __ CLC
0a0e : 65 45 __ ADC T2 + 0 
0a10 : 8d f9 21 STA $21f9 ; (cursor_y + 0)
0a13 : ad fa 21 LDA $21fa ; (cursor_y + 1)
0a16 : 65 46 __ ADC T2 + 1 
0a18 : 8d fa 21 STA $21fa ; (cursor_y + 1)
0a1b : ad f8 21 LDA $21f8 ; (cursor_x + 1)
0a1e : 10 0a __ BPL $0a2a ; (main.s35 + 0)
.s52:
0a20 : a9 00 __ LDA #$00
0a22 : 8d f7 21 STA $21f7 ; (cursor_x + 0)
.s75:
0a25 : 8d f8 21 STA $21f8 ; (cursor_x + 1)
0a28 : f0 13 __ BEQ $0a3d ; (main.s36 + 0)
.s35:
0a2a : d0 07 __ BNE $0a33 ; (main.s50 + 0)
.s51:
0a2c : ad f7 21 LDA $21f7 ; (cursor_x + 0)
0a2f : c9 0a __ CMP #$0a
0a31 : 90 0a __ BCC $0a3d ; (main.s36 + 0)
.s50:
0a33 : a9 09 __ LDA #$09
0a35 : 8d f7 21 STA $21f7 ; (cursor_x + 0)
0a38 : a9 00 __ LDA #$00
0a3a : 8d f8 21 STA $21f8 ; (cursor_x + 1)
.s36:
0a3d : ad fa 21 LDA $21fa ; (cursor_y + 1)
0a40 : 10 0a __ BPL $0a4c ; (main.s37 + 0)
.s49:
0a42 : a9 00 __ LDA #$00
0a44 : 8d f9 21 STA $21f9 ; (cursor_y + 0)
.s76:
0a47 : 8d fa 21 STA $21fa ; (cursor_y + 1)
0a4a : f0 13 __ BEQ $0a5f ; (main.s38 + 0)
.s37:
0a4c : d0 07 __ BNE $0a55 ; (main.s47 + 0)
.s48:
0a4e : ad f9 21 LDA $21f9 ; (cursor_y + 0)
0a51 : c9 0a __ CMP #$0a
0a53 : 90 0a __ BCC $0a5f ; (main.s38 + 0)
.s47:
0a55 : a9 09 __ LDA #$09
0a57 : 8d f9 21 STA $21f9 ; (cursor_y + 0)
0a5a : a9 00 __ LDA #$00
0a5c : 8d fa 21 STA $21fa ; (cursor_y + 1)
.s38:
0a5f : a5 53 __ LDA T1 + 0 
0a61 : f0 78 __ BEQ $0adb ; (main.s39 + 0)
.s42:
0a63 : ad fd 21 LDA $21fd ; (first_turn + 0)
0a66 : 0d fe 21 ORA $21fe ; (first_turn + 1)
0a69 : f0 1f __ BEQ $0a8a ; (main.s43 + 0)
.s46:
0a6b : ad f7 21 LDA $21f7 ; (cursor_x + 0)
0a6e : 85 0f __ STA P2 
0a70 : ad f8 21 LDA $21f8 ; (cursor_x + 1)
0a73 : 85 10 __ STA P3 
0a75 : ad f9 21 LDA $21f9 ; (cursor_y + 0)
0a78 : 85 11 __ STA P4 
0a7a : ad fa 21 LDA $21fa ; (cursor_y + 1)
0a7d : 85 12 __ STA P5 
0a7f : 20 62 1a JSR $1a62 ; (generate_mines.s4 + 0)
0a82 : a9 00 __ LDA #$00
0a84 : 8d fd 21 STA $21fd ; (first_turn + 0)
0a87 : 8d fe 21 STA $21fe ; (first_turn + 1)
.s43:
0a8a : ad f9 21 LDA $21f9 ; (cursor_y + 0)
0a8d : 0a __ __ ASL
0a8e : 0a __ __ ASL
0a8f : 18 __ __ CLC
0a90 : 6d f9 21 ADC $21f9 ; (cursor_y + 0)
0a93 : 0a __ __ ASL
0a94 : 18 __ __ CLC
0a95 : 69 1e __ ADC #$1e
0a97 : a8 __ __ TAY
0a98 : a9 22 __ LDA #$22
0a9a : 69 00 __ ADC #$00
0a9c : aa __ __ TAX
0a9d : 98 __ __ TYA
0a9e : 18 __ __ CLC
0a9f : 6d f7 21 ADC $21f7 ; (cursor_x + 0)
0aa2 : 85 53 __ STA T1 + 0 
0aa4 : 8a __ __ TXA
0aa5 : 6d f8 21 ADC $21f8 ; (cursor_x + 1)
0aa8 : 85 54 __ STA T1 + 1 
0aaa : a0 00 __ LDY #$00
0aac : b1 53 __ LDA (T1 + 0),y 
0aae : 29 04 __ AND #$04
0ab0 : 4a __ __ LSR
0ab1 : 4a __ __ LSR
0ab2 : d0 27 __ BNE $0adb ; (main.s39 + 0)
.s44:
0ab4 : ad f7 21 LDA $21f7 ; (cursor_x + 0)
0ab7 : 85 0d __ STA P0 
0ab9 : ad f8 21 LDA $21f8 ; (cursor_x + 1)
0abc : 85 0e __ STA P1 
0abe : ad f9 21 LDA $21f9 ; (cursor_y + 0)
0ac1 : 85 0f __ STA P2 
0ac3 : ad fa 21 LDA $21fa ; (cursor_y + 1)
0ac6 : 85 10 __ STA P3 
0ac8 : 20 db 1b JSR $1bdb ; (reveal_cell.s4 + 0)
0acb : a5 1b __ LDA ACCU + 0 
0acd : 05 1c __ ORA ACCU + 1 
0acf : d0 0a __ BNE $0adb ; (main.s39 + 0)
.s45:
0ad1 : a9 01 __ LDA #$01
0ad3 : 8d fb 21 STA $21fb ; (hit_mine + 0)
0ad6 : a9 00 __ LDA #$00
0ad8 : 8d fc 21 STA $21fc ; (hit_mine + 1)
.s39:
0adb : a5 55 __ LDA T6 + 0 
0add : d0 03 __ BNE $0ae2 ; (main.s40 + 0)
0adf : 4c c8 08 JMP $08c8 ; (main.l5 + 0)
.s40:
0ae2 : ad f9 21 LDA $21f9 ; (cursor_y + 0)
0ae5 : 0a __ __ ASL
0ae6 : 0a __ __ ASL
0ae7 : 18 __ __ CLC
0ae8 : 6d f9 21 ADC $21f9 ; (cursor_y + 0)
0aeb : 0a __ __ ASL
0aec : 18 __ __ CLC
0aed : 69 1e __ ADC #$1e
0aef : a8 __ __ TAY
0af0 : a9 22 __ LDA #$22
0af2 : 69 00 __ ADC #$00
0af4 : aa __ __ TAX
0af5 : 98 __ __ TYA
0af6 : 18 __ __ CLC
0af7 : 6d f7 21 ADC $21f7 ; (cursor_x + 0)
0afa : 85 43 __ STA T0 + 0 
0afc : 8a __ __ TXA
0afd : 6d f8 21 ADC $21f8 ; (cursor_x + 1)
0b00 : 85 44 __ STA T0 + 1 
0b02 : a0 00 __ LDY #$00
0b04 : b1 43 __ LDA (T0 + 0),y 
0b06 : 29 02 __ AND #$02
0b08 : 4a __ __ LSR
0b09 : d0 d4 __ BNE $0adf ; (main.s39 + 4)
.s41:
0b0b : b1 43 __ LDA (T0 + 0),y 
0b0d : 29 04 __ AND #$04
0b0f : f0 03 __ BEQ $0b14 ; (main.s77 + 0)
.s78:
0b11 : 98 __ __ TYA
0b12 : f0 02 __ BEQ $0b16 ; (main.s79 + 0)
.s77:
0b14 : a9 01 __ LDA #$01
.s79:
0b16 : 0a __ __ ASL
0b17 : 0a __ __ ASL
0b18 : 85 45 __ STA T2 + 0 
0b1a : b1 43 __ LDA (T0 + 0),y 
0b1c : 29 fb __ AND #$fb
0b1e : 05 45 __ ORA T2 + 0 
0b20 : 91 43 __ STA (T0 + 0),y 
0b22 : 4c c8 08 JMP $08c8 ; (main.l5 + 0)
.s55:
0b25 : 8a __ __ TXA
0b26 : f0 03 __ BEQ $0b2b ; (main.s56 + 0)
0b28 : 4c e8 09 JMP $09e8 ; (main.s54 + 0)
.s56:
0b2b : a9 ff __ LDA #$ff
0b2d : 85 43 __ STA T0 + 0 
0b2f : 4c ee 09 JMP $09ee ; (main.s74 + 0)
.s58:
0b32 : f0 03 __ BEQ $0b37 ; (main.s59 + 0)
0b34 : 4c d1 09 JMP $09d1 ; (main.s57 + 0)
.s59:
0b37 : a9 ff __ LDA #$ff
0b39 : 85 45 __ STA T2 + 0 
0b3b : 4c d7 09 JMP $09d7 ; (main.s73 + 0)
.s65:
0b3e : a9 01 __ LDA #$01
0b40 : 85 45 __ STA T2 + 0 
0b42 : a9 00 __ LDA #$00
0b44 : 85 46 __ STA T2 + 1 
0b46 : 8a __ __ TXA
0b47 : e0 61 __ CPX #$61
0b49 : f0 03 __ BEQ $0b4e ; (main.s65 + 16)
0b4b : 4c 81 09 JMP $0981 ; (main.s20 + 0)
0b4e : 4c 7a 09 JMP $097a ; (main.s64 + 0)
.s12:
0b51 : aa __ __ TAX
0b52 : d0 02 __ BNE $0b56 ; (main.s10 + 0)
.s9:
0b54 : 85 56 __ STA T7 + 0 
.s10:
0b56 : e6 53 __ INC T1 + 0 
0b58 : f0 03 __ BEQ $0b5d ; (main.s81 + 0)
0b5a : 4c 08 09 JMP $0908 ; (main.l80 + 0)
.s81:
0b5d : e6 54 __ INC T1 + 1 
0b5f : 4c 08 09 JMP $0908 ; (main.l80 + 0)
.s70:
0b62 : 20 1e 1a JSR $1a1e ; (getpch.s4 + 0)
0b65 : aa __ __ TAX
0b66 : ad fd 21 LDA $21fd ; (first_turn + 0)
0b69 : a0 00 __ LDY #$00
0b6b : 0d fe 21 ORA $21fe ; (first_turn + 1)
0b6e : d0 03 __ BNE $0b73 ; (main.s70 + 17)
0b70 : 4c 4c 09 JMP $094c ; (main.s68 + 0)
0b73 : 4c 3c 09 JMP $093c ; (main.s67 + 0)
--------------------------------------------------------------------
clrscr: ; clrscr()->void
;  91, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64/oscar64/include/conio.h"
.s4:
0b76 : a9 93 __ LDA #$93
0b78 : 85 43 __ STA T0 + 0 
0b7a : a5 43 __ LDA T0 + 0 
0b7c : 20 d2 ff JSR $ffd2 
.s3:
0b7f : 60 __ __ RTS
--------------------------------------------------------------------
printf: ; printf(const u8*)->void
;  18, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64/oscar64/include/stdio.h"
.s4:
0b80 : a9 01 __ LDA #$01
0b82 : 8d fb 9f STA $9ffb ; (sstack + 7)
0b85 : a9 a0 __ LDA #$a0
0b87 : 8d f5 9f STA $9ff5 ; (sstack + 1)
0b8a : a9 9f __ LDA #$9f
0b8c : 8d f6 9f STA $9ff6 ; (sstack + 2)
0b8f : ad fc 9f LDA $9ffc ; (sstack + 8)
0b92 : 8d f7 9f STA $9ff7 ; (sstack + 3)
0b95 : ad fd 9f LDA $9ffd ; (sstack + 9)
0b98 : 8d f8 9f STA $9ff8 ; (sstack + 4)
0b9b : a9 fe __ LDA #$fe
0b9d : 8d f9 9f STA $9ff9 ; (sstack + 5)
0ba0 : a9 9f __ LDA #$9f
0ba2 : 8d fa 9f STA $9ffa ; (sstack + 6)
0ba5 : 4c a8 0b JMP $0ba8 ; (sformat.s1 + 0)
--------------------------------------------------------------------
sformat: ; sformat(u8*,const u8*,i16*,bool)->u8*
; 351, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64/oscar64/include/stdio.c"
.s1:
0ba8 : a2 09 __ LDX #$09
0baa : b5 53 __ LDA T1 + 0,x 
0bac : 9d d2 9f STA $9fd2,x ; (sformat@stack + 0)
0baf : ca __ __ DEX
0bb0 : 10 f8 __ BPL $0baa ; (sformat.s1 + 2)
.s4:
0bb2 : ad f7 9f LDA $9ff7 ; (sstack + 3)
0bb5 : 85 55 __ STA T3 + 0 
0bb7 : a9 00 __ LDA #$00
0bb9 : 85 5b __ STA T6 + 0 
0bbb : ad f8 9f LDA $9ff8 ; (sstack + 4)
0bbe : 85 56 __ STA T3 + 1 
0bc0 : ad f5 9f LDA $9ff5 ; (sstack + 1)
0bc3 : 85 57 __ STA T4 + 0 
0bc5 : ad f6 9f LDA $9ff6 ; (sstack + 2)
0bc8 : 85 58 __ STA T4 + 1 
.l5:
0bca : a0 00 __ LDY #$00
0bcc : b1 55 __ LDA (T3 + 0),y 
0bce : d0 36 __ BNE $0c06 ; (sformat.s10 + 0)
.s6:
0bd0 : a4 5b __ LDY T6 + 0 
0bd2 : 91 57 __ STA (T4 + 0),y 
0bd4 : 98 __ __ TYA
0bd5 : f0 28 __ BEQ $0bff ; (sformat.s95 + 0)
.s7:
0bd7 : ad fb 9f LDA $9ffb ; (sstack + 7)
0bda : d0 18 __ BNE $0bf4 ; (sformat.s9 + 0)
.s8:
0bdc : 98 __ __ TYA
0bdd : 18 __ __ CLC
0bde : 65 57 __ ADC T4 + 0 
0be0 : aa __ __ TAX
0be1 : a5 58 __ LDA T4 + 1 
0be3 : 69 00 __ ADC #$00
.s3:
0be5 : 86 1b __ STX ACCU + 0 ; (buff + 1)
0be7 : 85 1c __ STA ACCU + 1 ; (fmt + 0)
0be9 : a2 09 __ LDX #$09
0beb : bd d2 9f LDA $9fd2,x ; (sformat@stack + 0)
0bee : 95 53 __ STA T1 + 0,x 
0bf0 : ca __ __ DEX
0bf1 : 10 f8 __ BPL $0beb ; (sformat.s3 + 6)
0bf3 : 60 __ __ RTS
.s9:
0bf4 : a5 57 __ LDA T4 + 0 
0bf6 : 85 0e __ STA P1 
0bf8 : a5 58 __ LDA T4 + 1 
0bfa : 85 0f __ STA P2 
0bfc : 20 eb 0f JSR $0feb ; (puts.l4 + 0)
.s95:
0bff : a5 58 __ LDA T4 + 1 
0c01 : a6 57 __ LDX T4 + 0 
0c03 : 4c e5 0b JMP $0be5 ; (sformat.s3 + 0)
.s10:
0c06 : c9 25 __ CMP #$25
0c08 : f0 3e __ BEQ $0c48 ; (sformat.s15 + 0)
.s11:
0c0a : a4 5b __ LDY T6 + 0 
0c0c : 91 57 __ STA (T4 + 0),y 
0c0e : e6 55 __ INC T3 + 0 
0c10 : d0 02 __ BNE $0c14 ; (sformat.s117 + 0)
.s116:
0c12 : e6 56 __ INC T3 + 1 
.s117:
0c14 : c8 __ __ INY
0c15 : 84 5b __ STY T6 + 0 
0c17 : 98 __ __ TYA
0c18 : c0 28 __ CPY #$28
0c1a : 90 ae __ BCC $0bca ; (sformat.l5 + 0)
.s12:
0c1c : 85 43 __ STA T0 + 0 
0c1e : a9 00 __ LDA #$00
0c20 : 85 5b __ STA T6 + 0 
0c22 : ad fb 9f LDA $9ffb ; (sstack + 7)
0c25 : f0 14 __ BEQ $0c3b ; (sformat.s13 + 0)
.s14:
0c27 : a5 57 __ LDA T4 + 0 
0c29 : 85 0e __ STA P1 
0c2b : a5 58 __ LDA T4 + 1 
0c2d : 85 0f __ STA P2 
0c2f : a9 00 __ LDA #$00
0c31 : a4 43 __ LDY T0 + 0 
0c33 : 91 0e __ STA (P1),y 
0c35 : 20 eb 0f JSR $0feb ; (puts.l4 + 0)
0c38 : 4c ca 0b JMP $0bca ; (sformat.l5 + 0)
.s13:
0c3b : 18 __ __ CLC
0c3c : a5 57 __ LDA T4 + 0 
0c3e : 65 43 __ ADC T0 + 0 
0c40 : 85 57 __ STA T4 + 0 
0c42 : 90 86 __ BCC $0bca ; (sformat.l5 + 0)
.s118:
0c44 : e6 58 __ INC T4 + 1 
0c46 : b0 82 __ BCS $0bca ; (sformat.l5 + 0)
.s15:
0c48 : a5 5b __ LDA T6 + 0 
0c4a : f0 27 __ BEQ $0c73 ; (sformat.s16 + 0)
.s89:
0c4c : 84 5b __ STY T6 + 0 
0c4e : 85 43 __ STA T0 + 0 
0c50 : ad fb 9f LDA $9ffb ; (sstack + 7)
0c53 : f0 13 __ BEQ $0c68 ; (sformat.s90 + 0)
.s91:
0c55 : a5 57 __ LDA T4 + 0 
0c57 : 85 0e __ STA P1 
0c59 : a5 58 __ LDA T4 + 1 
0c5b : 85 0f __ STA P2 
0c5d : 98 __ __ TYA
0c5e : a4 43 __ LDY T0 + 0 
0c60 : 91 0e __ STA (P1),y 
0c62 : 20 eb 0f JSR $0feb ; (puts.l4 + 0)
0c65 : 4c 73 0c JMP $0c73 ; (sformat.s16 + 0)
.s90:
0c68 : 18 __ __ CLC
0c69 : a5 57 __ LDA T4 + 0 
0c6b : 65 43 __ ADC T0 + 0 
0c6d : 85 57 __ STA T4 + 0 
0c6f : 90 02 __ BCC $0c73 ; (sformat.s16 + 0)
.s115:
0c71 : e6 58 __ INC T4 + 1 
.s16:
0c73 : a9 00 __ LDA #$00
0c75 : 8d e1 9f STA $9fe1 ; (si.sign + 0)
0c78 : 8d e2 9f STA $9fe2 ; (si.left + 0)
0c7b : 8d e3 9f STA $9fe3 ; (si.prefix + 0)
0c7e : a0 01 __ LDY #$01
0c80 : b1 55 __ LDA (T3 + 0),y 
0c82 : a2 20 __ LDX #$20
0c84 : 8e dc 9f STX $9fdc ; (si.fill + 0)
0c87 : a2 00 __ LDX #$00
0c89 : 8e dd 9f STX $9fdd ; (si.width + 0)
0c8c : ca __ __ DEX
0c8d : 8e de 9f STX $9fde ; (si.precision + 0)
0c90 : a2 0a __ LDX #$0a
0c92 : 8e e0 9f STX $9fe0 ; (si.base + 0)
0c95 : aa __ __ TAX
0c96 : a9 02 __ LDA #$02
0c98 : d0 07 __ BNE $0ca1 ; (sformat.l17 + 0)
.s85:
0c9a : a0 00 __ LDY #$00
0c9c : b1 55 __ LDA (T3 + 0),y 
0c9e : aa __ __ TAX
0c9f : a9 01 __ LDA #$01
.l17:
0ca1 : 18 __ __ CLC
0ca2 : 65 55 __ ADC T3 + 0 
0ca4 : 85 55 __ STA T3 + 0 
0ca6 : 90 02 __ BCC $0caa ; (sformat.s106 + 0)
.s105:
0ca8 : e6 56 __ INC T3 + 1 
.s106:
0caa : 8a __ __ TXA
0cab : e0 2b __ CPX #$2b
0cad : d0 07 __ BNE $0cb6 ; (sformat.s18 + 0)
.s88:
0caf : a9 01 __ LDA #$01
0cb1 : 8d e1 9f STA $9fe1 ; (si.sign + 0)
0cb4 : d0 e4 __ BNE $0c9a ; (sformat.s85 + 0)
.s18:
0cb6 : c9 30 __ CMP #$30
0cb8 : d0 06 __ BNE $0cc0 ; (sformat.s19 + 0)
.s87:
0cba : 8d dc 9f STA $9fdc ; (si.fill + 0)
0cbd : 4c 9a 0c JMP $0c9a ; (sformat.s85 + 0)
.s19:
0cc0 : c9 23 __ CMP #$23
0cc2 : d0 07 __ BNE $0ccb ; (sformat.s20 + 0)
.s86:
0cc4 : a9 01 __ LDA #$01
0cc6 : 8d e3 9f STA $9fe3 ; (si.prefix + 0)
0cc9 : d0 cf __ BNE $0c9a ; (sformat.s85 + 0)
.s20:
0ccb : c9 2d __ CMP #$2d
0ccd : d0 07 __ BNE $0cd6 ; (sformat.s21 + 0)
.s84:
0ccf : a9 01 __ LDA #$01
0cd1 : 8d e2 9f STA $9fe2 ; (si.left + 0)
0cd4 : d0 c4 __ BNE $0c9a ; (sformat.s85 + 0)
.s21:
0cd6 : 85 47 __ STA T2 + 0 
0cd8 : c9 30 __ CMP #$30
0cda : 90 40 __ BCC $0d1c ; (sformat.s22 + 0)
.s80:
0cdc : c9 3a __ CMP #$3a
0cde : b0 7b __ BCS $0d5b ; (sformat.s23 + 0)
.s81:
0ce0 : a0 00 __ LDY #$00
0ce2 : 84 43 __ STY T0 + 0 
0ce4 : c9 3a __ CMP #$3a
0ce6 : a6 1c __ LDX ACCU + 1 ; (fmt + 0)
0ce8 : b0 2b __ BCS $0d15 ; (sformat.s104 + 0)
.l83:
0cea : a5 43 __ LDA T0 + 0 
0cec : 0a __ __ ASL
0ced : 85 1b __ STA ACCU + 0 ; (buff + 1)
0cef : 98 __ __ TYA
0cf0 : 2a __ __ ROL
0cf1 : 06 1b __ ASL ACCU + 0 ; (buff + 1)
0cf3 : 2a __ __ ROL
0cf4 : aa __ __ TAX
0cf5 : 18 __ __ CLC
0cf6 : a5 1b __ LDA ACCU + 0 ; (buff + 1)
0cf8 : 65 43 __ ADC T0 + 0 
0cfa : 0a __ __ ASL
0cfb : 18 __ __ CLC
0cfc : 65 47 __ ADC T2 + 0 
0cfe : 38 __ __ SEC
0cff : e9 30 __ SBC #$30
0d01 : 85 43 __ STA T0 + 0 
0d03 : b1 55 __ LDA (T3 + 0),y 
0d05 : 85 47 __ STA T2 + 0 
0d07 : e6 55 __ INC T3 + 0 
0d09 : d0 02 __ BNE $0d0d ; (sformat.s114 + 0)
.s113:
0d0b : e6 56 __ INC T3 + 1 
.s114:
0d0d : c9 30 __ CMP #$30
0d0f : 90 04 __ BCC $0d15 ; (sformat.s104 + 0)
.s82:
0d11 : c9 3a __ CMP #$3a
0d13 : 90 d5 __ BCC $0cea ; (sformat.l83 + 0)
.s104:
0d15 : 86 1c __ STX ACCU + 1 ; (fmt + 0)
0d17 : a6 43 __ LDX T0 + 0 
0d19 : 8e dd 9f STX $9fdd ; (si.width + 0)
.s22:
0d1c : c9 2e __ CMP #$2e
0d1e : d0 3b __ BNE $0d5b ; (sformat.s23 + 0)
.s76:
0d20 : a9 00 __ LDA #$00
0d22 : a6 1c __ LDX ACCU + 1 ; (fmt + 0)
0d24 : 4c 3e 0d JMP $0d3e ; (sformat.l77 + 0)
.s79:
0d27 : a5 43 __ LDA T0 + 0 
0d29 : 0a __ __ ASL
0d2a : 85 1b __ STA ACCU + 0 ; (buff + 1)
0d2c : 98 __ __ TYA
0d2d : 2a __ __ ROL
0d2e : 06 1b __ ASL ACCU + 0 ; (buff + 1)
0d30 : 2a __ __ ROL
0d31 : aa __ __ TAX
0d32 : 18 __ __ CLC
0d33 : a5 1b __ LDA ACCU + 0 ; (buff + 1)
0d35 : 65 43 __ ADC T0 + 0 
0d37 : 0a __ __ ASL
0d38 : 18 __ __ CLC
0d39 : 65 47 __ ADC T2 + 0 
0d3b : 38 __ __ SEC
0d3c : e9 30 __ SBC #$30
.l77:
0d3e : 85 43 __ STA T0 + 0 
0d40 : a0 00 __ LDY #$00
0d42 : b1 55 __ LDA (T3 + 0),y 
0d44 : 85 47 __ STA T2 + 0 
0d46 : e6 55 __ INC T3 + 0 
0d48 : d0 02 __ BNE $0d4c ; (sformat.s108 + 0)
.s107:
0d4a : e6 56 __ INC T3 + 1 
.s108:
0d4c : c9 30 __ CMP #$30
0d4e : 90 04 __ BCC $0d54 ; (sformat.s103 + 0)
.s78:
0d50 : c9 3a __ CMP #$3a
0d52 : 90 d3 __ BCC $0d27 ; (sformat.s79 + 0)
.s103:
0d54 : 86 1c __ STX ACCU + 1 ; (fmt + 0)
0d56 : a6 43 __ LDX T0 + 0 
0d58 : 8e de 9f STX $9fde ; (si.precision + 0)
.s23:
0d5b : c9 64 __ CMP #$64
0d5d : f0 0c __ BEQ $0d6b ; (sformat.s75 + 0)
.s24:
0d5f : c9 44 __ CMP #$44
0d61 : f0 08 __ BEQ $0d6b ; (sformat.s75 + 0)
.s25:
0d63 : c9 69 __ CMP #$69
0d65 : f0 04 __ BEQ $0d6b ; (sformat.s75 + 0)
.s26:
0d67 : c9 49 __ CMP #$49
0d69 : d0 07 __ BNE $0d72 ; (sformat.s27 + 0)
.s75:
0d6b : a9 01 __ LDA #$01
.s93:
0d6d : 85 13 __ STA P6 
0d6f : 4c b1 0f JMP $0fb1 ; (sformat.s73 + 0)
.s27:
0d72 : c9 75 __ CMP #$75
0d74 : f0 04 __ BEQ $0d7a ; (sformat.s74 + 0)
.s28:
0d76 : c9 55 __ CMP #$55
0d78 : d0 04 __ BNE $0d7e ; (sformat.s29 + 0)
.s74:
0d7a : a9 00 __ LDA #$00
0d7c : f0 ef __ BEQ $0d6d ; (sformat.s93 + 0)
.s29:
0d7e : c9 78 __ CMP #$78
0d80 : f0 04 __ BEQ $0d86 ; (sformat.s72 + 0)
.s30:
0d82 : c9 58 __ CMP #$58
0d84 : d0 13 __ BNE $0d99 ; (sformat.s31 + 0)
.s72:
0d86 : 29 e0 __ AND #$e0
0d88 : 09 01 __ ORA #$01
0d8a : 8d df 9f STA $9fdf ; (si.cha + 0)
0d8d : a9 00 __ LDA #$00
0d8f : 85 13 __ STA P6 
0d91 : a9 10 __ LDA #$10
0d93 : 8d e0 9f STA $9fe0 ; (si.base + 0)
0d96 : 4c b1 0f JMP $0fb1 ; (sformat.s73 + 0)
.s31:
0d99 : c9 6c __ CMP #$6c
0d9b : d0 03 __ BNE $0da0 ; (sformat.s32 + 0)
0d9d : 4c 22 0f JMP $0f22 ; (sformat.s60 + 0)
.s32:
0da0 : c9 4c __ CMP #$4c
0da2 : f0 f9 __ BEQ $0d9d ; (sformat.s31 + 4)
.s33:
0da4 : c9 66 __ CMP #$66
0da6 : f0 14 __ BEQ $0dbc ; (sformat.s59 + 0)
.s34:
0da8 : c9 67 __ CMP #$67
0daa : f0 10 __ BEQ $0dbc ; (sformat.s59 + 0)
.s35:
0dac : c9 65 __ CMP #$65
0dae : f0 0c __ BEQ $0dbc ; (sformat.s59 + 0)
.s36:
0db0 : c9 46 __ CMP #$46
0db2 : f0 08 __ BEQ $0dbc ; (sformat.s59 + 0)
.s37:
0db4 : c9 47 __ CMP #$47
0db6 : f0 04 __ BEQ $0dbc ; (sformat.s59 + 0)
.s38:
0db8 : c9 45 __ CMP #$45
0dba : d0 5c __ BNE $0e18 ; (sformat.s39 + 0)
.s59:
0dbc : a5 57 __ LDA T4 + 0 
0dbe : 85 13 __ STA P6 
0dc0 : a5 58 __ LDA T4 + 1 
0dc2 : 85 14 __ STA P7 
0dc4 : a5 47 __ LDA T2 + 0 
0dc6 : 29 e0 __ AND #$e0
0dc8 : 09 01 __ ORA #$01
0dca : 8d df 9f STA $9fdf ; (si.cha + 0)
0dcd : ad f9 9f LDA $9ff9 ; (sstack + 5)
0dd0 : 85 59 __ STA T5 + 0 
0dd2 : a9 dc __ LDA #$dc
0dd4 : 85 11 __ STA P4 
0dd6 : a9 9f __ LDA #$9f
0dd8 : 85 12 __ STA P5 
0dda : ad fa 9f LDA $9ffa ; (sstack + 6)
0ddd : 85 5a __ STA T5 + 1 
0ddf : a0 00 __ LDY #$00
0de1 : b1 59 __ LDA (T5 + 0),y 
0de3 : 85 15 __ STA P8 
0de5 : c8 __ __ INY
0de6 : b1 59 __ LDA (T5 + 0),y 
0de8 : 85 16 __ STA P9 
0dea : c8 __ __ INY
0deb : b1 59 __ LDA (T5 + 0),y 
0ded : 85 17 __ STA P10 
0def : c8 __ __ INY
0df0 : b1 59 __ LDA (T5 + 0),y 
0df2 : 85 18 __ STA P11 
0df4 : a5 47 __ LDA T2 + 0 
0df6 : ed df 9f SBC $9fdf ; (si.cha + 0)
0df9 : 18 __ __ CLC
0dfa : 69 61 __ ADC #$61
0dfc : 8d f4 9f STA $9ff4 ; (sstack + 0)
0dff : 20 c6 12 JSR $12c6 ; (nformf.s1 + 0)
0e02 : a5 1b __ LDA ACCU + 0 ; (buff + 1)
0e04 : 85 5b __ STA T6 + 0 
0e06 : 18 __ __ CLC
0e07 : a5 59 __ LDA T5 + 0 
0e09 : 69 04 __ ADC #$04
0e0b : 8d f9 9f STA $9ff9 ; (sstack + 5)
0e0e : a5 5a __ LDA T5 + 1 
0e10 : 69 00 __ ADC #$00
0e12 : 8d fa 9f STA $9ffa ; (sstack + 6)
0e15 : 4c ca 0b JMP $0bca ; (sformat.l5 + 0)
.s39:
0e18 : c9 73 __ CMP #$73
0e1a : f0 3b __ BEQ $0e57 ; (sformat.s47 + 0)
.s40:
0e1c : c9 53 __ CMP #$53
0e1e : f0 37 __ BEQ $0e57 ; (sformat.s47 + 0)
.s41:
0e20 : c9 63 __ CMP #$63
0e22 : f0 12 __ BEQ $0e36 ; (sformat.s46 + 0)
.s42:
0e24 : c9 43 __ CMP #$43
0e26 : f0 0e __ BEQ $0e36 ; (sformat.s46 + 0)
.s43:
0e28 : aa __ __ TAX
0e29 : f0 ea __ BEQ $0e15 ; (sformat.s59 + 89)
.s44:
0e2b : a0 00 __ LDY #$00
0e2d : 91 57 __ STA (T4 + 0),y 
.s45:
0e2f : a9 01 __ LDA #$01
.s96:
0e31 : 85 5b __ STA T6 + 0 
0e33 : 4c ca 0b JMP $0bca ; (sformat.l5 + 0)
.s46:
0e36 : ad f9 9f LDA $9ff9 ; (sstack + 5)
0e39 : 85 43 __ STA T0 + 0 
0e3b : ad fa 9f LDA $9ffa ; (sstack + 6)
0e3e : 85 44 __ STA T0 + 1 
0e40 : a0 00 __ LDY #$00
0e42 : b1 43 __ LDA (T0 + 0),y 
0e44 : 91 57 __ STA (T4 + 0),y 
0e46 : a5 43 __ LDA T0 + 0 
0e48 : 69 01 __ ADC #$01
0e4a : 8d f9 9f STA $9ff9 ; (sstack + 5)
0e4d : a5 44 __ LDA T0 + 1 
0e4f : 69 00 __ ADC #$00
0e51 : 8d fa 9f STA $9ffa ; (sstack + 6)
0e54 : 4c 2f 0e JMP $0e2f ; (sformat.s45 + 0)
.s47:
0e57 : ad f9 9f LDA $9ff9 ; (sstack + 5)
0e5a : 85 43 __ STA T0 + 0 
0e5c : 69 01 __ ADC #$01
0e5e : 8d f9 9f STA $9ff9 ; (sstack + 5)
0e61 : ad fa 9f LDA $9ffa ; (sstack + 6)
0e64 : 85 44 __ STA T0 + 1 
0e66 : 69 00 __ ADC #$00
0e68 : 8d fa 9f STA $9ffa ; (sstack + 6)
0e6b : a0 00 __ LDY #$00
0e6d : 84 5c __ STY T7 + 0 
0e6f : b1 43 __ LDA (T0 + 0),y 
0e71 : 85 1b __ STA ACCU + 0 ; (buff + 1)
0e73 : 85 53 __ STA T1 + 0 
0e75 : c8 __ __ INY
0e76 : b1 43 __ LDA (T0 + 0),y 
0e78 : 85 1c __ STA ACCU + 1 ; (fmt + 0)
0e7a : 85 54 __ STA T1 + 1 
0e7c : ad dd 9f LDA $9fdd ; (si.width + 0)
0e7f : f0 0c __ BEQ $0e8d ; (sformat.s48 + 0)
.s100:
0e81 : 88 __ __ DEY
0e82 : b1 1b __ LDA (ACCU + 0),y ; (buff + 1)
0e84 : f0 05 __ BEQ $0e8b ; (sformat.s101 + 0)
.l58:
0e86 : c8 __ __ INY
0e87 : b1 1b __ LDA (ACCU + 0),y ; (buff + 1)
0e89 : d0 fb __ BNE $0e86 ; (sformat.l58 + 0)
.s101:
0e8b : 84 5c __ STY T7 + 0 
.s48:
0e8d : ad e2 9f LDA $9fe2 ; (si.left + 0)
0e90 : 85 59 __ STA T5 + 0 
0e92 : d0 19 __ BNE $0ead ; (sformat.s49 + 0)
.s98:
0e94 : a6 5c __ LDX T7 + 0 
0e96 : ec dd 9f CPX $9fdd ; (si.width + 0)
0e99 : a0 00 __ LDY #$00
0e9b : b0 0c __ BCS $0ea9 ; (sformat.s99 + 0)
.l57:
0e9d : ad dc 9f LDA $9fdc ; (si.fill + 0)
0ea0 : 91 57 __ STA (T4 + 0),y 
0ea2 : c8 __ __ INY
0ea3 : e8 __ __ INX
0ea4 : ec dd 9f CPX $9fdd ; (si.width + 0)
0ea7 : 90 f4 __ BCC $0e9d ; (sformat.l57 + 0)
.s99:
0ea9 : 86 5c __ STX T7 + 0 
0eab : 84 5b __ STY T6 + 0 
.s49:
0ead : ac fb 9f LDY $9ffb ; (sstack + 7)
0eb0 : d0 48 __ BNE $0efa ; (sformat.s54 + 0)
.s50:
0eb2 : b1 1b __ LDA (ACCU + 0),y ; (buff + 1)
0eb4 : f0 23 __ BEQ $0ed9 ; (sformat.s51 + 0)
.s53:
0eb6 : 18 __ __ CLC
0eb7 : a5 1b __ LDA ACCU + 0 ; (buff + 1)
0eb9 : 69 01 __ ADC #$01
0ebb : 85 43 __ STA T0 + 0 
0ebd : a5 1c __ LDA ACCU + 1 ; (fmt + 0)
0ebf : 69 00 __ ADC #$00
0ec1 : 85 44 __ STA T0 + 1 
0ec3 : b1 1b __ LDA (ACCU + 0),y ; (buff + 1)
.l92:
0ec5 : a4 5b __ LDY T6 + 0 
0ec7 : 91 57 __ STA (T4 + 0),y 
0ec9 : e6 5b __ INC T6 + 0 
0ecb : a0 00 __ LDY #$00
0ecd : b1 43 __ LDA (T0 + 0),y 
0ecf : a8 __ __ TAY
0ed0 : e6 43 __ INC T0 + 0 
0ed2 : d0 02 __ BNE $0ed6 ; (sformat.s112 + 0)
.s111:
0ed4 : e6 44 __ INC T0 + 1 
.s112:
0ed6 : 98 __ __ TYA
0ed7 : d0 ec __ BNE $0ec5 ; (sformat.l92 + 0)
.s51:
0ed9 : a5 59 __ LDA T5 + 0 
0edb : d0 03 __ BNE $0ee0 ; (sformat.s97 + 0)
0edd : 4c ca 0b JMP $0bca ; (sformat.l5 + 0)
.s97:
0ee0 : a6 5c __ LDX T7 + 0 
0ee2 : ec dd 9f CPX $9fdd ; (si.width + 0)
0ee5 : a4 5b __ LDY T6 + 0 
0ee7 : b0 0c __ BCS $0ef5 ; (sformat.s102 + 0)
.l52:
0ee9 : ad dc 9f LDA $9fdc ; (si.fill + 0)
0eec : 91 57 __ STA (T4 + 0),y 
0eee : c8 __ __ INY
0eef : e8 __ __ INX
0ef0 : ec dd 9f CPX $9fdd ; (si.width + 0)
0ef3 : 90 f4 __ BCC $0ee9 ; (sformat.l52 + 0)
.s102:
0ef5 : 84 5b __ STY T6 + 0 
0ef7 : 4c ca 0b JMP $0bca ; (sformat.l5 + 0)
.s54:
0efa : a4 5b __ LDY T6 + 0 
0efc : f0 11 __ BEQ $0f0f ; (sformat.s55 + 0)
.s56:
0efe : a5 57 __ LDA T4 + 0 
0f00 : 85 0e __ STA P1 
0f02 : a5 58 __ LDA T4 + 1 
0f04 : 85 0f __ STA P2 
0f06 : a9 00 __ LDA #$00
0f08 : 85 5b __ STA T6 + 0 
0f0a : 91 0e __ STA (P1),y 
0f0c : 20 eb 0f JSR $0feb ; (puts.l4 + 0)
.s55:
0f0f : a5 53 __ LDA T1 + 0 
0f11 : 85 0e __ STA P1 
0f13 : a5 54 __ LDA T1 + 1 
0f15 : 85 0f __ STA P2 
0f17 : 20 eb 0f JSR $0feb ; (puts.l4 + 0)
0f1a : ad e2 9f LDA $9fe2 ; (si.left + 0)
0f1d : d0 c1 __ BNE $0ee0 ; (sformat.s97 + 0)
0f1f : 4c ca 0b JMP $0bca ; (sformat.l5 + 0)
.s60:
0f22 : ad f9 9f LDA $9ff9 ; (sstack + 5)
0f25 : 85 43 __ STA T0 + 0 
0f27 : 69 03 __ ADC #$03
0f29 : 8d f9 9f STA $9ff9 ; (sstack + 5)
0f2c : ad fa 9f LDA $9ffa ; (sstack + 6)
0f2f : 85 44 __ STA T0 + 1 
0f31 : 69 00 __ ADC #$00
0f33 : 8d fa 9f STA $9ffa ; (sstack + 6)
0f36 : a0 00 __ LDY #$00
0f38 : b1 55 __ LDA (T3 + 0),y 
0f3a : aa __ __ TAX
0f3b : e6 55 __ INC T3 + 0 
0f3d : d0 02 __ BNE $0f41 ; (sformat.s110 + 0)
.s109:
0f3f : e6 56 __ INC T3 + 1 
.s110:
0f41 : b1 43 __ LDA (T0 + 0),y 
0f43 : 85 1b __ STA ACCU + 0 ; (buff + 1)
0f45 : 85 11 __ STA P4 
0f47 : a0 01 __ LDY #$01
0f49 : b1 43 __ LDA (T0 + 0),y 
0f4b : 85 1c __ STA ACCU + 1 ; (fmt + 0)
0f4d : 85 12 __ STA P5 
0f4f : c8 __ __ INY
0f50 : b1 43 __ LDA (T0 + 0),y 
0f52 : 85 1d __ STA ACCU + 2 ; (fmt + 1)
0f54 : 85 13 __ STA P6 
0f56 : c8 __ __ INY
0f57 : b1 43 __ LDA (T0 + 0),y 
0f59 : 85 14 __ STA P7 
0f5b : e0 64 __ CPX #$64
0f5d : f0 0c __ BEQ $0f6b ; (sformat.s71 + 0)
.s61:
0f5f : e0 44 __ CPX #$44
0f61 : f0 08 __ BEQ $0f6b ; (sformat.s71 + 0)
.s62:
0f63 : e0 69 __ CPX #$69
0f65 : f0 04 __ BEQ $0f6b ; (sformat.s71 + 0)
.s63:
0f67 : e0 49 __ CPX #$49
0f69 : d0 1c __ BNE $0f87 ; (sformat.s64 + 0)
.s71:
0f6b : a9 01 __ LDA #$01
.s94:
0f6d : 85 15 __ STA P8 
.s69:
0f6f : a5 57 __ LDA T4 + 0 
0f71 : 85 0f __ STA P2 
0f73 : a5 58 __ LDA T4 + 1 
0f75 : 85 10 __ STA P3 
0f77 : a9 dc __ LDA #$dc
0f79 : 85 0d __ STA P0 
0f7b : a9 9f __ LDA #$9f
0f7d : 85 0e __ STA P1 
0f7f : 20 7c 11 JSR $117c ; (nforml.s4 + 0)
0f82 : a5 1b __ LDA ACCU + 0 ; (buff + 1)
0f84 : 4c 31 0e JMP $0e31 ; (sformat.s96 + 0)
.s64:
0f87 : e0 75 __ CPX #$75
0f89 : f0 04 __ BEQ $0f8f ; (sformat.s70 + 0)
.s65:
0f8b : e0 55 __ CPX #$55
0f8d : d0 04 __ BNE $0f93 ; (sformat.s66 + 0)
.s70:
0f8f : a9 00 __ LDA #$00
0f91 : f0 da __ BEQ $0f6d ; (sformat.s94 + 0)
.s66:
0f93 : e0 78 __ CPX #$78
0f95 : f0 06 __ BEQ $0f9d ; (sformat.s68 + 0)
.s67:
0f97 : 85 1e __ STA ACCU + 3 ; (fps + 0)
0f99 : e0 58 __ CPX #$58
0f9b : d0 82 __ BNE $0f1f ; (sformat.s55 + 16)
.s68:
0f9d : a9 00 __ LDA #$00
0f9f : 85 15 __ STA P8 
0fa1 : a9 10 __ LDA #$10
0fa3 : 8d e0 9f STA $9fe0 ; (si.base + 0)
0fa6 : 8a __ __ TXA
0fa7 : 29 e0 __ AND #$e0
0fa9 : 09 01 __ ORA #$01
0fab : 8d df 9f STA $9fdf ; (si.cha + 0)
0fae : 4c 6f 0f JMP $0f6f ; (sformat.s69 + 0)
.s73:
0fb1 : a5 57 __ LDA T4 + 0 
0fb3 : 85 0f __ STA P2 
0fb5 : a5 58 __ LDA T4 + 1 
0fb7 : 85 10 __ STA P3 
0fb9 : ad f9 9f LDA $9ff9 ; (sstack + 5)
0fbc : 85 43 __ STA T0 + 0 
0fbe : ad fa 9f LDA $9ffa ; (sstack + 6)
0fc1 : 85 44 __ STA T0 + 1 
0fc3 : a0 00 __ LDY #$00
0fc5 : b1 43 __ LDA (T0 + 0),y 
0fc7 : 85 11 __ STA P4 
0fc9 : c8 __ __ INY
0fca : b1 43 __ LDA (T0 + 0),y 
0fcc : 85 12 __ STA P5 
0fce : 18 __ __ CLC
0fcf : a5 43 __ LDA T0 + 0 
0fd1 : 69 02 __ ADC #$02
0fd3 : 8d f9 9f STA $9ff9 ; (sstack + 5)
0fd6 : a5 44 __ LDA T0 + 1 
0fd8 : 69 00 __ ADC #$00
0fda : 8d fa 9f STA $9ffa ; (sstack + 6)
0fdd : a9 dc __ LDA #$dc
0fdf : 85 0d __ STA P0 
0fe1 : a9 9f __ LDA #$9f
0fe3 : 85 0e __ STA P1 
0fe5 : 20 61 10 JSR $1061 ; (nformi.s4 + 0)
0fe8 : 4c 31 0e JMP $0e31 ; (sformat.s96 + 0)
--------------------------------------------------------------------
puts: ; puts(const u8*)->void
;  12, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64/oscar64/include/stdio.h"
.l4:
0feb : a0 00 __ LDY #$00
0fed : b1 0e __ LDA (P1),y ; (str + 0)
0fef : d0 01 __ BNE $0ff2 ; (puts.s5 + 0)
.s3:
0ff1 : 60 __ __ RTS
.s5:
0ff2 : e6 0e __ INC P1 ; (str + 0)
0ff4 : d0 02 __ BNE $0ff8 ; (puts.s7 + 0)
.s6:
0ff6 : e6 0f __ INC P2 ; (str + 1)
.s7:
0ff8 : 20 fe 0f JSR $0ffe ; (putpch.s4 + 0)
0ffb : 4c eb 0f JMP $0feb ; (puts.l4 + 0)
--------------------------------------------------------------------
putpch: ; putpch(u8)->void
;  69, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64/oscar64/include/conio.h"
.s4:
0ffe : 85 0d __ STA P0 ; (c + 0)
1000 : ad f6 21 LDA $21f6 ; (giocharmap + 0)
1003 : f0 32 __ BEQ $1037 ; (putpch.s5 + 0)
.s6:
1005 : a5 0d __ LDA P0 ; (c + 0)
1007 : c9 0a __ CMP #$0a
1009 : d0 04 __ BNE $100f ; (putpch.s7 + 0)
.s18:
100b : a9 0d __ LDA #$0d
100d : d0 32 __ BNE $1041 ; (putpch.s15 + 0)
.s7:
100f : c9 09 __ CMP #$09
1011 : f0 36 __ BEQ $1049 ; (putpch.s16 + 0)
.s8:
1013 : ad f6 21 LDA $21f6 ; (giocharmap + 0)
1016 : c9 02 __ CMP #$02
1018 : 90 1d __ BCC $1037 ; (putpch.s5 + 0)
.s9:
101a : a5 0d __ LDA P0 ; (c + 0)
101c : c9 41 __ CMP #$41
101e : 90 17 __ BCC $1037 ; (putpch.s5 + 0)
.s10:
1020 : c9 7b __ CMP #$7b
1022 : b0 13 __ BCS $1037 ; (putpch.s5 + 0)
.s11:
1024 : c9 61 __ CMP #$61
1026 : b0 04 __ BCS $102c ; (putpch.s13 + 0)
.s12:
1028 : c9 5b __ CMP #$5b
102a : b0 0b __ BCS $1037 ; (putpch.s5 + 0)
.s13:
102c : 49 20 __ EOR #$20
102e : 85 0d __ STA P0 ; (c + 0)
1030 : ad f6 21 LDA $21f6 ; (giocharmap + 0)
1033 : c9 02 __ CMP #$02
1035 : f0 06 __ BEQ $103d ; (putpch.s14 + 0)
.s5:
1037 : a5 0d __ LDA P0 ; (c + 0)
1039 : 20 d2 ff JSR $ffd2 
.s3:
103c : 60 __ __ RTS
.s14:
103d : a5 0d __ LDA P0 ; (c + 0)
103f : 29 5f __ AND #$5f
.s15:
1041 : 85 43 __ STA T0 + 0 
1043 : a5 43 __ LDA T0 + 0 
1045 : 20 d2 ff JSR $ffd2 
1048 : 60 __ __ RTS
.s16:
1049 : a5 d3 __ LDA $d3 
104b : 29 03 __ AND #$03
104d : 85 43 __ STA T0 + 0 
104f : a9 20 __ LDA #$20
1051 : 85 44 __ STA T1 + 0 
.l17:
1053 : a5 44 __ LDA T1 + 0 
1055 : 20 d2 ff JSR $ffd2 
1058 : e6 43 __ INC T0 + 0 
105a : a5 43 __ LDA T0 + 0 
105c : c9 04 __ CMP #$04
105e : 90 f3 __ BCC $1053 ; (putpch.l17 + 0)
1060 : 60 __ __ RTS
--------------------------------------------------------------------
nformi: ; nformi(const struct sinfo*,u8*,i16,bool)->u8
;  79, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64/oscar64/include/stdio.c"
.s4:
1061 : a9 00 __ LDA #$00
1063 : 85 43 __ STA T5 + 0 
1065 : a0 04 __ LDY #$04
1067 : b1 0d __ LDA (P0),y ; (si + 0)
1069 : 85 44 __ STA T6 + 0 
106b : a5 13 __ LDA P6 ; (s + 0)
106d : f0 13 __ BEQ $1082 ; (nformi.s5 + 0)
.s33:
106f : 24 12 __ BIT P5 ; (v + 1)
1071 : 10 0f __ BPL $1082 ; (nformi.s5 + 0)
.s34:
1073 : 38 __ __ SEC
1074 : a9 00 __ LDA #$00
1076 : e5 11 __ SBC P4 ; (v + 0)
1078 : 85 11 __ STA P4 ; (v + 0)
107a : a9 00 __ LDA #$00
107c : e5 12 __ SBC P5 ; (v + 1)
107e : 85 12 __ STA P5 ; (v + 1)
1080 : e6 43 __ INC T5 + 0 
.s5:
1082 : a9 10 __ LDA #$10
1084 : 85 45 __ STA T7 + 0 
1086 : a5 11 __ LDA P4 ; (v + 0)
1088 : 05 12 __ ORA P5 ; (v + 1)
108a : f0 33 __ BEQ $10bf ; (nformi.s6 + 0)
.s28:
108c : a5 11 __ LDA P4 ; (v + 0)
108e : 85 1b __ STA ACCU + 0 
1090 : a5 12 __ LDA P5 ; (v + 1)
1092 : 85 1c __ STA ACCU + 1 
.l29:
1094 : a5 44 __ LDA T6 + 0 
1096 : 85 03 __ STA WORK + 0 
1098 : a9 00 __ LDA #$00
109a : 85 04 __ STA WORK + 1 
109c : 20 c3 1f JSR $1fc3 ; (divmod + 0)
109f : a5 05 __ LDA WORK + 2 
10a1 : c9 0a __ CMP #$0a
10a3 : b0 04 __ BCS $10a9 ; (nformi.s32 + 0)
.s30:
10a5 : a9 30 __ LDA #$30
10a7 : 90 06 __ BCC $10af ; (nformi.s31 + 0)
.s32:
10a9 : a0 03 __ LDY #$03
10ab : b1 0d __ LDA (P0),y ; (si + 0)
10ad : e9 0a __ SBC #$0a
.s31:
10af : 18 __ __ CLC
10b0 : 65 05 __ ADC WORK + 2 
10b2 : a6 45 __ LDX T7 + 0 
10b4 : 9d e3 9f STA $9fe3,x ; (queue_x[0] + 183)
10b7 : c6 45 __ DEC T7 + 0 
10b9 : a5 1b __ LDA ACCU + 0 
10bb : 05 1c __ ORA ACCU + 1 
10bd : d0 d5 __ BNE $1094 ; (nformi.l29 + 0)
.s6:
10bf : a0 02 __ LDY #$02
10c1 : b1 0d __ LDA (P0),y ; (si + 0)
10c3 : c9 ff __ CMP #$ff
10c5 : d0 04 __ BNE $10cb ; (nformi.s27 + 0)
.s7:
10c7 : a9 0f __ LDA #$0f
10c9 : d0 05 __ BNE $10d0 ; (nformi.s39 + 0)
.s27:
10cb : 38 __ __ SEC
10cc : a9 10 __ LDA #$10
10ce : f1 0d __ SBC (P0),y ; (si + 0)
.s39:
10d0 : c5 45 __ CMP T7 + 0 
10d2 : b0 0e __ BCS $10e2 ; (nformi.s8 + 0)
.s26:
10d4 : a8 __ __ TAY
10d5 : a9 30 __ LDA #$30
.l40:
10d7 : a6 45 __ LDX T7 + 0 
10d9 : 9d e3 9f STA $9fe3,x ; (queue_x[0] + 183)
10dc : c6 45 __ DEC T7 + 0 
10de : c4 45 __ CPY T7 + 0 
10e0 : 90 f5 __ BCC $10d7 ; (nformi.l40 + 0)
.s8:
10e2 : a0 07 __ LDY #$07
10e4 : b1 0d __ LDA (P0),y ; (si + 0)
10e6 : f0 1c __ BEQ $1104 ; (nformi.s9 + 0)
.s24:
10e8 : a5 44 __ LDA T6 + 0 
10ea : c9 10 __ CMP #$10
10ec : d0 16 __ BNE $1104 ; (nformi.s9 + 0)
.s25:
10ee : a0 03 __ LDY #$03
10f0 : b1 0d __ LDA (P0),y ; (si + 0)
10f2 : a8 __ __ TAY
10f3 : a9 30 __ LDA #$30
10f5 : a6 45 __ LDX T7 + 0 
10f7 : 9d e2 9f STA $9fe2,x ; (queue_x[0] + 182)
10fa : 98 __ __ TYA
10fb : 69 16 __ ADC #$16
10fd : 9d e3 9f STA $9fe3,x ; (queue_x[0] + 183)
1100 : ca __ __ DEX
1101 : ca __ __ DEX
1102 : 86 45 __ STX T7 + 0 
.s9:
1104 : a9 00 __ LDA #$00
1106 : 85 1b __ STA ACCU + 0 
1108 : a5 43 __ LDA T5 + 0 
110a : f0 0c __ BEQ $1118 ; (nformi.s10 + 0)
.s23:
110c : a9 2d __ LDA #$2d
.s22:
110e : a6 45 __ LDX T7 + 0 
1110 : 9d e3 9f STA $9fe3,x ; (queue_x[0] + 183)
1113 : c6 45 __ DEC T7 + 0 
1115 : 4c 22 11 JMP $1122 ; (nformi.s11 + 0)
.s10:
1118 : a0 05 __ LDY #$05
111a : b1 0d __ LDA (P0),y ; (si + 0)
111c : f0 04 __ BEQ $1122 ; (nformi.s11 + 0)
.s21:
111e : a9 2b __ LDA #$2b
1120 : d0 ec __ BNE $110e ; (nformi.s22 + 0)
.s11:
1122 : a0 06 __ LDY #$06
1124 : a6 45 __ LDX T7 + 0 
1126 : b1 0d __ LDA (P0),y ; (si + 0)
1128 : d0 2b __ BNE $1155 ; (nformi.s17 + 0)
.l12:
112a : 8a __ __ TXA
112b : 18 __ __ CLC
112c : a0 01 __ LDY #$01
112e : 71 0d __ ADC (P0),y ; (si + 0)
1130 : b0 04 __ BCS $1136 ; (nformi.s15 + 0)
.s16:
1132 : c9 11 __ CMP #$11
1134 : 90 0a __ BCC $1140 ; (nformi.s13 + 0)
.s15:
1136 : a0 00 __ LDY #$00
1138 : b1 0d __ LDA (P0),y ; (si + 0)
113a : 9d e3 9f STA $9fe3,x ; (queue_x[0] + 183)
113d : ca __ __ DEX
113e : b0 ea __ BCS $112a ; (nformi.l12 + 0)
.s13:
1140 : e0 10 __ CPX #$10
1142 : b0 0e __ BCS $1152 ; (nformi.s41 + 0)
.s14:
1144 : 88 __ __ DEY
.l37:
1145 : bd e4 9f LDA $9fe4,x ; (buffer[0] + 0)
1148 : 91 0f __ STA (P2),y ; (str + 0)
114a : c8 __ __ INY
114b : e8 __ __ INX
114c : e0 10 __ CPX #$10
114e : 90 f5 __ BCC $1145 ; (nformi.l37 + 0)
.s38:
1150 : 84 1b __ STY ACCU + 0 
.s41:
1152 : a5 1b __ LDA ACCU + 0 
.s3:
1154 : 60 __ __ RTS
.s17:
1155 : e0 10 __ CPX #$10
1157 : b0 1a __ BCS $1173 ; (nformi.l18 + 0)
.s20:
1159 : a0 00 __ LDY #$00
.l35:
115b : bd e4 9f LDA $9fe4,x ; (buffer[0] + 0)
115e : 91 0f __ STA (P2),y ; (str + 0)
1160 : c8 __ __ INY
1161 : e8 __ __ INX
1162 : e0 10 __ CPX #$10
1164 : 90 f5 __ BCC $115b ; (nformi.l35 + 0)
.s36:
1166 : 84 1b __ STY ACCU + 0 
1168 : b0 09 __ BCS $1173 ; (nformi.l18 + 0)
.s19:
116a : 88 __ __ DEY
116b : b1 0d __ LDA (P0),y ; (si + 0)
116d : a4 1b __ LDY ACCU + 0 
116f : 91 0f __ STA (P2),y ; (str + 0)
1171 : e6 1b __ INC ACCU + 0 
.l18:
1173 : a5 1b __ LDA ACCU + 0 
1175 : a0 01 __ LDY #$01
1177 : d1 0d __ CMP (P0),y ; (si + 0)
1179 : 90 ef __ BCC $116a ; (nformi.s19 + 0)
117b : 60 __ __ RTS
--------------------------------------------------------------------
nforml: ; nforml(const struct sinfo*,u8*,i32,bool)->u8
; 137, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64/oscar64/include/stdio.c"
.s4:
117c : a9 00 __ LDA #$00
117e : 85 43 __ STA T4 + 0 
1180 : a5 15 __ LDA P8 ; (s + 0)
1182 : f0 1f __ BEQ $11a3 ; (nforml.s5 + 0)
.s35:
1184 : 24 14 __ BIT P7 ; (v + 3)
1186 : 10 1b __ BPL $11a3 ; (nforml.s5 + 0)
.s36:
1188 : 38 __ __ SEC
1189 : a9 00 __ LDA #$00
118b : e5 11 __ SBC P4 ; (v + 0)
118d : 85 11 __ STA P4 ; (v + 0)
118f : a9 00 __ LDA #$00
1191 : e5 12 __ SBC P5 ; (v + 1)
1193 : 85 12 __ STA P5 ; (v + 1)
1195 : a9 00 __ LDA #$00
1197 : e5 13 __ SBC P6 ; (v + 2)
1199 : 85 13 __ STA P6 ; (v + 2)
119b : a9 00 __ LDA #$00
119d : e5 14 __ SBC P7 ; (v + 3)
119f : 85 14 __ STA P7 ; (v + 3)
11a1 : e6 43 __ INC T4 + 0 
.s5:
11a3 : a9 10 __ LDA #$10
11a5 : 85 44 __ STA T5 + 0 
11a7 : a5 14 __ LDA P7 ; (v + 3)
11a9 : f0 03 __ BEQ $11ae ; (nforml.s31 + 0)
11ab : 4c 76 12 JMP $1276 ; (nforml.l28 + 0)
.s31:
11ae : a5 13 __ LDA P6 ; (v + 2)
11b0 : d0 f9 __ BNE $11ab ; (nforml.s5 + 8)
.s32:
11b2 : a5 12 __ LDA P5 ; (v + 1)
11b4 : d0 f5 __ BNE $11ab ; (nforml.s5 + 8)
.s33:
11b6 : c5 11 __ CMP P4 ; (v + 0)
11b8 : 90 f1 __ BCC $11ab ; (nforml.s5 + 8)
.s6:
11ba : a0 02 __ LDY #$02
11bc : b1 0d __ LDA (P0),y ; (si + 0)
11be : c9 ff __ CMP #$ff
11c0 : d0 04 __ BNE $11c6 ; (nforml.s27 + 0)
.s7:
11c2 : a9 0f __ LDA #$0f
11c4 : d0 05 __ BNE $11cb ; (nforml.s41 + 0)
.s27:
11c6 : 38 __ __ SEC
11c7 : a9 10 __ LDA #$10
11c9 : f1 0d __ SBC (P0),y ; (si + 0)
.s41:
11cb : c5 44 __ CMP T5 + 0 
11cd : b0 0e __ BCS $11dd ; (nforml.s8 + 0)
.s26:
11cf : a8 __ __ TAY
11d0 : a9 30 __ LDA #$30
.l42:
11d2 : a6 44 __ LDX T5 + 0 
11d4 : 9d e3 9f STA $9fe3,x ; (queue_x[0] + 183)
11d7 : c6 44 __ DEC T5 + 0 
11d9 : c4 44 __ CPY T5 + 0 
11db : 90 f5 __ BCC $11d2 ; (nforml.l42 + 0)
.s8:
11dd : a0 07 __ LDY #$07
11df : b1 0d __ LDA (P0),y ; (si + 0)
11e1 : f0 1d __ BEQ $1200 ; (nforml.s9 + 0)
.s24:
11e3 : a0 04 __ LDY #$04
11e5 : b1 0d __ LDA (P0),y ; (si + 0)
11e7 : c9 10 __ CMP #$10
11e9 : d0 15 __ BNE $1200 ; (nforml.s9 + 0)
.s25:
11eb : 88 __ __ DEY
11ec : b1 0d __ LDA (P0),y ; (si + 0)
11ee : a8 __ __ TAY
11ef : a9 30 __ LDA #$30
11f1 : a6 44 __ LDX T5 + 0 
11f3 : 9d e2 9f STA $9fe2,x ; (queue_x[0] + 182)
11f6 : 98 __ __ TYA
11f7 : 69 16 __ ADC #$16
11f9 : 9d e3 9f STA $9fe3,x ; (queue_x[0] + 183)
11fc : ca __ __ DEX
11fd : ca __ __ DEX
11fe : 86 44 __ STX T5 + 0 
.s9:
1200 : a9 00 __ LDA #$00
1202 : 85 1b __ STA ACCU + 0 
1204 : a5 43 __ LDA T4 + 0 
1206 : f0 0c __ BEQ $1214 ; (nforml.s10 + 0)
.s23:
1208 : a9 2d __ LDA #$2d
.s22:
120a : a6 44 __ LDX T5 + 0 
120c : 9d e3 9f STA $9fe3,x ; (queue_x[0] + 183)
120f : c6 44 __ DEC T5 + 0 
1211 : 4c 1e 12 JMP $121e ; (nforml.s11 + 0)
.s10:
1214 : a0 05 __ LDY #$05
1216 : b1 0d __ LDA (P0),y ; (si + 0)
1218 : f0 04 __ BEQ $121e ; (nforml.s11 + 0)
.s21:
121a : a9 2b __ LDA #$2b
121c : d0 ec __ BNE $120a ; (nforml.s22 + 0)
.s11:
121e : a6 44 __ LDX T5 + 0 
1220 : a0 06 __ LDY #$06
1222 : b1 0d __ LDA (P0),y ; (si + 0)
1224 : d0 29 __ BNE $124f ; (nforml.s17 + 0)
.l12:
1226 : 8a __ __ TXA
1227 : 18 __ __ CLC
1228 : a0 01 __ LDY #$01
122a : 71 0d __ ADC (P0),y ; (si + 0)
122c : b0 04 __ BCS $1232 ; (nforml.s15 + 0)
.s16:
122e : c9 11 __ CMP #$11
1230 : 90 0a __ BCC $123c ; (nforml.s13 + 0)
.s15:
1232 : a0 00 __ LDY #$00
1234 : b1 0d __ LDA (P0),y ; (si + 0)
1236 : 9d e3 9f STA $9fe3,x ; (queue_x[0] + 183)
1239 : ca __ __ DEX
123a : b0 ea __ BCS $1226 ; (nforml.l12 + 0)
.s13:
123c : e0 10 __ CPX #$10
123e : b0 0e __ BCS $124e ; (nforml.s3 + 0)
.s14:
1240 : 88 __ __ DEY
.l39:
1241 : bd e4 9f LDA $9fe4,x ; (buffer[0] + 0)
1244 : 91 0f __ STA (P2),y ; (str + 0)
1246 : c8 __ __ INY
1247 : e8 __ __ INX
1248 : e0 10 __ CPX #$10
124a : 90 f5 __ BCC $1241 ; (nforml.l39 + 0)
.s40:
124c : 84 1b __ STY ACCU + 0 
.s3:
124e : 60 __ __ RTS
.s17:
124f : e0 10 __ CPX #$10
1251 : b0 1a __ BCS $126d ; (nforml.l18 + 0)
.s20:
1253 : a0 00 __ LDY #$00
.l37:
1255 : bd e4 9f LDA $9fe4,x ; (buffer[0] + 0)
1258 : 91 0f __ STA (P2),y ; (str + 0)
125a : c8 __ __ INY
125b : e8 __ __ INX
125c : e0 10 __ CPX #$10
125e : 90 f5 __ BCC $1255 ; (nforml.l37 + 0)
.s38:
1260 : 84 1b __ STY ACCU + 0 
1262 : b0 09 __ BCS $126d ; (nforml.l18 + 0)
.s19:
1264 : 88 __ __ DEY
1265 : b1 0d __ LDA (P0),y ; (si + 0)
1267 : a4 1b __ LDY ACCU + 0 
1269 : 91 0f __ STA (P2),y ; (str + 0)
126b : e6 1b __ INC ACCU + 0 
.l18:
126d : a5 1b __ LDA ACCU + 0 
126f : a0 01 __ LDY #$01
1271 : d1 0d __ CMP (P0),y ; (si + 0)
1273 : 90 ef __ BCC $1264 ; (nforml.s19 + 0)
1275 : 60 __ __ RTS
.l28:
1276 : a0 04 __ LDY #$04
1278 : b1 0d __ LDA (P0),y ; (si + 0)
127a : 85 03 __ STA WORK + 0 
127c : a5 11 __ LDA P4 ; (v + 0)
127e : 85 1b __ STA ACCU + 0 
1280 : a5 12 __ LDA P5 ; (v + 1)
1282 : 85 1c __ STA ACCU + 1 
1284 : a5 13 __ LDA P6 ; (v + 2)
1286 : 85 1d __ STA ACCU + 2 
1288 : a5 14 __ LDA P7 ; (v + 3)
128a : 85 1e __ STA ACCU + 3 
128c : a9 00 __ LDA #$00
128e : 85 04 __ STA WORK + 1 
1290 : 85 05 __ STA WORK + 2 
1292 : 85 06 __ STA WORK + 3 
1294 : 20 04 21 JSR $2104 ; (divmod32 + 0)
1297 : a5 07 __ LDA WORK + 4 
1299 : c9 0a __ CMP #$0a
129b : b0 04 __ BCS $12a1 ; (nforml.s34 + 0)
.s29:
129d : a9 30 __ LDA #$30
129f : 90 06 __ BCC $12a7 ; (nforml.s30 + 0)
.s34:
12a1 : a0 03 __ LDY #$03
12a3 : b1 0d __ LDA (P0),y ; (si + 0)
12a5 : e9 0a __ SBC #$0a
.s30:
12a7 : 18 __ __ CLC
12a8 : 65 07 __ ADC WORK + 4 
12aa : a6 44 __ LDX T5 + 0 
12ac : 9d e3 9f STA $9fe3,x ; (queue_x[0] + 183)
12af : c6 44 __ DEC T5 + 0 
12b1 : a5 1b __ LDA ACCU + 0 
12b3 : 85 11 __ STA P4 ; (v + 0)
12b5 : a5 1c __ LDA ACCU + 1 
12b7 : 85 12 __ STA P5 ; (v + 1)
12b9 : a5 1d __ LDA ACCU + 2 
12bb : 85 13 __ STA P6 ; (v + 2)
12bd : a5 1e __ LDA ACCU + 3 
12bf : 85 14 __ STA P7 ; (v + 3)
12c1 : d0 b3 __ BNE $1276 ; (nforml.l28 + 0)
12c3 : 4c ae 11 JMP $11ae ; (nforml.s31 + 0)
--------------------------------------------------------------------
nformf: ; nformf(const struct sinfo*,u8*,float,u8)->u8
; 199, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64/oscar64/include/stdio.c"
.s1:
12c6 : a2 03 __ LDX #$03
12c8 : b5 53 __ LDA T7 + 0,x 
12ca : 9d eb 9f STA $9feb,x ; (nformf@stack + 0)
12cd : ca __ __ DEX
12ce : 10 f8 __ BPL $12c8 ; (nformf.s1 + 2)
.s4:
12d0 : a5 16 __ LDA P9 ; (f + 1)
12d2 : 85 44 __ STA T0 + 1 
12d4 : a5 17 __ LDA P10 ; (f + 2)
12d6 : 85 45 __ STA T0 + 2 
12d8 : a5 18 __ LDA P11 ; (f + 3)
12da : 29 7f __ AND #$7f
12dc : 05 17 __ ORA P10 ; (f + 2)
12de : 05 16 __ ORA P9 ; (f + 1)
12e0 : 05 15 __ ORA P8 ; (f + 0)
12e2 : f0 21 __ BEQ $1305 ; (nformf.s5 + 0)
.s107:
12e4 : 24 18 __ BIT P11 ; (f + 3)
12e6 : 10 1d __ BPL $1305 ; (nformf.s5 + 0)
.s106:
12e8 : a9 2d __ LDA #$2d
12ea : a0 00 __ LDY #$00
12ec : 91 13 __ STA (P6),y ; (str + 0)
12ee : a5 18 __ LDA P11 ; (f + 3)
12f0 : 49 80 __ EOR #$80
12f2 : 85 10 __ STA P3 
12f4 : 85 18 __ STA P11 ; (f + 3)
12f6 : a5 15 __ LDA P8 ; (f + 0)
12f8 : 85 0d __ STA P0 
12fa : a5 16 __ LDA P9 ; (f + 1)
12fc : 85 0e __ STA P1 
12fe : a5 17 __ LDA P10 ; (f + 2)
1300 : 85 0f __ STA P2 
1302 : 4c 1c 18 JMP $181c ; (nformf.s104 + 0)
.s5:
1305 : a5 15 __ LDA P8 ; (f + 0)
1307 : 85 0d __ STA P0 
1309 : a5 16 __ LDA P9 ; (f + 1)
130b : 85 0e __ STA P1 
130d : a5 17 __ LDA P10 ; (f + 2)
130f : 85 0f __ STA P2 
1311 : a5 18 __ LDA P11 ; (f + 3)
1313 : 85 10 __ STA P3 
1315 : a0 05 __ LDY #$05
1317 : b1 11 __ LDA (P4),y ; (si + 0)
1319 : f0 09 __ BEQ $1324 ; (nformf.s6 + 0)
.s103:
131b : a9 2b __ LDA #$2b
131d : a0 00 __ LDY #$00
131f : 91 13 __ STA (P6),y ; (str + 0)
1321 : 4c 1c 18 JMP $181c ; (nformf.s104 + 0)
.s6:
1324 : 20 2d 18 JSR $182d ; (isinf.s4 + 0)
1327 : a2 00 __ LDX #$00
1329 : 86 54 __ STX T9 + 0 
132b : a8 __ __ TAY
132c : f0 05 __ BEQ $1333 ; (nformf.s7 + 0)
.s101:
132e : a9 02 __ LDA #$02
1330 : 4c e3 17 JMP $17e3 ; (nformf.s102 + 0)
.s7:
1333 : a5 11 __ LDA P4 ; (si + 0)
1335 : 85 4b __ STA T2 + 0 
1337 : a5 12 __ LDA P5 ; (si + 1)
1339 : 85 4c __ STA T2 + 1 
133b : a0 02 __ LDY #$02
133d : b1 11 __ LDA (P4),y ; (si + 0)
133f : c9 ff __ CMP #$ff
1341 : d0 02 __ BNE $1345 ; (nformf.s100 + 0)
.s8:
1343 : a9 06 __ LDA #$06
.s100:
1345 : 85 4d __ STA T3 + 0 
1347 : 85 52 __ STA T6 + 0 
1349 : a9 00 __ LDA #$00
134b : 85 4f __ STA T4 + 0 
134d : 85 50 __ STA T4 + 1 
134f : a5 18 __ LDA P11 ; (f + 3)
1351 : 85 46 __ STA T0 + 3 
1353 : 29 7f __ AND #$7f
1355 : 05 17 __ ORA P10 ; (f + 2)
1357 : 05 16 __ ORA P9 ; (f + 1)
1359 : a6 15 __ LDX P8 ; (f + 0)
135b : 86 43 __ STX T0 + 0 
135d : 05 15 __ ORA P8 ; (f + 0)
135f : d0 03 __ BNE $1364 ; (nformf.s67 + 0)
1361 : 4c 98 14 JMP $1498 ; (nformf.s9 + 0)
.s67:
1364 : a5 18 __ LDA P11 ; (f + 3)
1366 : 10 03 __ BPL $136b ; (nformf.s95 + 0)
1368 : 4c ea 13 JMP $13ea ; (nformf.l80 + 0)
.s95:
136b : c9 44 __ CMP #$44
136d : d0 0d __ BNE $137c ; (nformf.l99 + 0)
.s96:
136f : a5 17 __ LDA P10 ; (f + 2)
1371 : c9 7a __ CMP #$7a
1373 : d0 07 __ BNE $137c ; (nformf.l99 + 0)
.s97:
1375 : a5 16 __ LDA P9 ; (f + 1)
1377 : d0 03 __ BNE $137c ; (nformf.l99 + 0)
.s98:
1379 : 8a __ __ TXA
137a : f0 02 __ BEQ $137e ; (nformf.l90 + 0)
.l99:
137c : 90 54 __ BCC $13d2 ; (nformf.s68 + 0)
.l90:
137e : 18 __ __ CLC
137f : a5 4f __ LDA T4 + 0 
1381 : 69 03 __ ADC #$03
1383 : 85 4f __ STA T4 + 0 
1385 : 90 02 __ BCC $1389 ; (nformf.s121 + 0)
.s120:
1387 : e6 50 __ INC T4 + 1 
.s121:
1389 : a5 43 __ LDA T0 + 0 
138b : 85 1b __ STA ACCU + 0 
138d : a5 44 __ LDA T0 + 1 
138f : 85 1c __ STA ACCU + 1 
1391 : a5 45 __ LDA T0 + 2 
1393 : 85 1d __ STA ACCU + 2 
1395 : a5 46 __ LDA T0 + 3 
1397 : 85 1e __ STA ACCU + 3 
1399 : a9 00 __ LDA #$00
139b : 85 03 __ STA WORK + 0 
139d : 85 04 __ STA WORK + 1 
139f : a9 7a __ LDA #$7a
13a1 : 85 05 __ STA WORK + 2 
13a3 : a9 44 __ LDA #$44
13a5 : 85 06 __ STA WORK + 3 
13a7 : 20 f5 1c JSR $1cf5 ; (freg + 20)
13aa : 20 db 1e JSR $1edb ; (crt_fdiv + 0)
13ad : a5 1b __ LDA ACCU + 0 
13af : 85 43 __ STA T0 + 0 
13b1 : a5 1c __ LDA ACCU + 1 
13b3 : 85 44 __ STA T0 + 1 
13b5 : a6 1d __ LDX ACCU + 2 
13b7 : 86 45 __ STX T0 + 2 
13b9 : a5 1e __ LDA ACCU + 3 
13bb : 85 46 __ STA T0 + 3 
13bd : 30 13 __ BMI $13d2 ; (nformf.s68 + 0)
.s91:
13bf : c9 44 __ CMP #$44
13c1 : d0 b9 __ BNE $137c ; (nformf.l99 + 0)
.s92:
13c3 : e0 7a __ CPX #$7a
13c5 : d0 b5 __ BNE $137c ; (nformf.l99 + 0)
.s93:
13c7 : a5 1c __ LDA ACCU + 1 
13c9 : 38 __ __ SEC
13ca : d0 b0 __ BNE $137c ; (nformf.l99 + 0)
.s94:
13cc : a5 1b __ LDA ACCU + 0 
13ce : f0 ae __ BEQ $137e ; (nformf.l90 + 0)
13d0 : d0 aa __ BNE $137c ; (nformf.l99 + 0)
.s68:
13d2 : a5 46 __ LDA T0 + 3 
13d4 : 30 14 __ BMI $13ea ; (nformf.l80 + 0)
.s86:
13d6 : c9 3f __ CMP #$3f
13d8 : d0 0e __ BNE $13e8 ; (nformf.s85 + 0)
.s87:
13da : a5 45 __ LDA T0 + 2 
13dc : c9 80 __ CMP #$80
13de : d0 08 __ BNE $13e8 ; (nformf.s85 + 0)
.s88:
13e0 : a5 44 __ LDA T0 + 1 
13e2 : d0 04 __ BNE $13e8 ; (nformf.s85 + 0)
.s89:
13e4 : a5 43 __ LDA T0 + 0 
13e6 : f0 49 __ BEQ $1431 ; (nformf.s69 + 0)
.s85:
13e8 : b0 47 __ BCS $1431 ; (nformf.s69 + 0)
.l80:
13ea : 38 __ __ SEC
13eb : a5 4f __ LDA T4 + 0 
13ed : e9 03 __ SBC #$03
13ef : 85 4f __ STA T4 + 0 
13f1 : b0 02 __ BCS $13f5 ; (nformf.s116 + 0)
.s115:
13f3 : c6 50 __ DEC T4 + 1 
.s116:
13f5 : a9 00 __ LDA #$00
13f7 : 85 1b __ STA ACCU + 0 
13f9 : 85 1c __ STA ACCU + 1 
13fb : a9 7a __ LDA #$7a
13fd : 85 1d __ STA ACCU + 2 
13ff : a9 44 __ LDA #$44
1401 : 85 1e __ STA ACCU + 3 
1403 : a2 43 __ LDX #$43
1405 : 20 e5 1c JSR $1ce5 ; (freg + 4)
1408 : 20 13 1e JSR $1e13 ; (crt_fmul + 0)
140b : a5 1b __ LDA ACCU + 0 
140d : 85 43 __ STA T0 + 0 
140f : a5 1c __ LDA ACCU + 1 
1411 : 85 44 __ STA T0 + 1 
1413 : a6 1d __ LDX ACCU + 2 
1415 : 86 45 __ STX T0 + 2 
1417 : a5 1e __ LDA ACCU + 3 
1419 : 85 46 __ STA T0 + 3 
141b : 30 cd __ BMI $13ea ; (nformf.l80 + 0)
.s81:
141d : c9 3f __ CMP #$3f
141f : 90 c9 __ BCC $13ea ; (nformf.l80 + 0)
.s122:
1421 : d0 0e __ BNE $1431 ; (nformf.s69 + 0)
.s82:
1423 : e0 80 __ CPX #$80
1425 : 90 c3 __ BCC $13ea ; (nformf.l80 + 0)
.s123:
1427 : d0 08 __ BNE $1431 ; (nformf.s69 + 0)
.s83:
1429 : a5 1c __ LDA ACCU + 1 
142b : d0 bb __ BNE $13e8 ; (nformf.s85 + 0)
.s84:
142d : a5 1b __ LDA ACCU + 0 
142f : d0 b7 __ BNE $13e8 ; (nformf.s85 + 0)
.s69:
1431 : a5 46 __ LDA T0 + 3 
1433 : 30 63 __ BMI $1498 ; (nformf.s9 + 0)
.s75:
1435 : c9 41 __ CMP #$41
1437 : d0 0e __ BNE $1447 ; (nformf.l79 + 0)
.s76:
1439 : a5 45 __ LDA T0 + 2 
143b : c9 20 __ CMP #$20
143d : d0 08 __ BNE $1447 ; (nformf.l79 + 0)
.s77:
143f : a5 44 __ LDA T0 + 1 
1441 : d0 04 __ BNE $1447 ; (nformf.l79 + 0)
.s78:
1443 : a5 43 __ LDA T0 + 0 
1445 : f0 02 __ BEQ $1449 ; (nformf.l70 + 0)
.l79:
1447 : 90 4f __ BCC $1498 ; (nformf.s9 + 0)
.l70:
1449 : e6 4f __ INC T4 + 0 
144b : d0 02 __ BNE $144f ; (nformf.s119 + 0)
.s118:
144d : e6 50 __ INC T4 + 1 
.s119:
144f : a5 43 __ LDA T0 + 0 
1451 : 85 1b __ STA ACCU + 0 
1453 : a5 44 __ LDA T0 + 1 
1455 : 85 1c __ STA ACCU + 1 
1457 : a5 45 __ LDA T0 + 2 
1459 : 85 1d __ STA ACCU + 2 
145b : a5 46 __ LDA T0 + 3 
145d : 85 1e __ STA ACCU + 3 
145f : a9 00 __ LDA #$00
1461 : 85 03 __ STA WORK + 0 
1463 : 85 04 __ STA WORK + 1 
1465 : a9 20 __ LDA #$20
1467 : 85 05 __ STA WORK + 2 
1469 : a9 41 __ LDA #$41
146b : 85 06 __ STA WORK + 3 
146d : 20 f5 1c JSR $1cf5 ; (freg + 20)
1470 : 20 db 1e JSR $1edb ; (crt_fdiv + 0)
1473 : a5 1b __ LDA ACCU + 0 
1475 : 85 43 __ STA T0 + 0 
1477 : a5 1c __ LDA ACCU + 1 
1479 : 85 44 __ STA T0 + 1 
147b : a6 1d __ LDX ACCU + 2 
147d : 86 45 __ STX T0 + 2 
147f : a5 1e __ LDA ACCU + 3 
1481 : 85 46 __ STA T0 + 3 
1483 : 30 13 __ BMI $1498 ; (nformf.s9 + 0)
.s71:
1485 : c9 41 __ CMP #$41
1487 : d0 be __ BNE $1447 ; (nformf.l79 + 0)
.s72:
1489 : e0 20 __ CPX #$20
148b : d0 ba __ BNE $1447 ; (nformf.l79 + 0)
.s73:
148d : a5 1c __ LDA ACCU + 1 
148f : 38 __ __ SEC
1490 : d0 b5 __ BNE $1447 ; (nformf.l79 + 0)
.s74:
1492 : a5 1b __ LDA ACCU + 0 
1494 : f0 b3 __ BEQ $1449 ; (nformf.l70 + 0)
1496 : d0 af __ BNE $1447 ; (nformf.l79 + 0)
.s9:
1498 : ad f4 9f LDA $9ff4 ; (sstack + 0)
149b : c9 65 __ CMP #$65
149d : d0 04 __ BNE $14a3 ; (nformf.s11 + 0)
.s10:
149f : a9 01 __ LDA #$01
14a1 : d0 02 __ BNE $14a5 ; (nformf.s12 + 0)
.s11:
14a3 : a9 00 __ LDA #$00
.s12:
14a5 : 85 55 __ STA T10 + 0 
14a7 : a6 4d __ LDX T3 + 0 
14a9 : e8 __ __ INX
14aa : 86 51 __ STX T5 + 0 
14ac : ad f4 9f LDA $9ff4 ; (sstack + 0)
14af : c9 67 __ CMP #$67
14b1 : d0 13 __ BNE $14c6 ; (nformf.s13 + 0)
.s63:
14b3 : a5 50 __ LDA T4 + 1 
14b5 : 30 08 __ BMI $14bf ; (nformf.s64 + 0)
.s66:
14b7 : d0 06 __ BNE $14bf ; (nformf.s64 + 0)
.s65:
14b9 : a5 4f __ LDA T4 + 0 
14bb : c9 04 __ CMP #$04
14bd : 90 07 __ BCC $14c6 ; (nformf.s13 + 0)
.s64:
14bf : a9 01 __ LDA #$01
14c1 : 85 55 __ STA T10 + 0 
14c3 : 4c 49 17 JMP $1749 ; (nformf.s53 + 0)
.s13:
14c6 : a5 55 __ LDA T10 + 0 
14c8 : d0 f9 __ BNE $14c3 ; (nformf.s64 + 4)
.s14:
14ca : 24 50 __ BIT T4 + 1 
14cc : 10 43 __ BPL $1511 ; (nformf.s15 + 0)
.s52:
14ce : a5 43 __ LDA T0 + 0 
14d0 : 85 1b __ STA ACCU + 0 
14d2 : a5 44 __ LDA T0 + 1 
14d4 : 85 1c __ STA ACCU + 1 
14d6 : a5 45 __ LDA T0 + 2 
14d8 : 85 1d __ STA ACCU + 2 
14da : a5 46 __ LDA T0 + 3 
14dc : 85 1e __ STA ACCU + 3 
.l108:
14de : a9 00 __ LDA #$00
14e0 : 85 03 __ STA WORK + 0 
14e2 : 85 04 __ STA WORK + 1 
14e4 : a9 20 __ LDA #$20
14e6 : 85 05 __ STA WORK + 2 
14e8 : a9 41 __ LDA #$41
14ea : 85 06 __ STA WORK + 3 
14ec : 20 f5 1c JSR $1cf5 ; (freg + 20)
14ef : 20 db 1e JSR $1edb ; (crt_fdiv + 0)
14f2 : 18 __ __ CLC
14f3 : a5 4f __ LDA T4 + 0 
14f5 : 69 01 __ ADC #$01
14f7 : 85 4f __ STA T4 + 0 
14f9 : a5 50 __ LDA T4 + 1 
14fb : 69 00 __ ADC #$00
14fd : 85 50 __ STA T4 + 1 
14ff : 30 dd __ BMI $14de ; (nformf.l108 + 0)
.s109:
1501 : a5 1e __ LDA ACCU + 3 
1503 : 85 46 __ STA T0 + 3 
1505 : a5 1d __ LDA ACCU + 2 
1507 : 85 45 __ STA T0 + 2 
1509 : a5 1c __ LDA ACCU + 1 
150b : 85 44 __ STA T0 + 1 
150d : a5 1b __ LDA ACCU + 0 
150f : 85 43 __ STA T0 + 0 
.s15:
1511 : 18 __ __ CLC
1512 : a5 4d __ LDA T3 + 0 
1514 : 65 4f __ ADC T4 + 0 
1516 : 18 __ __ CLC
1517 : 69 01 __ ADC #$01
1519 : 85 51 __ STA T5 + 0 
151b : c9 07 __ CMP #$07
151d : 90 14 __ BCC $1533 ; (nformf.s51 + 0)
.s16:
151f : ad 18 22 LDA $2218 ; (fround5[0] + 24)
1522 : 85 47 __ STA T1 + 0 
1524 : ad 19 22 LDA $2219 ; (fround5[0] + 25)
1527 : 85 48 __ STA T1 + 1 
1529 : ad 1a 22 LDA $221a ; (fround5[0] + 26)
152c : 85 49 __ STA T1 + 2 
152e : ad 1b 22 LDA $221b ; (fround5[0] + 27)
1531 : b0 15 __ BCS $1548 ; (nformf.s17 + 0)
.s51:
1533 : 0a __ __ ASL
1534 : 0a __ __ ASL
1535 : aa __ __ TAX
1536 : bd fc 21 LDA $21fc,x ; (hit_mine + 1)
1539 : 85 47 __ STA T1 + 0 
153b : bd fd 21 LDA $21fd,x ; (first_turn + 0)
153e : 85 48 __ STA T1 + 1 
1540 : bd fe 21 LDA $21fe,x ; (first_turn + 1)
1543 : 85 49 __ STA T1 + 2 
1545 : bd ff 21 LDA $21ff,x 
.s17:
1548 : 85 4a __ STA T1 + 3 
154a : a5 43 __ LDA T0 + 0 
154c : 85 1b __ STA ACCU + 0 
154e : a5 44 __ LDA T0 + 1 
1550 : 85 1c __ STA ACCU + 1 
1552 : a5 45 __ LDA T0 + 2 
1554 : 85 1d __ STA ACCU + 2 
1556 : a5 46 __ LDA T0 + 3 
1558 : 85 1e __ STA ACCU + 3 
155a : a2 47 __ LDX #$47
155c : 20 e5 1c JSR $1ce5 ; (freg + 4)
155f : 20 2c 1d JSR $1d2c ; (faddsub + 6)
1562 : a5 1c __ LDA ACCU + 1 
1564 : 85 16 __ STA P9 ; (f + 1)
1566 : a5 1d __ LDA ACCU + 2 
1568 : 85 17 __ STA P10 ; (f + 2)
156a : a6 1b __ LDX ACCU + 0 
156c : a5 1e __ LDA ACCU + 3 
156e : 85 18 __ STA P11 ; (f + 3)
1570 : 30 3a __ BMI $15ac ; (nformf.s18 + 0)
.s46:
1572 : c9 41 __ CMP #$41
1574 : d0 0d __ BNE $1583 ; (nformf.s50 + 0)
.s47:
1576 : a5 17 __ LDA P10 ; (f + 2)
1578 : c9 20 __ CMP #$20
157a : d0 07 __ BNE $1583 ; (nformf.s50 + 0)
.s48:
157c : a5 16 __ LDA P9 ; (f + 1)
157e : d0 03 __ BNE $1583 ; (nformf.s50 + 0)
.s49:
1580 : 8a __ __ TXA
1581 : f0 02 __ BEQ $1585 ; (nformf.s45 + 0)
.s50:
1583 : 90 27 __ BCC $15ac ; (nformf.s18 + 0)
.s45:
1585 : a9 00 __ LDA #$00
1587 : 85 03 __ STA WORK + 0 
1589 : 85 04 __ STA WORK + 1 
158b : a9 20 __ LDA #$20
158d : 85 05 __ STA WORK + 2 
158f : a9 41 __ LDA #$41
1591 : 85 06 __ STA WORK + 3 
1593 : 20 f5 1c JSR $1cf5 ; (freg + 20)
1596 : 20 db 1e JSR $1edb ; (crt_fdiv + 0)
1599 : a5 1c __ LDA ACCU + 1 
159b : 85 16 __ STA P9 ; (f + 1)
159d : a5 1d __ LDA ACCU + 2 
159f : 85 17 __ STA P10 ; (f + 2)
15a1 : a5 1e __ LDA ACCU + 3 
15a3 : 85 18 __ STA P11 ; (f + 3)
15a5 : a6 4d __ LDX T3 + 0 
15a7 : ca __ __ DEX
15a8 : 86 52 __ STX T6 + 0 
15aa : a6 1b __ LDX ACCU + 0 
.s18:
15ac : 38 __ __ SEC
15ad : a5 51 __ LDA T5 + 0 
15af : e5 52 __ SBC T6 + 0 
15b1 : 85 4d __ STA T3 + 0 
15b3 : a5 51 __ LDA T5 + 0 
15b5 : c9 15 __ CMP #$15
15b7 : 90 04 __ BCC $15bd ; (nformf.s19 + 0)
.s44:
15b9 : a9 14 __ LDA #$14
15bb : 85 51 __ STA T5 + 0 
.s19:
15bd : a5 4d __ LDA T3 + 0 
15bf : d0 08 __ BNE $15c9 ; (nformf.s21 + 0)
.s20:
15c1 : a9 30 __ LDA #$30
15c3 : a4 54 __ LDY T9 + 0 
15c5 : 91 13 __ STA (P6),y ; (str + 0)
15c7 : e6 54 __ INC T9 + 0 
.s21:
15c9 : a9 00 __ LDA #$00
15cb : 85 56 __ STA T11 + 0 
15cd : c5 4d __ CMP T3 + 0 
15cf : f0 6f __ BEQ $1640 ; (nformf.l43 + 0)
.s23:
15d1 : c9 07 __ CMP #$07
15d3 : 90 04 __ BCC $15d9 ; (nformf.s24 + 0)
.l42:
15d5 : a9 30 __ LDA #$30
15d7 : b0 55 __ BCS $162e ; (nformf.l25 + 0)
.s24:
15d9 : 86 1b __ STX ACCU + 0 
15db : 86 43 __ STX T0 + 0 
15dd : a5 16 __ LDA P9 ; (f + 1)
15df : 85 1c __ STA ACCU + 1 
15e1 : 85 44 __ STA T0 + 1 
15e3 : a5 17 __ LDA P10 ; (f + 2)
15e5 : 85 1d __ STA ACCU + 2 
15e7 : 85 45 __ STA T0 + 2 
15e9 : a5 18 __ LDA P11 ; (f + 3)
15eb : 85 1e __ STA ACCU + 3 
15ed : 85 46 __ STA T0 + 3 
15ef : 20 71 20 JSR $2071 ; (f32_to_i16 + 0)
15f2 : a5 1b __ LDA ACCU + 0 
15f4 : 85 53 __ STA T7 + 0 
15f6 : 20 bd 20 JSR $20bd ; (sint16_to_float + 0)
15f9 : a2 43 __ LDX #$43
15fb : 20 e5 1c JSR $1ce5 ; (freg + 4)
15fe : a5 1e __ LDA ACCU + 3 
1600 : 49 80 __ EOR #$80
1602 : 85 1e __ STA ACCU + 3 
1604 : 20 2c 1d JSR $1d2c ; (faddsub + 6)
1607 : a9 00 __ LDA #$00
1609 : 85 03 __ STA WORK + 0 
160b : 85 04 __ STA WORK + 1 
160d : a9 20 __ LDA #$20
160f : 85 05 __ STA WORK + 2 
1611 : a9 41 __ LDA #$41
1613 : 85 06 __ STA WORK + 3 
1615 : 20 f5 1c JSR $1cf5 ; (freg + 20)
1618 : 20 13 1e JSR $1e13 ; (crt_fmul + 0)
161b : a5 1c __ LDA ACCU + 1 
161d : 85 16 __ STA P9 ; (f + 1)
161f : a5 1d __ LDA ACCU + 2 
1621 : 85 17 __ STA P10 ; (f + 2)
1623 : a5 1e __ LDA ACCU + 3 
1625 : 85 18 __ STA P11 ; (f + 3)
1627 : 18 __ __ CLC
1628 : a5 53 __ LDA T7 + 0 
162a : 69 30 __ ADC #$30
162c : a6 1b __ LDX ACCU + 0 
.l25:
162e : a4 54 __ LDY T9 + 0 
1630 : 91 13 __ STA (P6),y ; (str + 0)
1632 : e6 54 __ INC T9 + 0 
1634 : e6 56 __ INC T11 + 0 
1636 : a5 56 __ LDA T11 + 0 
1638 : c5 51 __ CMP T5 + 0 
163a : b0 14 __ BCS $1650 ; (nformf.s26 + 0)
.s22:
163c : c5 4d __ CMP T3 + 0 
163e : d0 91 __ BNE $15d1 ; (nformf.s23 + 0)
.l43:
1640 : a9 2e __ LDA #$2e
1642 : a4 54 __ LDY T9 + 0 
1644 : 91 13 __ STA (P6),y ; (str + 0)
1646 : e6 54 __ INC T9 + 0 
1648 : a5 56 __ LDA T11 + 0 
164a : c9 07 __ CMP #$07
164c : 90 8b __ BCC $15d9 ; (nformf.s24 + 0)
164e : b0 85 __ BCS $15d5 ; (nformf.l42 + 0)
.s26:
1650 : a5 55 __ LDA T10 + 0 
1652 : f0 66 __ BEQ $16ba ; (nformf.s124 + 0)
.s38:
1654 : a0 03 __ LDY #$03
1656 : b1 4b __ LDA (T2 + 0),y 
1658 : 69 03 __ ADC #$03
165a : a4 54 __ LDY T9 + 0 
165c : 91 13 __ STA (P6),y ; (str + 0)
165e : c8 __ __ INY
165f : 84 54 __ STY T9 + 0 
1661 : 24 50 __ BIT T4 + 1 
1663 : 30 06 __ BMI $166b ; (nformf.s41 + 0)
.s39:
1665 : a9 2b __ LDA #$2b
1667 : 91 13 __ STA (P6),y ; (str + 0)
1669 : d0 11 __ BNE $167c ; (nformf.s40 + 0)
.s41:
166b : a9 2d __ LDA #$2d
166d : 91 13 __ STA (P6),y ; (str + 0)
166f : 38 __ __ SEC
1670 : a9 00 __ LDA #$00
1672 : e5 4f __ SBC T4 + 0 
1674 : 85 4f __ STA T4 + 0 
1676 : a9 00 __ LDA #$00
1678 : e5 50 __ SBC T4 + 1 
167a : 85 50 __ STA T4 + 1 
.s40:
167c : e6 54 __ INC T9 + 0 
167e : a5 4f __ LDA T4 + 0 
1680 : 85 1b __ STA ACCU + 0 
1682 : a5 50 __ LDA T4 + 1 
1684 : 85 1c __ STA ACCU + 1 
1686 : a9 0a __ LDA #$0a
1688 : 85 03 __ STA WORK + 0 
168a : a9 00 __ LDA #$00
168c : 85 04 __ STA WORK + 1 
168e : 20 89 1f JSR $1f89 ; (divs16 + 0)
1691 : 18 __ __ CLC
1692 : a5 1b __ LDA ACCU + 0 
1694 : 69 30 __ ADC #$30
1696 : a4 54 __ LDY T9 + 0 
1698 : 91 13 __ STA (P6),y ; (str + 0)
169a : e6 54 __ INC T9 + 0 
169c : a5 4f __ LDA T4 + 0 
169e : 85 1b __ STA ACCU + 0 
16a0 : a5 50 __ LDA T4 + 1 
16a2 : 85 1c __ STA ACCU + 1 
16a4 : a9 0a __ LDA #$0a
16a6 : 85 03 __ STA WORK + 0 
16a8 : a9 00 __ LDA #$00
16aa : 85 04 __ STA WORK + 1 
16ac : 20 44 20 JSR $2044 ; (mods16 + 0)
16af : 18 __ __ CLC
16b0 : a5 05 __ LDA WORK + 2 
16b2 : 69 30 __ ADC #$30
16b4 : a4 54 __ LDY T9 + 0 
16b6 : 91 13 __ STA (P6),y ; (str + 0)
16b8 : e6 54 __ INC T9 + 0 
.s124:
16ba : a5 54 __ LDA T9 + 0 
.s27:
16bc : a0 01 __ LDY #$01
16be : d1 11 __ CMP (P4),y ; (si + 0)
16c0 : b0 6b __ BCS $172d ; (nformf.s3 + 0)
.s28:
16c2 : a0 06 __ LDY #$06
16c4 : b1 11 __ LDA (P4),y ; (si + 0)
16c6 : f0 04 __ BEQ $16cc ; (nformf.s29 + 0)
.s110:
16c8 : a6 54 __ LDX T9 + 0 
16ca : 90 6e __ BCC $173a ; (nformf.l36 + 0)
.s29:
16cc : a5 54 __ LDA T9 + 0 
16ce : f0 3e __ BEQ $170e ; (nformf.s30 + 0)
.s35:
16d0 : e9 00 __ SBC #$00
16d2 : a8 __ __ TAY
16d3 : a9 00 __ LDA #$00
16d5 : e9 00 __ SBC #$00
16d7 : aa __ __ TAX
16d8 : 98 __ __ TYA
16d9 : 18 __ __ CLC
16da : 65 13 __ ADC P6 ; (str + 0)
16dc : 85 47 __ STA T1 + 0 
16de : 8a __ __ TXA
16df : 65 14 __ ADC P7 ; (str + 1)
16e1 : 85 48 __ STA T1 + 1 
16e3 : a9 01 __ LDA #$01
16e5 : 85 4b __ STA T2 + 0 
16e7 : a6 14 __ LDX P7 ; (str + 1)
16e9 : 38 __ __ SEC
.l111:
16ea : a0 01 __ LDY #$01
16ec : b1 11 __ LDA (P4),y ; (si + 0)
16ee : e5 4b __ SBC T2 + 0 
16f0 : 85 4d __ STA T3 + 0 
16f2 : 8a __ __ TXA
16f3 : 69 ff __ ADC #$ff
16f5 : 85 4e __ STA T3 + 1 
16f7 : 88 __ __ DEY
16f8 : b1 47 __ LDA (T1 + 0),y 
16fa : a4 13 __ LDY P6 ; (str + 0)
16fc : 91 4d __ STA (T3 + 0),y 
16fe : a5 47 __ LDA T1 + 0 
1700 : d0 02 __ BNE $1704 ; (nformf.s114 + 0)
.s113:
1702 : c6 48 __ DEC T1 + 1 
.s114:
1704 : c6 47 __ DEC T1 + 0 
1706 : e6 4b __ INC T2 + 0 
1708 : a5 54 __ LDA T9 + 0 
170a : c5 4b __ CMP T2 + 0 
170c : b0 dc __ BCS $16ea ; (nformf.l111 + 0)
.s30:
170e : a9 00 __ LDA #$00
1710 : 85 4d __ STA T3 + 0 
1712 : 90 08 __ BCC $171c ; (nformf.l31 + 0)
.s33:
1714 : a9 20 __ LDA #$20
1716 : a4 4d __ LDY T3 + 0 
1718 : 91 13 __ STA (P6),y ; (str + 0)
171a : e6 4d __ INC T3 + 0 
.l31:
171c : a0 01 __ LDY #$01
171e : b1 11 __ LDA (P4),y ; (si + 0)
1720 : 38 __ __ SEC
1721 : e5 54 __ SBC T9 + 0 
1723 : 90 ef __ BCC $1714 ; (nformf.s33 + 0)
.s34:
1725 : c5 4d __ CMP T3 + 0 
1727 : 90 02 __ BCC $172b ; (nformf.s32 + 0)
.s112:
1729 : d0 e9 __ BNE $1714 ; (nformf.s33 + 0)
.s32:
172b : b1 11 __ LDA (P4),y ; (si + 0)
.s3:
172d : 85 1b __ STA ACCU + 0 
172f : a2 03 __ LDX #$03
1731 : bd eb 9f LDA $9feb,x ; (nformf@stack + 0)
1734 : 95 53 __ STA T7 + 0,x 
1736 : ca __ __ DEX
1737 : 10 f8 __ BPL $1731 ; (nformf.s3 + 4)
1739 : 60 __ __ RTS
.l36:
173a : 8a __ __ TXA
173b : a0 01 __ LDY #$01
173d : d1 11 __ CMP (P4),y ; (si + 0)
173f : b0 ea __ BCS $172b ; (nformf.s32 + 0)
.s37:
1741 : a8 __ __ TAY
1742 : a9 20 __ LDA #$20
1744 : 91 13 __ STA (P6),y ; (str + 0)
1746 : e8 __ __ INX
1747 : 90 f1 __ BCC $173a ; (nformf.l36 + 0)
.s53:
1749 : a5 51 __ LDA T5 + 0 
174b : c9 07 __ CMP #$07
174d : 90 14 __ BCC $1763 ; (nformf.s62 + 0)
.s54:
174f : ad 18 22 LDA $2218 ; (fround5[0] + 24)
1752 : 85 47 __ STA T1 + 0 
1754 : ad 19 22 LDA $2219 ; (fround5[0] + 25)
1757 : 85 48 __ STA T1 + 1 
1759 : ad 1a 22 LDA $221a ; (fround5[0] + 26)
175c : 85 49 __ STA T1 + 2 
175e : ad 1b 22 LDA $221b ; (fround5[0] + 27)
1761 : b0 15 __ BCS $1778 ; (nformf.s55 + 0)
.s62:
1763 : 0a __ __ ASL
1764 : 0a __ __ ASL
1765 : aa __ __ TAX
1766 : bd fc 21 LDA $21fc,x ; (hit_mine + 1)
1769 : 85 47 __ STA T1 + 0 
176b : bd fd 21 LDA $21fd,x ; (first_turn + 0)
176e : 85 48 __ STA T1 + 1 
1770 : bd fe 21 LDA $21fe,x ; (first_turn + 1)
1773 : 85 49 __ STA T1 + 2 
1775 : bd ff 21 LDA $21ff,x 
.s55:
1778 : 85 4a __ STA T1 + 3 
177a : a5 43 __ LDA T0 + 0 
177c : 85 1b __ STA ACCU + 0 
177e : a5 44 __ LDA T0 + 1 
1780 : 85 1c __ STA ACCU + 1 
1782 : a5 45 __ LDA T0 + 2 
1784 : 85 1d __ STA ACCU + 2 
1786 : a5 46 __ LDA T0 + 3 
1788 : 85 1e __ STA ACCU + 3 
178a : a2 47 __ LDX #$47
178c : 20 e5 1c JSR $1ce5 ; (freg + 4)
178f : 20 2c 1d JSR $1d2c ; (faddsub + 6)
1792 : a5 1c __ LDA ACCU + 1 
1794 : 85 16 __ STA P9 ; (f + 1)
1796 : a5 1d __ LDA ACCU + 2 
1798 : 85 17 __ STA P10 ; (f + 2)
179a : a6 1b __ LDX ACCU + 0 
179c : a5 1e __ LDA ACCU + 3 
179e : 85 18 __ STA P11 ; (f + 3)
17a0 : 10 03 __ BPL $17a5 ; (nformf.s57 + 0)
17a2 : 4c ac 15 JMP $15ac ; (nformf.s18 + 0)
.s57:
17a5 : c9 41 __ CMP #$41
17a7 : d0 0d __ BNE $17b6 ; (nformf.s61 + 0)
.s58:
17a9 : a5 17 __ LDA P10 ; (f + 2)
17ab : c9 20 __ CMP #$20
17ad : d0 07 __ BNE $17b6 ; (nformf.s61 + 0)
.s59:
17af : a5 16 __ LDA P9 ; (f + 1)
17b1 : d0 03 __ BNE $17b6 ; (nformf.s61 + 0)
.s60:
17b3 : 8a __ __ TXA
17b4 : f0 02 __ BEQ $17b8 ; (nformf.s56 + 0)
.s61:
17b6 : 90 ea __ BCC $17a2 ; (nformf.s55 + 42)
.s56:
17b8 : a9 00 __ LDA #$00
17ba : 85 03 __ STA WORK + 0 
17bc : 85 04 __ STA WORK + 1 
17be : a9 20 __ LDA #$20
17c0 : 85 05 __ STA WORK + 2 
17c2 : a9 41 __ LDA #$41
17c4 : 85 06 __ STA WORK + 3 
17c6 : 20 f5 1c JSR $1cf5 ; (freg + 20)
17c9 : 20 db 1e JSR $1edb ; (crt_fdiv + 0)
17cc : a5 1c __ LDA ACCU + 1 
17ce : 85 16 __ STA P9 ; (f + 1)
17d0 : a5 1d __ LDA ACCU + 2 
17d2 : 85 17 __ STA P10 ; (f + 2)
17d4 : a5 1e __ LDA ACCU + 3 
17d6 : 85 18 __ STA P11 ; (f + 3)
17d8 : a6 1b __ LDX ACCU + 0 
17da : e6 4f __ INC T4 + 0 
17dc : d0 c4 __ BNE $17a2 ; (nformf.s55 + 42)
.s117:
17de : e6 50 __ INC T4 + 1 
17e0 : 4c ac 15 JMP $15ac ; (nformf.s18 + 0)
.s102:
17e3 : 85 47 __ STA T1 + 0 
17e5 : 8a __ __ TXA
17e6 : 18 __ __ CLC
17e7 : 65 13 __ ADC P6 ; (str + 0)
17e9 : 85 43 __ STA T0 + 0 
17eb : a5 14 __ LDA P7 ; (str + 1)
17ed : 69 00 __ ADC #$00
17ef : 85 44 __ STA T0 + 1 
17f1 : a0 03 __ LDY #$03
17f3 : b1 11 __ LDA (P4),y ; (si + 0)
17f5 : 18 __ __ CLC
17f6 : 69 08 __ ADC #$08
17f8 : a0 00 __ LDY #$00
17fa : 91 43 __ STA (T0 + 0),y 
17fc : 18 __ __ CLC
17fd : a0 03 __ LDY #$03
17ff : b1 11 __ LDA (P4),y ; (si + 0)
1801 : 69 0d __ ADC #$0d
1803 : a0 01 __ LDY #$01
1805 : 91 43 __ STA (T0 + 0),y 
1807 : a0 03 __ LDY #$03
1809 : b1 11 __ LDA (P4),y ; (si + 0)
180b : 18 __ __ CLC
180c : 69 05 __ ADC #$05
180e : a4 47 __ LDY T1 + 0 
1810 : 91 13 __ STA (P6),y ; (str + 0)
1812 : 18 __ __ CLC
1813 : a5 54 __ LDA T9 + 0 
1815 : 69 03 __ ADC #$03
1817 : 85 54 __ STA T9 + 0 
1819 : 4c bc 16 JMP $16bc ; (nformf.s27 + 0)
.s104:
181c : 20 2d 18 JSR $182d ; (isinf.s4 + 0)
181f : a2 01 __ LDX #$01
1821 : 86 54 __ STX T9 + 0 
1823 : a8 __ __ TAY
1824 : d0 03 __ BNE $1829 ; (nformf.s105 + 0)
1826 : 4c 33 13 JMP $1333 ; (nformf.s7 + 0)
.s105:
1829 : a9 03 __ LDA #$03
182b : d0 b6 __ BNE $17e3 ; (nformf.s102 + 0)
--------------------------------------------------------------------
isinf: ; isinf(float)->bool
;  26, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64/oscar64/include/math.h"
.s4:
182d : 06 0f __ ASL P2 ; (f + 2)
182f : a5 10 __ LDA P3 ; (f + 3)
1831 : 2a __ __ ROL
1832 : c9 ff __ CMP #$ff
1834 : d0 03 __ BNE $1839 ; (isinf.s6 + 0)
.s5:
1836 : a9 01 __ LDA #$01
1838 : 60 __ __ RTS
.s6:
1839 : a9 00 __ LDA #$00
.s3:
183b : 60 __ __ RTS
--------------------------------------------------------------------
183c : __ __ __ BYT 3d 3d 3d 20 4d 49 4e 45 53 57 45 45 50 45 52 20 : === MINESWEEPER 
184c : __ __ __ BYT 43 36 34 20 3d 3d 3d 0a 00                      : C64 ===..
--------------------------------------------------------------------
1855 : __ __ __ BYT 4a 4f 59 53 54 49 43 4b 20 32 3a 20 4d 4f 56 45 : JOYSTICK 2: MOVE
1865 : __ __ __ BYT 20 2f 20 46 49 52 45 3d 52 45 56 45 41 4c 0a 00 :  / FIRE=REVEAL..
--------------------------------------------------------------------
1875 : __ __ __ BYT 4b 45 59 42 4f 41 52 44 3a 20 57 41 53 44 3d 4d : KEYBOARD: WASD=M
1885 : __ __ __ BYT 4f 56 45 20 2f 20 53 50 41 43 45 3d 52 45 56 45 : OVE / SPACE=REVE
1895 : __ __ __ BYT 41 4c 0a 00                                     : AL..
--------------------------------------------------------------------
1899 : __ __ __ BYT 20 20 20 20 20 20 20 20 20 20 46 3d 46 4c 41 47 :           F=FLAG
18a9 : __ __ __ BYT 20 2f 20 51 3d 51 55 49 54 0a 0a 00             :  / Q=QUIT...
--------------------------------------------------------------------
init_board: ; init_board()->void
;  32, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64Cprograms/minesweeper.c"
.s4:
18b5 : a2 00 __ LDX #$00
.l5:
18b7 : a9 00 __ LDA #$00
18b9 : 85 1b __ STA ACCU + 0 
18bb : 18 __ __ CLC
.l7:
18bc : 8a __ __ TXA
18bd : 65 1b __ ADC ACCU + 0 
18bf : a8 __ __ TAY
18c0 : b9 1e 22 LDA $221e,y ; (board[0][0].is_mine + 0)
18c3 : 29 80 __ AND #$80
18c5 : 99 1e 22 STA $221e,y ; (board[0][0].is_mine + 0)
18c8 : e6 1b __ INC ACCU + 0 
18ca : a5 1b __ LDA ACCU + 0 
18cc : c9 0a __ CMP #$0a
18ce : 90 ec __ BCC $18bc ; (init_board.l7 + 0)
.s6:
18d0 : 8a __ __ TXA
18d1 : 69 09 __ ADC #$09
18d3 : aa __ __ TAX
18d4 : e0 64 __ CPX #$64
18d6 : d0 df __ BNE $18b7 ; (init_board.l5 + 0)
.s3:
18d8 : 60 __ __ RTS
--------------------------------------------------------------------
draw_board: ; draw_board()->void
;  80, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64Cprograms/minesweeper.c"
.s4:
18d9 : a9 00 __ LDA #$00
18db : 85 0d __ STA P0 
18dd : a9 05 __ LDA #$05
18df : 85 0e __ STA P1 
18e1 : 20 a6 19 JSR $19a6 ; (gotoxy.s4 + 0)
18e4 : a9 00 __ LDA #$00
18e6 : 85 45 __ STA T1 + 0 
18e8 : 85 46 __ STA T1 + 1 
18ea : 85 47 __ STA T2 + 0 
18ec : ad f7 21 LDA $21f7 ; (cursor_x + 0)
18ef : 85 48 __ STA T3 + 0 
18f1 : ad f8 21 LDA $21f8 ; (cursor_x + 1)
18f4 : 85 49 __ STA T3 + 1 
.l5:
18f6 : a9 00 __ LDA #$00
18f8 : 85 4a __ STA T4 + 0 
18fa : 85 4b __ STA T4 + 1 
18fc : a5 49 __ LDA T3 + 1 
18fe : d0 1d __ BNE $191d ; (draw_board.l7 + 0)
.s25:
1900 : a5 4a __ LDA T4 + 0 
1902 : c5 48 __ CMP T3 + 0 
1904 : d0 17 __ BNE $191d ; (draw_board.l7 + 0)
.s22:
1906 : a5 46 __ LDA T1 + 1 
1908 : cd fa 21 CMP $21fa ; (cursor_y + 1)
190b : d0 10 __ BNE $191d ; (draw_board.l7 + 0)
.s24:
190d : a5 45 __ LDA T1 + 0 
190f : cd f9 21 CMP $21f9 ; (cursor_y + 0)
1912 : d0 09 __ BNE $191d ; (draw_board.l7 + 0)
.s23:
1914 : a9 12 __ LDA #$12
1916 : 85 43 __ STA T0 + 0 
1918 : a5 43 __ LDA T0 + 0 
191a : 20 d2 ff JSR $ffd2 
.l7:
191d : 18 __ __ CLC
191e : a5 47 __ LDA T2 + 0 
1920 : 65 4a __ ADC T4 + 0 
1922 : aa __ __ TAX
1923 : bd 1e 22 LDA $221e,x ; (board[0][0].is_mine + 0)
1926 : a8 __ __ TAY
1927 : 29 04 __ AND #$04
1929 : f0 04 __ BEQ $192f ; (draw_board.s8 + 0)
.s21:
192b : a9 46 __ LDA #$46
192d : d0 20 __ BNE $194f ; (draw_board.s26 + 0)
.s8:
192f : 98 __ __ TYA
1930 : 29 02 __ AND #$02
1932 : 4a __ __ LSR
1933 : d0 04 __ BNE $1939 ; (draw_board.s16 + 0)
.s9:
1935 : a9 23 __ LDA #$23
1937 : d0 16 __ BNE $194f ; (draw_board.s26 + 0)
.s16:
1939 : 98 __ __ TYA
193a : 4a __ __ LSR
193b : 90 04 __ BCC $1941 ; (draw_board.s17 + 0)
.s20:
193d : a9 2a __ LDA #$2a
193f : b0 0e __ BCS $194f ; (draw_board.s26 + 0)
.s17:
1941 : 98 __ __ TYA
1942 : 29 78 __ AND #$78
1944 : 4a __ __ LSR
1945 : 4a __ __ LSR
1946 : 4a __ __ LSR
1947 : d0 04 __ BNE $194d ; (draw_board.s19 + 0)
.s18:
1949 : a9 2e __ LDA #$2e
194b : d0 02 __ BNE $194f ; (draw_board.s26 + 0)
.s19:
194d : 09 30 __ ORA #$30
.s26:
194f : 20 fe 0f JSR $0ffe ; (putpch.s4 + 0)
1952 : a5 4b __ LDA T4 + 1 
1954 : cd f8 21 CMP $21f8 ; (cursor_x + 1)
1957 : d0 1e __ BNE $1977 ; (draw_board.s10 + 0)
.s15:
1959 : a5 4a __ LDA T4 + 0 
195b : cd f7 21 CMP $21f7 ; (cursor_x + 0)
195e : d0 17 __ BNE $1977 ; (draw_board.s10 + 0)
.s12:
1960 : a5 46 __ LDA T1 + 1 
1962 : cd fa 21 CMP $21fa ; (cursor_y + 1)
1965 : d0 10 __ BNE $1977 ; (draw_board.s10 + 0)
.s14:
1967 : a5 45 __ LDA T1 + 0 
1969 : cd f9 21 CMP $21f9 ; (cursor_y + 0)
196c : d0 09 __ BNE $1977 ; (draw_board.s10 + 0)
.s13:
196e : a9 92 __ LDA #$92
1970 : 85 43 __ STA T0 + 0 
1972 : a5 43 __ LDA T0 + 0 
1974 : 20 d2 ff JSR $ffd2 
.s10:
1977 : e6 4a __ INC T4 + 0 
1979 : a5 4a __ LDA T4 + 0 
197b : c9 0a __ CMP #$0a
197d : b0 0b __ BCS $198a ; (draw_board.s11 + 0)
.s6:
197f : a9 00 __ LDA #$00
1981 : 85 4b __ STA T4 + 1 
1983 : a5 49 __ LDA T3 + 1 
1985 : d0 96 __ BNE $191d ; (draw_board.l7 + 0)
1987 : 4c 00 19 JMP $1900 ; (draw_board.s25 + 0)
.s11:
198a : a9 0a __ LDA #$0a
198c : 20 fe 0f JSR $0ffe ; (putpch.s4 + 0)
198f : 18 __ __ CLC
1990 : a5 47 __ LDA T2 + 0 
1992 : 69 0a __ ADC #$0a
1994 : 85 47 __ STA T2 + 0 
1996 : e6 45 __ INC T1 + 0 
1998 : a5 45 __ LDA T1 + 0 
199a : c9 0a __ CMP #$0a
199c : a9 00 __ LDA #$00
199e : 85 46 __ STA T1 + 1 
19a0 : b0 03 __ BCS $19a5 ; (draw_board.s3 + 0)
19a2 : 4c f6 18 JMP $18f6 ; (draw_board.l5 + 0)
.s3:
19a5 : 60 __ __ RTS
--------------------------------------------------------------------
gotoxy: ; gotoxy(u8,u8)->void
;  93, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64/oscar64/include/conio.h"
.s4:
19a6 : a6 0e __ LDX P1 
19a8 : a4 0d __ LDY P0 
19aa : 18 __ __ CLC
19ab : 20 f0 ff JSR $fff0 
.s3:
19ae : 60 __ __ RTS
--------------------------------------------------------------------
19af : __ __ __ BYT 0a 2a 2a 2a 20 4b 41 42 4f 4f 4d 21 20 47 41 4d : .*** KABOOM! GAM
19bf : __ __ __ BYT 45 20 4f 56 45 52 20 2a 2a 2a 0a 00             : E OVER ***..
--------------------------------------------------------------------
check_win: ; check_win()->i16
; 146, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64Cprograms/minesweeper.c"
.s4:
19cb : a0 00 __ LDY #$00
.l5:
19cd : 84 1b __ STY ACCU + 0 
19cf : b9 eb 21 LDA $21eb,y ; (__multab10L + 0)
19d2 : 85 1c __ STA ACCU + 1 
19d4 : a9 00 __ LDA #$00
19d6 : aa __ __ TAX
19d7 : 18 __ __ CLC
.l6:
19d8 : 65 1c __ ADC ACCU + 1 
19da : a8 __ __ TAY
19db : b9 1e 22 LDA $221e,y ; (board[0][0].is_mine + 0)
19de : 4a __ __ LSR
19df : b0 08 __ BCS $19e9 ; (check_win.s9 + 0)
.s7:
19e1 : b9 1e 22 LDA $221e,y ; (board[0][0].is_mine + 0)
19e4 : 29 02 __ AND #$02
19e6 : 4a __ __ LSR
19e7 : f0 16 __ BEQ $19ff ; (check_win.s8 + 0)
.s9:
19e9 : e8 __ __ INX
19ea : 8a __ __ TXA
19eb : e0 0a __ CPX #$0a
19ed : 90 e9 __ BCC $19d8 ; (check_win.l6 + 0)
.s10:
19ef : a4 1b __ LDY ACCU + 0 
19f1 : c8 __ __ INY
19f2 : c0 0a __ CPY #$0a
19f4 : 90 d7 __ BCC $19cd ; (check_win.l5 + 0)
.s11:
19f6 : a9 01 __ LDA #$01
19f8 : 85 1b __ STA ACCU + 0 
19fa : a9 00 __ LDA #$00
.s3:
19fc : 85 1c __ STA ACCU + 1 
19fe : 60 __ __ RTS
.s8:
19ff : 85 1b __ STA ACCU + 0 
1a01 : 4c fc 19 JMP $19fc ; (check_win.s3 + 0)
--------------------------------------------------------------------
1a04 : __ __ __ BYT 0a 2a 2a 2a 20 59 4f 55 20 57 49 4e 21 20 2a 2a : .*** YOU WIN! **
1a14 : __ __ __ BYT 2a 0a 00                                        : *..
--------------------------------------------------------------------
kbhit: ; kbhit()->u8
;  79, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64/oscar64/include/conio.h"
.s4:
1a17 : a5 c6 __ LDA $c6 
1a19 : 85 1b __ STA ACCU + 0 
.s3:
1a1b : a5 1b __ LDA ACCU + 0 
1a1d : 60 __ __ RTS
--------------------------------------------------------------------
getpch: ; getpch()->u8
;  70, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64/oscar64/include/conio.h"
.s4:
1a1e : 20 cf ff JSR $ffcf 
1a21 : 85 1b __ STA ACCU + 0 
1a23 : a5 1b __ LDA ACCU + 0 
1a25 : 4c 28 1a JMP $1a28 ; (convch.s4 + 0)
--------------------------------------------------------------------
convch: ; convch(u8)->u8
; 242, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64/oscar64/include/conio.c"
.s4:
1a28 : a8 __ __ TAY
1a29 : ad f6 21 LDA $21f6 ; (giocharmap + 0)
1a2c : f0 27 __ BEQ $1a55 ; (convch.s5 + 0)
.s6:
1a2e : c0 0d __ CPY #$0d
1a30 : d0 03 __ BNE $1a35 ; (convch.s7 + 0)
.s16:
1a32 : a9 0a __ LDA #$0a
.s3:
1a34 : 60 __ __ RTS
.s7:
1a35 : c9 02 __ CMP #$02
1a37 : 90 1c __ BCC $1a55 ; (convch.s5 + 0)
.s8:
1a39 : 98 __ __ TYA
1a3a : c0 41 __ CPY #$41
1a3c : 90 17 __ BCC $1a55 ; (convch.s5 + 0)
.s9:
1a3e : c9 db __ CMP #$db
1a40 : b0 13 __ BCS $1a55 ; (convch.s5 + 0)
.s10:
1a42 : c9 c1 __ CMP #$c1
1a44 : 90 03 __ BCC $1a49 ; (convch.s11 + 0)
.s15:
1a46 : 49 a0 __ EOR #$a0
1a48 : a8 __ __ TAY
.s11:
1a49 : c9 7b __ CMP #$7b
1a4b : b0 08 __ BCS $1a55 ; (convch.s5 + 0)
.s12:
1a4d : c9 61 __ CMP #$61
1a4f : b0 06 __ BCS $1a57 ; (convch.s14 + 0)
.s13:
1a51 : c9 5b __ CMP #$5b
1a53 : 90 02 __ BCC $1a57 ; (convch.s14 + 0)
.s5:
1a55 : 98 __ __ TYA
1a56 : 60 __ __ RTS
.s14:
1a57 : 49 20 __ EOR #$20
1a59 : 60 __ __ RTS
--------------------------------------------------------------------
1a5a : __ __ __ BYT 0a 51 55 49 54 2e 0a 00                         : .QUIT...
--------------------------------------------------------------------
generate_mines: ; generate_mines(i16,i16)->void
;  43, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64Cprograms/minesweeper.c"
.s4:
1a62 : a9 00 __ LDA #$00
1a64 : 85 45 __ STA T1 + 0 
.l5:
1a66 : a5 45 __ LDA T1 + 0 
1a68 : c9 0c __ CMP #$0c
1a6a : b0 03 __ BCS $1a6f ; (generate_mines.s6 + 0)
1a6c : 4c fb 1a JMP $1afb ; (generate_mines.s22 + 0)
.s6:
1a6f : a2 00 __ LDX #$00
1a71 : 86 45 __ STX T1 + 0 
.l7:
1a73 : a9 00 __ LDA #$00
1a75 : 85 46 __ STA T2 + 0 
1a77 : 18 __ __ CLC
.l8:
1a78 : a5 45 __ LDA T1 + 0 
1a7a : 65 46 __ ADC T2 + 0 
1a7c : 85 48 __ STA T3 + 0 
1a7e : a8 __ __ TAY
1a7f : b9 1e 22 LDA $221e,y ; (board[0][0].is_mine + 0)
1a82 : 85 1e __ STA ACCU + 3 
1a84 : 29 01 __ AND #$01
1a86 : f0 14 __ BEQ $1a9c ; (generate_mines.s9 + 0)
.s15:
1a88 : e6 46 __ INC T2 + 0 
1a8a : a5 46 __ LDA T2 + 0 
1a8c : c9 0a __ CMP #$0a
1a8e : 90 e8 __ BCC $1a78 ; (generate_mines.l8 + 0)
.s16:
1a90 : a5 45 __ LDA T1 + 0 
1a92 : 69 09 __ ADC #$09
1a94 : 85 45 __ STA T1 + 0 
1a96 : e8 __ __ INX
1a97 : e0 0a __ CPX #$0a
1a99 : 90 d8 __ BCC $1a73 ; (generate_mines.l7 + 0)
.s3:
1a9b : 60 __ __ RTS
.s9:
1a9c : 85 49 __ STA T4 + 0 
1a9e : a9 ff __ LDA #$ff
1aa0 : 85 1b __ STA ACCU + 0 
.l10:
1aa2 : a9 ff __ LDA #$ff
1aa4 : 85 1c __ STA ACCU + 1 
1aa6 : d0 02 __ BNE $1aaa ; (generate_mines.l11 + 0)
.s31:
1aa8 : 84 1c __ STY ACCU + 1 
.l11:
1aaa : 18 __ __ CLC
1aab : a5 46 __ LDA T2 + 0 
1aad : 65 1c __ ADC ACCU + 1 
1aaf : c9 0a __ CMP #$0a
1ab1 : b0 18 __ BCS $1acb ; (generate_mines.s30 + 0)
.s19:
1ab3 : 85 1d __ STA ACCU + 2 
1ab5 : 8a __ __ TXA
1ab6 : 65 1b __ ADC ACCU + 0 
1ab8 : c9 0a __ CMP #$0a
1aba : b0 0f __ BCS $1acb ; (generate_mines.s30 + 0)
.s20:
1abc : a8 __ __ TAY
1abd : b9 eb 21 LDA $21eb,y ; (__multab10L + 0)
1ac0 : 65 1d __ ADC ACCU + 2 
1ac2 : a8 __ __ TAY
1ac3 : b9 1e 22 LDA $221e,y ; (board[0][0].is_mine + 0)
1ac6 : 4a __ __ LSR
1ac7 : 90 02 __ BCC $1acb ; (generate_mines.s30 + 0)
.s21:
1ac9 : e6 49 __ INC T4 + 0 
.s30:
1acb : a4 1c __ LDY ACCU + 1 
.l12:
1acd : c8 __ __ INY
1ace : 98 __ __ TYA
1acf : c0 02 __ CPY #$02
1ad1 : 90 1d __ BCC $1af0 ; (generate_mines.s17 + 0)
.s13:
1ad3 : e6 1b __ INC ACCU + 0 
1ad5 : a5 1b __ LDA ACCU + 0 
1ad7 : c9 02 __ CMP #$02
1ad9 : 90 c7 __ BCC $1aa2 ; (generate_mines.l10 + 0)
.s14:
1adb : a5 49 __ LDA T4 + 0 
1add : 29 0f __ AND #$0f
1adf : 0a __ __ ASL
1ae0 : 0a __ __ ASL
1ae1 : 0a __ __ ASL
1ae2 : 45 1e __ EOR ACCU + 3 
1ae4 : 29 78 __ AND #$78
1ae6 : 45 1e __ EOR ACCU + 3 
1ae8 : a4 48 __ LDY T3 + 0 
1aea : 99 1e 22 STA $221e,y ; (board[0][0].is_mine + 0)
1aed : 4c 88 1a JMP $1a88 ; (generate_mines.s15 + 0)
.s17:
1af0 : 09 00 __ ORA #$00
1af2 : d0 b4 __ BNE $1aa8 ; (generate_mines.s31 + 0)
.s18:
1af4 : a8 __ __ TAY
1af5 : a5 1b __ LDA ACCU + 0 
1af7 : f0 d4 __ BEQ $1acd ; (generate_mines.l12 + 0)
1af9 : d0 ad __ BNE $1aa8 ; (generate_mines.s31 + 0)
.s22:
1afb : 20 9a 1b JSR $1b9a ; (rand.s4 + 0)
1afe : a5 1b __ LDA ACCU + 0 
1b00 : 85 43 __ STA T0 + 0 
1b02 : a5 1c __ LDA ACCU + 1 
1b04 : 85 44 __ STA T0 + 1 
1b06 : 20 9a 1b JSR $1b9a ; (rand.s4 + 0)
1b09 : a5 1b __ LDA ACCU + 0 
1b0b : 85 46 __ STA T2 + 0 
1b0d : a5 1c __ LDA ACCU + 1 
1b0f : 85 47 __ STA T2 + 1 
1b11 : a5 43 __ LDA T0 + 0 
1b13 : 85 1b __ STA ACCU + 0 
1b15 : a5 44 __ LDA T0 + 1 
1b17 : 85 1c __ STA ACCU + 1 
1b19 : a9 0a __ LDA #$0a
1b1b : 85 03 __ STA WORK + 0 
1b1d : a9 00 __ LDA #$00
1b1f : 85 04 __ STA WORK + 1 
1b21 : 20 c3 1f JSR $1fc3 ; (divmod + 0)
1b24 : a5 05 __ LDA WORK + 2 
1b26 : 85 48 __ STA T3 + 0 
1b28 : 38 __ __ SEC
1b29 : e5 0f __ SBC P2 ; (first_x + 0)
1b2b : 85 0d __ STA P0 
1b2d : a5 06 __ LDA WORK + 3 
1b2f : e5 10 __ SBC P3 ; (first_x + 1)
1b31 : 85 0e __ STA P1 
1b33 : 20 c1 1b JSR $1bc1 ; (abs.s4 + 0)
1b36 : a5 1b __ LDA ACCU + 0 
1b38 : 85 49 __ STA T4 + 0 
1b3a : a5 1c __ LDA ACCU + 1 
1b3c : 85 4a __ STA T4 + 1 
1b3e : a5 46 __ LDA T2 + 0 
1b40 : 85 1b __ STA ACCU + 0 
1b42 : a5 47 __ LDA T2 + 1 
1b44 : 85 1c __ STA ACCU + 1 
1b46 : a9 0a __ LDA #$0a
1b48 : 85 03 __ STA WORK + 0 
1b4a : a9 00 __ LDA #$00
1b4c : 85 04 __ STA WORK + 1 
1b4e : 20 c3 1f JSR $1fc3 ; (divmod + 0)
1b51 : a5 05 __ LDA WORK + 2 
1b53 : 85 46 __ STA T2 + 0 
1b55 : 38 __ __ SEC
1b56 : e5 11 __ SBC P4 ; (first_y + 0)
1b58 : 85 0d __ STA P0 
1b5a : a5 06 __ LDA WORK + 3 
1b5c : e5 12 __ SBC P5 ; (first_y + 1)
1b5e : 85 0e __ STA P1 
1b60 : 20 c1 1b JSR $1bc1 ; (abs.s4 + 0)
1b63 : a5 4a __ LDA T4 + 1 
1b65 : 30 08 __ BMI $1b6f ; (generate_mines.s25 + 0)
.s29:
1b67 : d0 15 __ BNE $1b7e ; (generate_mines.s23 + 0)
.s28:
1b69 : a5 49 __ LDA T4 + 0 
1b6b : c9 02 __ CMP #$02
1b6d : b0 0f __ BCS $1b7e ; (generate_mines.s23 + 0)
.s25:
1b6f : a5 1c __ LDA ACCU + 1 
1b71 : 10 03 __ BPL $1b76 ; (generate_mines.s27 + 0)
1b73 : 4c 66 1a JMP $1a66 ; (generate_mines.l5 + 0)
.s27:
1b76 : d0 06 __ BNE $1b7e ; (generate_mines.s23 + 0)
.s26:
1b78 : a5 1b __ LDA ACCU + 0 
1b7a : c9 02 __ CMP #$02
1b7c : 90 f5 __ BCC $1b73 ; (generate_mines.s25 + 4)
.s23:
1b7e : a6 46 __ LDX T2 + 0 
1b80 : bd eb 21 LDA $21eb,x ; (__multab10L + 0)
1b83 : 18 __ __ CLC
1b84 : 65 48 __ ADC T3 + 0 
1b86 : aa __ __ TAX
1b87 : bd 1e 22 LDA $221e,x ; (board[0][0].is_mine + 0)
1b8a : 4a __ __ LSR
1b8b : b0 e6 __ BCS $1b73 ; (generate_mines.s25 + 4)
.s24:
1b8d : bd 1e 22 LDA $221e,x ; (board[0][0].is_mine + 0)
1b90 : 09 01 __ ORA #$01
1b92 : 9d 1e 22 STA $221e,x ; (board[0][0].is_mine + 0)
1b95 : e6 45 __ INC T1 + 0 
1b97 : 4c 66 1a JMP $1a66 ; (generate_mines.l5 + 0)
--------------------------------------------------------------------
rand: ; rand()->u16
;  68, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64/oscar64/include/stdlib.h"
.s4:
1b9a : ad 1d 22 LDA $221d ; (seed + 1)
1b9d : 4a __ __ LSR
1b9e : ad 1c 22 LDA $221c ; (seed + 0)
1ba1 : 6a __ __ ROR
1ba2 : aa __ __ TAX
1ba3 : a9 00 __ LDA #$00
1ba5 : 6a __ __ ROR
1ba6 : 4d 1c 22 EOR $221c ; (seed + 0)
1ba9 : 85 1b __ STA ACCU + 0 
1bab : 8a __ __ TXA
1bac : 4d 1d 22 EOR $221d ; (seed + 1)
1baf : 85 1c __ STA ACCU + 1 
1bb1 : 4a __ __ LSR
1bb2 : 45 1b __ EOR ACCU + 0 
1bb4 : 8d 1c 22 STA $221c ; (seed + 0)
1bb7 : 85 1b __ STA ACCU + 0 
1bb9 : 45 1c __ EOR ACCU + 1 
1bbb : 8d 1d 22 STA $221d ; (seed + 1)
1bbe : 85 1c __ STA ACCU + 1 
.s3:
1bc0 : 60 __ __ RTS
--------------------------------------------------------------------
abs: ; abs(i16)->i16
;  46, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64/oscar64/include/stdlib.h"
.s4:
1bc1 : 24 0e __ BIT P1 ; (n + 1)
1bc3 : 10 0d __ BPL $1bd2 ; (abs.s5 + 0)
.s6:
1bc5 : 38 __ __ SEC
1bc6 : a9 00 __ LDA #$00
1bc8 : e5 0d __ SBC P0 ; (n + 0)
1bca : 85 0d __ STA P0 ; (n + 0)
1bcc : a9 00 __ LDA #$00
1bce : e5 0e __ SBC P1 ; (n + 1)
1bd0 : 85 0e __ STA P1 ; (n + 1)
.s5:
1bd2 : a5 0d __ LDA P0 ; (n + 0)
1bd4 : 85 1b __ STA ACCU + 0 
1bd6 : a5 0e __ LDA P1 ; (n + 1)
1bd8 : 85 1c __ STA ACCU + 1 
.s3:
1bda : 60 __ __ RTS
--------------------------------------------------------------------
reveal_cell: ; reveal_cell(i16,i16)->i16
; 101, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64Cprograms/minesweeper.c"
.s4:
1bdb : a5 0d __ LDA P0 ; (start_x + 0)
1bdd : a4 0f __ LDY P2 ; (start_y + 0)
1bdf : 18 __ __ CLC
1be0 : 79 eb 21 ADC $21eb,y ; (__multab10L + 0)
1be3 : aa __ __ TAX
1be4 : bd 1e 22 LDA $221e,x ; (board[0][0].is_mine + 0)
1be7 : 85 43 __ STA T3 + 0 
1be9 : 29 04 __ AND #$04
1beb : f0 03 __ BEQ $1bf0 ; (reveal_cell.s5 + 0)
1bed : 4c d8 1c JMP $1cd8 ; (reveal_cell.s9 + 0)
.s5:
1bf0 : a5 43 __ LDA T3 + 0 
1bf2 : 29 02 __ AND #$02
1bf4 : d0 f7 __ BNE $1bed ; (reveal_cell.s4 + 18)
.s6:
1bf6 : a5 43 __ LDA T3 + 0 
1bf8 : 09 02 __ ORA #$02
1bfa : 9d 1e 22 STA $221e,x ; (board[0][0].is_mine + 0)
1bfd : 46 43 __ LSR T3 + 0 
1bff : 90 07 __ BCC $1c08 ; (reveal_cell.s7 + 0)
.s23:
1c01 : a9 00 __ LDA #$00
1c03 : 85 1b __ STA ACCU + 0 
.s3:
1c05 : 85 1c __ STA ACCU + 1 
1c07 : 60 __ __ RTS
.s7:
1c08 : 8c 64 9e STY $9e64 ; (queue_y[0] + 0)
1c0b : a5 0d __ LDA P0 ; (start_x + 0)
1c0d : 8d 2c 9f STA $9f2c ; (queue_x[0] + 0)
1c10 : a9 00 __ LDA #$00
1c12 : 8d 2d 9f STA $9f2d ; (queue_x[0] + 1)
1c15 : 8d 65 9e STA $9e65 ; (queue_y[0] + 1)
1c18 : 85 1b __ STA ACCU + 0 
1c1a : a9 01 __ LDA #$01
1c1c : 85 1d __ STA ACCU + 2 
.l8:
1c1e : a5 1b __ LDA ACCU + 0 
1c20 : c5 1d __ CMP ACCU + 2 
1c22 : b0 c9 __ BCS $1bed ; (reveal_cell.s4 + 18)
.s10:
1c24 : 0a __ __ ASL
1c25 : e6 1b __ INC ACCU + 0 
1c27 : aa __ __ TAX
1c28 : bc 64 9e LDY $9e64,x ; (queue_y[0] + 0)
1c2b : 84 43 __ STY T3 + 0 
1c2d : bd 2c 9f LDA $9f2c,x ; (queue_x[0] + 0)
1c30 : 85 1e __ STA ACCU + 3 
1c32 : 18 __ __ CLC
1c33 : 79 eb 21 ADC $21eb,y ; (__multab10L + 0)
1c36 : aa __ __ TAX
1c37 : bd 1e 22 LDA $221e,x ; (board[0][0].is_mine + 0)
1c3a : 29 78 __ AND #$78
1c3c : 0a __ __ ASL
1c3d : d0 df __ BNE $1c1e ; (reveal_cell.l8 + 0)
.s11:
1c3f : a9 ff __ LDA #$ff
1c41 : 85 44 __ STA T4 + 0 
.l12:
1c43 : 85 45 __ STA T4 + 1 
1c45 : a9 ff __ LDA #$ff
1c47 : 85 46 __ STA T5 + 0 
1c49 : 85 47 __ STA T5 + 1 
1c4b : d0 02 __ BNE $1c4f ; (reveal_cell.l13 + 0)
.s25:
1c4d : 84 46 __ STY T5 + 0 
.l13:
1c4f : 18 __ __ CLC
1c50 : a5 1e __ LDA ACCU + 3 
1c52 : 65 46 __ ADC T5 + 0 
1c54 : 85 48 __ STA T6 + 0 
1c56 : a5 47 __ LDA T5 + 1 
1c58 : 69 00 __ ADC #$00
1c5a : 85 49 __ STA T6 + 1 
1c5c : a5 48 __ LDA T6 + 0 
1c5e : c9 0a __ CMP #$0a
1c60 : b0 4b __ BCS $1cad ; (reveal_cell.s24 + 0)
.s18:
1c62 : a5 43 __ LDA T3 + 0 
1c64 : 65 44 __ ADC T4 + 0 
1c66 : a8 __ __ TAY
1c67 : a5 45 __ LDA T4 + 1 
1c69 : 69 00 __ ADC #$00
1c6b : c0 0a __ CPY #$0a
1c6d : b0 3e __ BCS $1cad ; (reveal_cell.s24 + 0)
.s19:
1c6f : 85 1c __ STA ACCU + 1 
1c71 : b9 eb 21 LDA $21eb,y ; (__multab10L + 0)
1c74 : 65 48 __ ADC T6 + 0 
1c76 : aa __ __ TAX
1c77 : bd 1e 22 LDA $221e,x ; (board[0][0].is_mine + 0)
1c7a : 29 02 __ AND #$02
1c7c : 4a __ __ LSR
1c7d : d0 2e __ BNE $1cad ; (reveal_cell.s24 + 0)
.s20:
1c7f : bd 1e 22 LDA $221e,x ; (board[0][0].is_mine + 0)
1c82 : 29 04 __ AND #$04
1c84 : 4a __ __ LSR
1c85 : 4a __ __ LSR
1c86 : d0 25 __ BNE $1cad ; (reveal_cell.s24 + 0)
.s21:
1c88 : bd 1e 22 LDA $221e,x ; (board[0][0].is_mine + 0)
1c8b : 09 02 __ ORA #$02
1c8d : 9d 1e 22 STA $221e,x ; (board[0][0].is_mine + 0)
1c90 : a5 1d __ LDA ACCU + 2 
1c92 : c9 64 __ CMP #$64
1c94 : b0 17 __ BCS $1cad ; (reveal_cell.s24 + 0)
.s22:
1c96 : 0a __ __ ASL
1c97 : aa __ __ TAX
1c98 : a5 48 __ LDA T6 + 0 
1c9a : 9d 2c 9f STA $9f2c,x ; (queue_x[0] + 0)
1c9d : a5 49 __ LDA T6 + 1 
1c9f : 9d 2d 9f STA $9f2d,x ; (queue_x[0] + 1)
1ca2 : 98 __ __ TYA
1ca3 : 9d 64 9e STA $9e64,x ; (queue_y[0] + 0)
1ca6 : a5 1c __ LDA ACCU + 1 
1ca8 : 9d 65 9e STA $9e65,x ; (queue_y[0] + 1)
1cab : e6 1d __ INC ACCU + 2 
.s24:
1cad : a9 00 __ LDA #$00
1caf : 85 47 __ STA T5 + 1 
1cb1 : a4 46 __ LDY T5 + 0 
1cb3 : a6 44 __ LDX T4 + 0 
.l14:
1cb5 : c8 __ __ INY
1cb6 : 98 __ __ TYA
1cb7 : c0 02 __ CPY #$02
1cb9 : 90 0f __ BCC $1cca ; (reveal_cell.s16 + 0)
.s15:
1cbb : e8 __ __ INX
1cbc : 86 44 __ STX T4 + 0 
1cbe : a9 00 __ LDA #$00
1cc0 : e0 02 __ CPX #$02
1cc2 : b0 03 __ BCS $1cc7 ; (reveal_cell.s15 + 12)
1cc4 : 4c 43 1c JMP $1c43 ; (reveal_cell.l12 + 0)
1cc7 : 4c 1e 1c JMP $1c1e ; (reveal_cell.l8 + 0)
.s16:
1cca : 09 00 __ ORA #$00
1ccc : f0 03 __ BEQ $1cd1 ; (reveal_cell.s17 + 0)
1cce : 4c 4d 1c JMP $1c4d ; (reveal_cell.s25 + 0)
.s17:
1cd1 : a8 __ __ TAY
1cd2 : 8a __ __ TXA
1cd3 : f0 e0 __ BEQ $1cb5 ; (reveal_cell.l14 + 0)
1cd5 : 4c 4d 1c JMP $1c4d ; (reveal_cell.s25 + 0)
.s9:
1cd8 : a9 01 __ LDA #$01
1cda : 85 1b __ STA ACCU + 0 
1cdc : a9 00 __ LDA #$00
1cde : 4c 05 1c JMP $1c05 ; (reveal_cell.s3 + 0)
--------------------------------------------------------------------
freg: ; freg
1ce1 : b1 19 __ LDA (IP + 0),y 
1ce3 : c8 __ __ INY
1ce4 : aa __ __ TAX
1ce5 : b5 00 __ LDA $00,x 
1ce7 : 85 03 __ STA WORK + 0 
1ce9 : b5 01 __ LDA $01,x 
1ceb : 85 04 __ STA WORK + 1 
1ced : b5 02 __ LDA $02,x 
1cef : 85 05 __ STA WORK + 2 
1cf1 : b5 03 __ LDA WORK + 0,x 
1cf3 : 85 06 __ STA WORK + 3 
1cf5 : a5 05 __ LDA WORK + 2 
1cf7 : 0a __ __ ASL
1cf8 : a5 06 __ LDA WORK + 3 
1cfa : 2a __ __ ROL
1cfb : 85 08 __ STA WORK + 5 
1cfd : f0 06 __ BEQ $1d05 ; (freg + 36)
1cff : a5 05 __ LDA WORK + 2 
1d01 : 09 80 __ ORA #$80
1d03 : 85 05 __ STA WORK + 2 
1d05 : a5 1d __ LDA ACCU + 2 
1d07 : 0a __ __ ASL
1d08 : a5 1e __ LDA ACCU + 3 
1d0a : 2a __ __ ROL
1d0b : 85 07 __ STA WORK + 4 
1d0d : f0 06 __ BEQ $1d15 ; (freg + 52)
1d0f : a5 1d __ LDA ACCU + 2 
1d11 : 09 80 __ ORA #$80
1d13 : 85 1d __ STA ACCU + 2 
1d15 : 60 __ __ RTS
1d16 : 06 1e __ ASL ACCU + 3 
1d18 : a5 07 __ LDA WORK + 4 
1d1a : 6a __ __ ROR
1d1b : 85 1e __ STA ACCU + 3 
1d1d : b0 06 __ BCS $1d25 ; (freg + 68)
1d1f : a5 1d __ LDA ACCU + 2 
1d21 : 29 7f __ AND #$7f
1d23 : 85 1d __ STA ACCU + 2 
1d25 : 60 __ __ RTS
--------------------------------------------------------------------
faddsub: ; faddsub
1d26 : a5 06 __ LDA WORK + 3 
1d28 : 49 80 __ EOR #$80
1d2a : 85 06 __ STA WORK + 3 
1d2c : a9 ff __ LDA #$ff
1d2e : c5 07 __ CMP WORK + 4 
1d30 : f0 04 __ BEQ $1d36 ; (faddsub + 16)
1d32 : c5 08 __ CMP WORK + 5 
1d34 : d0 11 __ BNE $1d47 ; (faddsub + 33)
1d36 : a5 1e __ LDA ACCU + 3 
1d38 : 09 7f __ ORA #$7f
1d3a : 85 1e __ STA ACCU + 3 
1d3c : a9 80 __ LDA #$80
1d3e : 85 1d __ STA ACCU + 2 
1d40 : a9 00 __ LDA #$00
1d42 : 85 1b __ STA ACCU + 0 
1d44 : 85 1c __ STA ACCU + 1 
1d46 : 60 __ __ RTS
1d47 : 38 __ __ SEC
1d48 : a5 07 __ LDA WORK + 4 
1d4a : e5 08 __ SBC WORK + 5 
1d4c : f0 38 __ BEQ $1d86 ; (faddsub + 96)
1d4e : aa __ __ TAX
1d4f : b0 25 __ BCS $1d76 ; (faddsub + 80)
1d51 : e0 e9 __ CPX #$e9
1d53 : b0 0e __ BCS $1d63 ; (faddsub + 61)
1d55 : a5 08 __ LDA WORK + 5 
1d57 : 85 07 __ STA WORK + 4 
1d59 : a9 00 __ LDA #$00
1d5b : 85 1b __ STA ACCU + 0 
1d5d : 85 1c __ STA ACCU + 1 
1d5f : 85 1d __ STA ACCU + 2 
1d61 : f0 23 __ BEQ $1d86 ; (faddsub + 96)
1d63 : a5 1d __ LDA ACCU + 2 
1d65 : 4a __ __ LSR
1d66 : 66 1c __ ROR ACCU + 1 
1d68 : 66 1b __ ROR ACCU + 0 
1d6a : e8 __ __ INX
1d6b : d0 f8 __ BNE $1d65 ; (faddsub + 63)
1d6d : 85 1d __ STA ACCU + 2 
1d6f : a5 08 __ LDA WORK + 5 
1d71 : 85 07 __ STA WORK + 4 
1d73 : 4c 86 1d JMP $1d86 ; (faddsub + 96)
1d76 : e0 18 __ CPX #$18
1d78 : b0 33 __ BCS $1dad ; (faddsub + 135)
1d7a : a5 05 __ LDA WORK + 2 
1d7c : 4a __ __ LSR
1d7d : 66 04 __ ROR WORK + 1 
1d7f : 66 03 __ ROR WORK + 0 
1d81 : ca __ __ DEX
1d82 : d0 f8 __ BNE $1d7c ; (faddsub + 86)
1d84 : 85 05 __ STA WORK + 2 
1d86 : a5 1e __ LDA ACCU + 3 
1d88 : 29 80 __ AND #$80
1d8a : 85 1e __ STA ACCU + 3 
1d8c : 45 06 __ EOR WORK + 3 
1d8e : 30 31 __ BMI $1dc1 ; (faddsub + 155)
1d90 : 18 __ __ CLC
1d91 : a5 1b __ LDA ACCU + 0 
1d93 : 65 03 __ ADC WORK + 0 
1d95 : 85 1b __ STA ACCU + 0 
1d97 : a5 1c __ LDA ACCU + 1 
1d99 : 65 04 __ ADC WORK + 1 
1d9b : 85 1c __ STA ACCU + 1 
1d9d : a5 1d __ LDA ACCU + 2 
1d9f : 65 05 __ ADC WORK + 2 
1da1 : 85 1d __ STA ACCU + 2 
1da3 : 90 08 __ BCC $1dad ; (faddsub + 135)
1da5 : 66 1d __ ROR ACCU + 2 
1da7 : 66 1c __ ROR ACCU + 1 
1da9 : 66 1b __ ROR ACCU + 0 
1dab : e6 07 __ INC WORK + 4 
1dad : a5 07 __ LDA WORK + 4 
1daf : c9 ff __ CMP #$ff
1db1 : f0 83 __ BEQ $1d36 ; (faddsub + 16)
1db3 : 4a __ __ LSR
1db4 : 05 1e __ ORA ACCU + 3 
1db6 : 85 1e __ STA ACCU + 3 
1db8 : b0 06 __ BCS $1dc0 ; (faddsub + 154)
1dba : a5 1d __ LDA ACCU + 2 
1dbc : 29 7f __ AND #$7f
1dbe : 85 1d __ STA ACCU + 2 
1dc0 : 60 __ __ RTS
1dc1 : 38 __ __ SEC
1dc2 : a5 1b __ LDA ACCU + 0 
1dc4 : e5 03 __ SBC WORK + 0 
1dc6 : 85 1b __ STA ACCU + 0 
1dc8 : a5 1c __ LDA ACCU + 1 
1dca : e5 04 __ SBC WORK + 1 
1dcc : 85 1c __ STA ACCU + 1 
1dce : a5 1d __ LDA ACCU + 2 
1dd0 : e5 05 __ SBC WORK + 2 
1dd2 : 85 1d __ STA ACCU + 2 
1dd4 : b0 19 __ BCS $1def ; (faddsub + 201)
1dd6 : 38 __ __ SEC
1dd7 : a9 00 __ LDA #$00
1dd9 : e5 1b __ SBC ACCU + 0 
1ddb : 85 1b __ STA ACCU + 0 
1ddd : a9 00 __ LDA #$00
1ddf : e5 1c __ SBC ACCU + 1 
1de1 : 85 1c __ STA ACCU + 1 
1de3 : a9 00 __ LDA #$00
1de5 : e5 1d __ SBC ACCU + 2 
1de7 : 85 1d __ STA ACCU + 2 
1de9 : a5 1e __ LDA ACCU + 3 
1deb : 49 80 __ EOR #$80
1ded : 85 1e __ STA ACCU + 3 
1def : a5 1d __ LDA ACCU + 2 
1df1 : 30 ba __ BMI $1dad ; (faddsub + 135)
1df3 : 05 1c __ ORA ACCU + 1 
1df5 : 05 1b __ ORA ACCU + 0 
1df7 : f0 0f __ BEQ $1e08 ; (faddsub + 226)
1df9 : c6 07 __ DEC WORK + 4 
1dfb : f0 0b __ BEQ $1e08 ; (faddsub + 226)
1dfd : 06 1b __ ASL ACCU + 0 
1dff : 26 1c __ ROL ACCU + 1 
1e01 : 26 1d __ ROL ACCU + 2 
1e03 : 10 f4 __ BPL $1df9 ; (faddsub + 211)
1e05 : 4c ad 1d JMP $1dad ; (faddsub + 135)
1e08 : a9 00 __ LDA #$00
1e0a : 85 1b __ STA ACCU + 0 
1e0c : 85 1c __ STA ACCU + 1 
1e0e : 85 1d __ STA ACCU + 2 
1e10 : 85 1e __ STA ACCU + 3 
1e12 : 60 __ __ RTS
--------------------------------------------------------------------
crt_fmul: ; crt_fmul
1e13 : a5 1b __ LDA ACCU + 0 
1e15 : 05 1c __ ORA ACCU + 1 
1e17 : 05 1d __ ORA ACCU + 2 
1e19 : f0 0e __ BEQ $1e29 ; (crt_fmul + 22)
1e1b : a5 03 __ LDA WORK + 0 
1e1d : 05 04 __ ORA WORK + 1 
1e1f : 05 05 __ ORA WORK + 2 
1e21 : d0 09 __ BNE $1e2c ; (crt_fmul + 25)
1e23 : 85 1b __ STA ACCU + 0 
1e25 : 85 1c __ STA ACCU + 1 
1e27 : 85 1d __ STA ACCU + 2 
1e29 : 85 1e __ STA ACCU + 3 
1e2b : 60 __ __ RTS
1e2c : a5 1e __ LDA ACCU + 3 
1e2e : 45 06 __ EOR WORK + 3 
1e30 : 29 80 __ AND #$80
1e32 : 85 1e __ STA ACCU + 3 
1e34 : a9 ff __ LDA #$ff
1e36 : c5 07 __ CMP WORK + 4 
1e38 : f0 42 __ BEQ $1e7c ; (crt_fmul + 105)
1e3a : c5 08 __ CMP WORK + 5 
1e3c : f0 3e __ BEQ $1e7c ; (crt_fmul + 105)
1e3e : a9 00 __ LDA #$00
1e40 : 85 09 __ STA WORK + 6 
1e42 : 85 0a __ STA WORK + 7 
1e44 : 85 0b __ STA WORK + 8 
1e46 : a4 1b __ LDY ACCU + 0 
1e48 : a5 03 __ LDA WORK + 0 
1e4a : d0 06 __ BNE $1e52 ; (crt_fmul + 63)
1e4c : a5 04 __ LDA WORK + 1 
1e4e : f0 0a __ BEQ $1e5a ; (crt_fmul + 71)
1e50 : d0 05 __ BNE $1e57 ; (crt_fmul + 68)
1e52 : 20 ad 1e JSR $1ead ; (crt_fmul8 + 0)
1e55 : a5 04 __ LDA WORK + 1 
1e57 : 20 ad 1e JSR $1ead ; (crt_fmul8 + 0)
1e5a : a5 05 __ LDA WORK + 2 
1e5c : 20 ad 1e JSR $1ead ; (crt_fmul8 + 0)
1e5f : 38 __ __ SEC
1e60 : a5 0b __ LDA WORK + 8 
1e62 : 30 06 __ BMI $1e6a ; (crt_fmul + 87)
1e64 : 06 09 __ ASL WORK + 6 
1e66 : 26 0a __ ROL WORK + 7 
1e68 : 2a __ __ ROL
1e69 : 18 __ __ CLC
1e6a : 29 7f __ AND #$7f
1e6c : 85 0b __ STA WORK + 8 
1e6e : a5 07 __ LDA WORK + 4 
1e70 : 65 08 __ ADC WORK + 5 
1e72 : 90 19 __ BCC $1e8d ; (crt_fmul + 122)
1e74 : e9 7f __ SBC #$7f
1e76 : b0 04 __ BCS $1e7c ; (crt_fmul + 105)
1e78 : c9 ff __ CMP #$ff
1e7a : d0 15 __ BNE $1e91 ; (crt_fmul + 126)
1e7c : a5 1e __ LDA ACCU + 3 
1e7e : 09 7f __ ORA #$7f
1e80 : 85 1e __ STA ACCU + 3 
1e82 : a9 80 __ LDA #$80
1e84 : 85 1d __ STA ACCU + 2 
1e86 : a9 00 __ LDA #$00
1e88 : 85 1b __ STA ACCU + 0 
1e8a : 85 1c __ STA ACCU + 1 
1e8c : 60 __ __ RTS
1e8d : e9 7e __ SBC #$7e
1e8f : 90 15 __ BCC $1ea6 ; (crt_fmul + 147)
1e91 : 4a __ __ LSR
1e92 : 05 1e __ ORA ACCU + 3 
1e94 : 85 1e __ STA ACCU + 3 
1e96 : a9 00 __ LDA #$00
1e98 : 6a __ __ ROR
1e99 : 05 0b __ ORA WORK + 8 
1e9b : 85 1d __ STA ACCU + 2 
1e9d : a5 0a __ LDA WORK + 7 
1e9f : 85 1c __ STA ACCU + 1 
1ea1 : a5 09 __ LDA WORK + 6 
1ea3 : 85 1b __ STA ACCU + 0 
1ea5 : 60 __ __ RTS
1ea6 : a9 00 __ LDA #$00
1ea8 : 85 1e __ STA ACCU + 3 
1eaa : f0 d8 __ BEQ $1e84 ; (crt_fmul + 113)
1eac : 60 __ __ RTS
--------------------------------------------------------------------
crt_fmul8: ; crt_fmul8
1ead : 38 __ __ SEC
1eae : 6a __ __ ROR
1eaf : 90 1e __ BCC $1ecf ; (crt_fmul8 + 34)
1eb1 : aa __ __ TAX
1eb2 : 18 __ __ CLC
1eb3 : 98 __ __ TYA
1eb4 : 65 09 __ ADC WORK + 6 
1eb6 : 85 09 __ STA WORK + 6 
1eb8 : a5 0a __ LDA WORK + 7 
1eba : 65 1c __ ADC ACCU + 1 
1ebc : 85 0a __ STA WORK + 7 
1ebe : a5 0b __ LDA WORK + 8 
1ec0 : 65 1d __ ADC ACCU + 2 
1ec2 : 6a __ __ ROR
1ec3 : 85 0b __ STA WORK + 8 
1ec5 : 8a __ __ TXA
1ec6 : 66 0a __ ROR WORK + 7 
1ec8 : 66 09 __ ROR WORK + 6 
1eca : 4a __ __ LSR
1ecb : f0 0d __ BEQ $1eda ; (crt_fmul8 + 45)
1ecd : b0 e2 __ BCS $1eb1 ; (crt_fmul8 + 4)
1ecf : 66 0b __ ROR WORK + 8 
1ed1 : 66 0a __ ROR WORK + 7 
1ed3 : 66 09 __ ROR WORK + 6 
1ed5 : 4a __ __ LSR
1ed6 : 90 f7 __ BCC $1ecf ; (crt_fmul8 + 34)
1ed8 : d0 d7 __ BNE $1eb1 ; (crt_fmul8 + 4)
1eda : 60 __ __ RTS
--------------------------------------------------------------------
crt_fdiv: ; crt_fdiv
1edb : a5 1b __ LDA ACCU + 0 
1edd : 05 1c __ ORA ACCU + 1 
1edf : 05 1d __ ORA ACCU + 2 
1ee1 : d0 03 __ BNE $1ee6 ; (crt_fdiv + 11)
1ee3 : 85 1e __ STA ACCU + 3 
1ee5 : 60 __ __ RTS
1ee6 : a5 1e __ LDA ACCU + 3 
1ee8 : 45 06 __ EOR WORK + 3 
1eea : 29 80 __ AND #$80
1eec : 85 1e __ STA ACCU + 3 
1eee : a5 08 __ LDA WORK + 5 
1ef0 : f0 62 __ BEQ $1f54 ; (crt_fdiv + 121)
1ef2 : a5 07 __ LDA WORK + 4 
1ef4 : c9 ff __ CMP #$ff
1ef6 : f0 5c __ BEQ $1f54 ; (crt_fdiv + 121)
1ef8 : a9 00 __ LDA #$00
1efa : 85 09 __ STA WORK + 6 
1efc : 85 0a __ STA WORK + 7 
1efe : 85 0b __ STA WORK + 8 
1f00 : a2 18 __ LDX #$18
1f02 : a5 1b __ LDA ACCU + 0 
1f04 : c5 03 __ CMP WORK + 0 
1f06 : a5 1c __ LDA ACCU + 1 
1f08 : e5 04 __ SBC WORK + 1 
1f0a : a5 1d __ LDA ACCU + 2 
1f0c : e5 05 __ SBC WORK + 2 
1f0e : 90 13 __ BCC $1f23 ; (crt_fdiv + 72)
1f10 : a5 1b __ LDA ACCU + 0 
1f12 : e5 03 __ SBC WORK + 0 
1f14 : 85 1b __ STA ACCU + 0 
1f16 : a5 1c __ LDA ACCU + 1 
1f18 : e5 04 __ SBC WORK + 1 
1f1a : 85 1c __ STA ACCU + 1 
1f1c : a5 1d __ LDA ACCU + 2 
1f1e : e5 05 __ SBC WORK + 2 
1f20 : 85 1d __ STA ACCU + 2 
1f22 : 38 __ __ SEC
1f23 : 26 09 __ ROL WORK + 6 
1f25 : 26 0a __ ROL WORK + 7 
1f27 : 26 0b __ ROL WORK + 8 
1f29 : ca __ __ DEX
1f2a : f0 0a __ BEQ $1f36 ; (crt_fdiv + 91)
1f2c : 06 1b __ ASL ACCU + 0 
1f2e : 26 1c __ ROL ACCU + 1 
1f30 : 26 1d __ ROL ACCU + 2 
1f32 : b0 dc __ BCS $1f10 ; (crt_fdiv + 53)
1f34 : 90 cc __ BCC $1f02 ; (crt_fdiv + 39)
1f36 : 38 __ __ SEC
1f37 : a5 0b __ LDA WORK + 8 
1f39 : 30 06 __ BMI $1f41 ; (crt_fdiv + 102)
1f3b : 06 09 __ ASL WORK + 6 
1f3d : 26 0a __ ROL WORK + 7 
1f3f : 2a __ __ ROL
1f40 : 18 __ __ CLC
1f41 : 29 7f __ AND #$7f
1f43 : 85 0b __ STA WORK + 8 
1f45 : a5 07 __ LDA WORK + 4 
1f47 : e5 08 __ SBC WORK + 5 
1f49 : 90 1a __ BCC $1f65 ; (crt_fdiv + 138)
1f4b : 18 __ __ CLC
1f4c : 69 7f __ ADC #$7f
1f4e : b0 04 __ BCS $1f54 ; (crt_fdiv + 121)
1f50 : c9 ff __ CMP #$ff
1f52 : d0 15 __ BNE $1f69 ; (crt_fdiv + 142)
1f54 : a5 1e __ LDA ACCU + 3 
1f56 : 09 7f __ ORA #$7f
1f58 : 85 1e __ STA ACCU + 3 
1f5a : a9 80 __ LDA #$80
1f5c : 85 1d __ STA ACCU + 2 
1f5e : a9 00 __ LDA #$00
1f60 : 85 1c __ STA ACCU + 1 
1f62 : 85 1b __ STA ACCU + 0 
1f64 : 60 __ __ RTS
1f65 : 69 7f __ ADC #$7f
1f67 : 90 15 __ BCC $1f7e ; (crt_fdiv + 163)
1f69 : 4a __ __ LSR
1f6a : 05 1e __ ORA ACCU + 3 
1f6c : 85 1e __ STA ACCU + 3 
1f6e : a9 00 __ LDA #$00
1f70 : 6a __ __ ROR
1f71 : 05 0b __ ORA WORK + 8 
1f73 : 85 1d __ STA ACCU + 2 
1f75 : a5 0a __ LDA WORK + 7 
1f77 : 85 1c __ STA ACCU + 1 
1f79 : a5 09 __ LDA WORK + 6 
1f7b : 85 1b __ STA ACCU + 0 
1f7d : 60 __ __ RTS
1f7e : a9 00 __ LDA #$00
1f80 : 85 1e __ STA ACCU + 3 
1f82 : 85 1d __ STA ACCU + 2 
1f84 : 85 1c __ STA ACCU + 1 
1f86 : 85 1b __ STA ACCU + 0 
1f88 : 60 __ __ RTS
--------------------------------------------------------------------
divs16: ; divs16
1f89 : 24 1c __ BIT ACCU + 1 
1f8b : 10 0d __ BPL $1f9a ; (divs16 + 17)
1f8d : 20 a7 1f JSR $1fa7 ; (negaccu + 0)
1f90 : 24 04 __ BIT WORK + 1 
1f92 : 10 0d __ BPL $1fa1 ; (divs16 + 24)
1f94 : 20 b5 1f JSR $1fb5 ; (negtmp + 0)
1f97 : 4c c3 1f JMP $1fc3 ; (divmod + 0)
1f9a : 24 04 __ BIT WORK + 1 
1f9c : 10 f9 __ BPL $1f97 ; (divs16 + 14)
1f9e : 20 b5 1f JSR $1fb5 ; (negtmp + 0)
1fa1 : 20 c3 1f JSR $1fc3 ; (divmod + 0)
1fa4 : 4c a7 1f JMP $1fa7 ; (negaccu + 0)
--------------------------------------------------------------------
negaccu: ; negaccu
1fa7 : 38 __ __ SEC
1fa8 : a9 00 __ LDA #$00
1faa : e5 1b __ SBC ACCU + 0 
1fac : 85 1b __ STA ACCU + 0 
1fae : a9 00 __ LDA #$00
1fb0 : e5 1c __ SBC ACCU + 1 
1fb2 : 85 1c __ STA ACCU + 1 
1fb4 : 60 __ __ RTS
--------------------------------------------------------------------
negtmp: ; negtmp
1fb5 : 38 __ __ SEC
1fb6 : a9 00 __ LDA #$00
1fb8 : e5 03 __ SBC WORK + 0 
1fba : 85 03 __ STA WORK + 0 
1fbc : a9 00 __ LDA #$00
1fbe : e5 04 __ SBC WORK + 1 
1fc0 : 85 04 __ STA WORK + 1 
1fc2 : 60 __ __ RTS
--------------------------------------------------------------------
divmod: ; divmod
1fc3 : a5 1c __ LDA ACCU + 1 
1fc5 : d0 31 __ BNE $1ff8 ; (divmod + 53)
1fc7 : a5 04 __ LDA WORK + 1 
1fc9 : d0 1e __ BNE $1fe9 ; (divmod + 38)
1fcb : 85 06 __ STA WORK + 3 
1fcd : a2 04 __ LDX #$04
1fcf : 06 1b __ ASL ACCU + 0 
1fd1 : 2a __ __ ROL
1fd2 : c5 03 __ CMP WORK + 0 
1fd4 : 90 02 __ BCC $1fd8 ; (divmod + 21)
1fd6 : e5 03 __ SBC WORK + 0 
1fd8 : 26 1b __ ROL ACCU + 0 
1fda : 2a __ __ ROL
1fdb : c5 03 __ CMP WORK + 0 
1fdd : 90 02 __ BCC $1fe1 ; (divmod + 30)
1fdf : e5 03 __ SBC WORK + 0 
1fe1 : 26 1b __ ROL ACCU + 0 
1fe3 : ca __ __ DEX
1fe4 : d0 eb __ BNE $1fd1 ; (divmod + 14)
1fe6 : 85 05 __ STA WORK + 2 
1fe8 : 60 __ __ RTS
1fe9 : a5 1b __ LDA ACCU + 0 
1feb : 85 05 __ STA WORK + 2 
1fed : a5 1c __ LDA ACCU + 1 
1fef : 85 06 __ STA WORK + 3 
1ff1 : a9 00 __ LDA #$00
1ff3 : 85 1b __ STA ACCU + 0 
1ff5 : 85 1c __ STA ACCU + 1 
1ff7 : 60 __ __ RTS
1ff8 : a5 04 __ LDA WORK + 1 
1ffa : d0 1f __ BNE $201b ; (divmod + 88)
1ffc : a5 03 __ LDA WORK + 0 
1ffe : 30 1b __ BMI $201b ; (divmod + 88)
2000 : a9 00 __ LDA #$00
2002 : 85 06 __ STA WORK + 3 
2004 : a2 10 __ LDX #$10
2006 : 06 1b __ ASL ACCU + 0 
2008 : 26 1c __ ROL ACCU + 1 
200a : 2a __ __ ROL
200b : c5 03 __ CMP WORK + 0 
200d : 90 02 __ BCC $2011 ; (divmod + 78)
200f : e5 03 __ SBC WORK + 0 
2011 : 26 1b __ ROL ACCU + 0 
2013 : 26 1c __ ROL ACCU + 1 
2015 : ca __ __ DEX
2016 : d0 f2 __ BNE $200a ; (divmod + 71)
2018 : 85 05 __ STA WORK + 2 
201a : 60 __ __ RTS
201b : a9 00 __ LDA #$00
201d : 85 05 __ STA WORK + 2 
201f : 85 06 __ STA WORK + 3 
2021 : a0 10 __ LDY #$10
2023 : 18 __ __ CLC
2024 : 26 1b __ ROL ACCU + 0 
2026 : 26 1c __ ROL ACCU + 1 
2028 : 26 05 __ ROL WORK + 2 
202a : 26 06 __ ROL WORK + 3 
202c : 38 __ __ SEC
202d : a5 05 __ LDA WORK + 2 
202f : e5 03 __ SBC WORK + 0 
2031 : aa __ __ TAX
2032 : a5 06 __ LDA WORK + 3 
2034 : e5 04 __ SBC WORK + 1 
2036 : 90 04 __ BCC $203c ; (divmod + 121)
2038 : 86 05 __ STX WORK + 2 
203a : 85 06 __ STA WORK + 3 
203c : 88 __ __ DEY
203d : d0 e5 __ BNE $2024 ; (divmod + 97)
203f : 26 1b __ ROL ACCU + 0 
2041 : 26 1c __ ROL ACCU + 1 
2043 : 60 __ __ RTS
--------------------------------------------------------------------
mods16: ; mods16
2044 : 24 1c __ BIT ACCU + 1 
2046 : 10 10 __ BPL $2058 ; (mods16 + 20)
2048 : 20 a7 1f JSR $1fa7 ; (negaccu + 0)
204b : 24 04 __ BIT WORK + 1 
204d : 10 03 __ BPL $2052 ; (mods16 + 14)
204f : 20 b5 1f JSR $1fb5 ; (negtmp + 0)
2052 : 20 c3 1f JSR $1fc3 ; (divmod + 0)
2055 : 4c 63 20 JMP $2063 ; (negtmpb + 0)
2058 : 24 04 __ BIT WORK + 1 
205a : 10 03 __ BPL $205f ; (mods16 + 27)
205c : 20 b5 1f JSR $1fb5 ; (negtmp + 0)
205f : 4c c3 1f JMP $1fc3 ; (divmod + 0)
2062 : 60 __ __ RTS
--------------------------------------------------------------------
negtmpb: ; negtmpb
2063 : 38 __ __ SEC
2064 : a9 00 __ LDA #$00
2066 : e5 05 __ SBC WORK + 2 
2068 : 85 05 __ STA WORK + 2 
206a : a9 00 __ LDA #$00
206c : e5 06 __ SBC WORK + 3 
206e : 85 06 __ STA WORK + 3 
2070 : 60 __ __ RTS
--------------------------------------------------------------------
f32_to_i16: ; f32_to_i16
2071 : 20 05 1d JSR $1d05 ; (freg + 36)
2074 : a5 07 __ LDA WORK + 4 
2076 : c9 7f __ CMP #$7f
2078 : b0 07 __ BCS $2081 ; (f32_to_i16 + 16)
207a : a9 00 __ LDA #$00
207c : 85 1b __ STA ACCU + 0 
207e : 85 1c __ STA ACCU + 1 
2080 : 60 __ __ RTS
2081 : e9 8e __ SBC #$8e
2083 : 90 16 __ BCC $209b ; (f32_to_i16 + 42)
2085 : 24 1e __ BIT ACCU + 3 
2087 : 30 09 __ BMI $2092 ; (f32_to_i16 + 33)
2089 : a9 ff __ LDA #$ff
208b : 85 1b __ STA ACCU + 0 
208d : a9 7f __ LDA #$7f
208f : 85 1c __ STA ACCU + 1 
2091 : 60 __ __ RTS
2092 : a9 00 __ LDA #$00
2094 : 85 1b __ STA ACCU + 0 
2096 : a9 80 __ LDA #$80
2098 : 85 1c __ STA ACCU + 1 
209a : 60 __ __ RTS
209b : aa __ __ TAX
209c : a5 1c __ LDA ACCU + 1 
209e : 46 1d __ LSR ACCU + 2 
20a0 : 6a __ __ ROR
20a1 : e8 __ __ INX
20a2 : d0 fa __ BNE $209e ; (f32_to_i16 + 45)
20a4 : 24 1e __ BIT ACCU + 3 
20a6 : 10 0e __ BPL $20b6 ; (f32_to_i16 + 69)
20a8 : 38 __ __ SEC
20a9 : 49 ff __ EOR #$ff
20ab : 69 00 __ ADC #$00
20ad : 85 1b __ STA ACCU + 0 
20af : a9 00 __ LDA #$00
20b1 : e5 1d __ SBC ACCU + 2 
20b3 : 85 1c __ STA ACCU + 1 
20b5 : 60 __ __ RTS
20b6 : 85 1b __ STA ACCU + 0 
20b8 : a5 1d __ LDA ACCU + 2 
20ba : 85 1c __ STA ACCU + 1 
20bc : 60 __ __ RTS
--------------------------------------------------------------------
sint16_to_float: ; sint16_to_float
20bd : 24 1c __ BIT ACCU + 1 
20bf : 30 03 __ BMI $20c4 ; (sint16_to_float + 7)
20c1 : 4c db 20 JMP $20db ; (uint16_to_float + 0)
20c4 : 38 __ __ SEC
20c5 : a9 00 __ LDA #$00
20c7 : e5 1b __ SBC ACCU + 0 
20c9 : 85 1b __ STA ACCU + 0 
20cb : a9 00 __ LDA #$00
20cd : e5 1c __ SBC ACCU + 1 
20cf : 85 1c __ STA ACCU + 1 
20d1 : 20 db 20 JSR $20db ; (uint16_to_float + 0)
20d4 : a5 1e __ LDA ACCU + 3 
20d6 : 09 80 __ ORA #$80
20d8 : 85 1e __ STA ACCU + 3 
20da : 60 __ __ RTS
--------------------------------------------------------------------
uint16_to_float: ; uint16_to_float
20db : a5 1b __ LDA ACCU + 0 
20dd : 05 1c __ ORA ACCU + 1 
20df : d0 05 __ BNE $20e6 ; (uint16_to_float + 11)
20e1 : 85 1d __ STA ACCU + 2 
20e3 : 85 1e __ STA ACCU + 3 
20e5 : 60 __ __ RTS
20e6 : a2 8e __ LDX #$8e
20e8 : a5 1c __ LDA ACCU + 1 
20ea : 30 06 __ BMI $20f2 ; (uint16_to_float + 23)
20ec : ca __ __ DEX
20ed : 06 1b __ ASL ACCU + 0 
20ef : 2a __ __ ROL
20f0 : 10 fa __ BPL $20ec ; (uint16_to_float + 17)
20f2 : 0a __ __ ASL
20f3 : 85 1d __ STA ACCU + 2 
20f5 : a5 1b __ LDA ACCU + 0 
20f7 : 85 1c __ STA ACCU + 1 
20f9 : 8a __ __ TXA
20fa : 4a __ __ LSR
20fb : 85 1e __ STA ACCU + 3 
20fd : a9 00 __ LDA #$00
20ff : 85 1b __ STA ACCU + 0 
2101 : 66 1d __ ROR ACCU + 2 
2103 : 60 __ __ RTS
--------------------------------------------------------------------
divmod32: ; divmod32
2104 : a9 00 __ LDA #$00
2106 : 85 07 __ STA WORK + 4 
2108 : 85 08 __ STA WORK + 5 
210a : 85 09 __ STA WORK + 6 
210c : 85 0a __ STA WORK + 7 
210e : a5 05 __ LDA WORK + 2 
2110 : 05 06 __ ORA WORK + 3 
2112 : f0 4b __ BEQ $215f ; (divmod32 + 91)
2114 : a0 10 __ LDY #$10
2116 : a5 1e __ LDA ACCU + 3 
2118 : 85 08 __ STA WORK + 5 
211a : a5 1d __ LDA ACCU + 2 
211c : 85 07 __ STA WORK + 4 
211e : a9 00 __ LDA #$00
2120 : 85 1d __ STA ACCU + 2 
2122 : 85 1e __ STA ACCU + 3 
2124 : 18 __ __ CLC
2125 : 26 1b __ ROL ACCU + 0 
2127 : 26 1c __ ROL ACCU + 1 
2129 : 26 07 __ ROL WORK + 4 
212b : 26 08 __ ROL WORK + 5 
212d : 26 09 __ ROL WORK + 6 
212f : 26 0a __ ROL WORK + 7 
2131 : a5 07 __ LDA WORK + 4 
2133 : c5 03 __ CMP WORK + 0 
2135 : a5 08 __ LDA WORK + 5 
2137 : e5 04 __ SBC WORK + 1 
2139 : a5 09 __ LDA WORK + 6 
213b : e5 05 __ SBC WORK + 2 
213d : aa __ __ TAX
213e : a5 0a __ LDA WORK + 7 
2140 : e5 06 __ SBC WORK + 3 
2142 : 90 11 __ BCC $2155 ; (divmod32 + 81)
2144 : 86 09 __ STX WORK + 6 
2146 : 85 0a __ STA WORK + 7 
2148 : a5 07 __ LDA WORK + 4 
214a : e5 03 __ SBC WORK + 0 
214c : 85 07 __ STA WORK + 4 
214e : a5 08 __ LDA WORK + 5 
2150 : e5 04 __ SBC WORK + 1 
2152 : 85 08 __ STA WORK + 5 
2154 : 38 __ __ SEC
2155 : 88 __ __ DEY
2156 : d0 cd __ BNE $2125 ; (divmod32 + 33)
2158 : 26 1b __ ROL ACCU + 0 
215a : 26 1c __ ROL ACCU + 1 
215c : a4 02 __ LDY $02 
215e : 60 __ __ RTS
215f : a5 1d __ LDA ACCU + 2 
2161 : 05 1e __ ORA ACCU + 3 
2163 : d0 0c __ BNE $2171 ; (divmod32 + 109)
2165 : 20 c3 1f JSR $1fc3 ; (divmod + 0)
2168 : a5 05 __ LDA WORK + 2 
216a : 85 07 __ STA WORK + 4 
216c : a5 06 __ LDA WORK + 3 
216e : 85 08 __ STA WORK + 5 
2170 : 60 __ __ RTS
2171 : a0 20 __ LDY #$20
2173 : a5 04 __ LDA WORK + 1 
2175 : d0 27 __ BNE $219e ; (divmod32 + 154)
2177 : 18 __ __ CLC
2178 : 26 1b __ ROL ACCU + 0 
217a : 26 1c __ ROL ACCU + 1 
217c : 26 1d __ ROL ACCU + 2 
217e : 26 1e __ ROL ACCU + 3 
2180 : 2a __ __ ROL
2181 : 90 05 __ BCC $2188 ; (divmod32 + 132)
2183 : e5 03 __ SBC WORK + 0 
2185 : 38 __ __ SEC
2186 : b0 06 __ BCS $218e ; (divmod32 + 138)
2188 : c5 03 __ CMP WORK + 0 
218a : 90 02 __ BCC $218e ; (divmod32 + 138)
218c : e5 03 __ SBC WORK + 0 
218e : 88 __ __ DEY
218f : d0 e7 __ BNE $2178 ; (divmod32 + 116)
2191 : 85 07 __ STA WORK + 4 
2193 : 26 1b __ ROL ACCU + 0 
2195 : 26 1c __ ROL ACCU + 1 
2197 : 26 1d __ ROL ACCU + 2 
2199 : 26 1e __ ROL ACCU + 3 
219b : a4 02 __ LDY $02 
219d : 60 __ __ RTS
219e : a5 1e __ LDA ACCU + 3 
21a0 : d0 10 __ BNE $21b2 ; (divmod32 + 174)
21a2 : a6 1d __ LDX ACCU + 2 
21a4 : 86 1e __ STX ACCU + 3 
21a6 : a6 1c __ LDX ACCU + 1 
21a8 : 86 1d __ STX ACCU + 2 
21aa : a6 1b __ LDX ACCU + 0 
21ac : 86 1c __ STX ACCU + 1 
21ae : 85 1b __ STA ACCU + 0 
21b0 : a0 18 __ LDY #$18
21b2 : 18 __ __ CLC
21b3 : 26 1b __ ROL ACCU + 0 
21b5 : 26 1c __ ROL ACCU + 1 
21b7 : 26 1d __ ROL ACCU + 2 
21b9 : 26 1e __ ROL ACCU + 3 
21bb : 26 07 __ ROL WORK + 4 
21bd : 26 08 __ ROL WORK + 5 
21bf : 90 0c __ BCC $21cd ; (divmod32 + 201)
21c1 : a5 07 __ LDA WORK + 4 
21c3 : e5 03 __ SBC WORK + 0 
21c5 : aa __ __ TAX
21c6 : a5 08 __ LDA WORK + 5 
21c8 : e5 04 __ SBC WORK + 1 
21ca : 38 __ __ SEC
21cb : b0 0c __ BCS $21d9 ; (divmod32 + 213)
21cd : 38 __ __ SEC
21ce : a5 07 __ LDA WORK + 4 
21d0 : e5 03 __ SBC WORK + 0 
21d2 : aa __ __ TAX
21d3 : a5 08 __ LDA WORK + 5 
21d5 : e5 04 __ SBC WORK + 1 
21d7 : 90 04 __ BCC $21dd ; (divmod32 + 217)
21d9 : 86 07 __ STX WORK + 4 
21db : 85 08 __ STA WORK + 5 
21dd : 88 __ __ DEY
21de : d0 d3 __ BNE $21b3 ; (divmod32 + 175)
21e0 : 26 1b __ ROL ACCU + 0 
21e2 : 26 1c __ ROL ACCU + 1 
21e4 : 26 1d __ ROL ACCU + 2 
21e6 : 26 1e __ ROL ACCU + 3 
21e8 : a4 02 __ LDY $02 
21ea : 60 __ __ RTS
--------------------------------------------------------------------
__multab10L:
21eb : __ __ __ BYT 00 0a 14 1e 28 32 3c 46 50 5a                   : ....(2<FPZ
--------------------------------------------------------------------
spentry:
21f5 : __ __ __ BYT 00                                              : .
--------------------------------------------------------------------
giocharmap:
21f6 : __ __ __ BYT 01                                              : .
--------------------------------------------------------------------
cursor_x:
21f7 : __ __ __ BYT 00 00                                           : ..
--------------------------------------------------------------------
cursor_y:
21f9 : __ __ __ BYT 00 00                                           : ..
--------------------------------------------------------------------
hit_mine:
21fb : __ __ __ BYT 00 00                                           : ..
--------------------------------------------------------------------
first_turn:
21fd : __ __ __ BYT 01 00                                           : ..
--------------------------------------------------------------------
fround5:
2200 : __ __ __ BYT 00 00 00 3f cd cc 4c 3d 0a d7 a3 3b 6f 12 03 3a : ...?..L=...;o..:
2210 : __ __ __ BYT 17 b7 51 38 ac c5 a7 36 bd 37 06 35             : ..Q8...6.7.5
--------------------------------------------------------------------
seed:
221c : __ __ __ BYT 00 7a                                           : .z
--------------------------------------------------------------------
board:
221e : __ __ __ BSS	100
