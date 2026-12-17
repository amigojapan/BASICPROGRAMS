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
080e : 8e 1d 26 STX $261d ; (spentry + 0)
0811 : a2 26 __ LDX #$26
0813 : a0 5b __ LDY #$5b
0815 : a9 00 __ LDA #$00
0817 : 85 19 __ STA IP + 0 
0819 : 86 1a __ STX IP + 1 
081b : e0 34 __ CPX #$34
081d : f0 0b __ BEQ $082a ; (startup + 41)
081f : 91 19 __ STA (IP + 0),y 
0821 : c8 __ __ INY
0822 : d0 fb __ BNE $081f ; (startup + 30)
0824 : e8 __ __ INX
0825 : d0 f2 __ BNE $0819 ; (startup + 24)
0827 : 91 19 __ STA (IP + 0),y 
0829 : c8 __ __ INY
082a : c0 bd __ CPY #$bd
082c : d0 f9 __ BNE $0827 ; (startup + 38)
082e : a9 00 __ LDA #$00
0830 : a2 f7 __ LDX #$f7
0832 : d0 03 __ BNE $0837 ; (startup + 54)
0834 : 95 00 __ STA $00,x 
0836 : e8 __ __ INX
0837 : e0 f7 __ CPX #$f7
0839 : d0 f9 __ BNE $0834 ; (startup + 51)
083b : a9 56 __ LDA #$56
083d : 85 23 __ STA SP + 0 
083f : a9 9f __ LDA #$9f
0841 : 85 24 __ STA SP + 1 
0843 : 20 80 08 JSR $0880 ; (main.s4 + 0)
0846 : a9 4c __ LDA #$4c
0848 : 85 54 __ STA $54 
084a : a9 00 __ LDA #$00
084c : 85 13 __ STA P6 
084e : a9 19 __ LDA #$19
0850 : 85 16 __ STA P9 
0852 : 60 __ __ RTS
--------------------------------------------------------------------
main: ; main()->i16
; 452, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64Cprograms/xonix.c"
.s4:
0880 : a9 58 __ LDA #$58
0882 : 8d fe 9f STA $9ffe ; (sstack + 20)
0885 : a9 9f __ LDA #$9f
0887 : 8d ff 9f STA $9fff ; (sstack + 21)
088a : 20 bb 08 JSR $08bb ; (init_game.s4 + 0)
088d : ad 58 9f LDA $9f58 ; (game.quit + 0)
0890 : d0 1f __ BNE $08b1 ; (main.s6 + 0)
.l5:
0892 : a9 58 __ LDA #$58
0894 : 8d fe 9f STA $9ffe ; (sstack + 20)
0897 : a9 9f __ LDA #$9f
0899 : 8d ff 9f STA $9fff ; (sstack + 21)
089c : 20 b9 18 JSR $18b9 ; (handle_input.s1 + 0)
089f : a9 58 __ LDA #$58
08a1 : 8d fc 9f STA $9ffc ; (sstack + 18)
08a4 : a9 9f __ LDA #$9f
08a6 : 8d fd 9f STA $9ffd ; (sstack + 19)
08a9 : 20 51 1a JSR $1a51 ; (update_game.s1 + 0)
08ac : ad 58 9f LDA $9f58 ; (game.quit + 0)
08af : f0 e1 __ BEQ $0892 ; (main.l5 + 0)
.s6:
08b1 : 20 7f 09 JSR $097f ; (clrscr.s4 + 0)
08b4 : a9 00 __ LDA #$00
08b6 : 85 1b __ STA ACCU + 0 
08b8 : 85 1c __ STA ACCU + 1 
.s3:
08ba : 60 __ __ RTS
--------------------------------------------------------------------
init_game: ; init_game(struct S#580*)->void
; 324, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64Cprograms/xonix.c"
.s4:
08bb : ad fe 9f LDA $9ffe ; (sstack + 20)
08be : 8d fc 9f STA $9ffc ; (sstack + 18)
08c1 : ad ff 9f LDA $9fff ; (sstack + 21)
08c4 : 8d fd 9f STA $9ffd ; (sstack + 19)
08c7 : 4c ca 08 JMP $08ca ; (start_round.s1 + 0)
--------------------------------------------------------------------
start_round: ; start_round(struct S#580*)->void
; 262, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64Cprograms/xonix.c"
.s1:
08ca : a5 53 __ LDA T1 + 0 
08cc : 8d 94 9f STA $9f94 ; (start_round@stack + 0)
08cf : a5 54 __ LDA T1 + 1 
08d1 : 8d 95 9f STA $9f95 ; (start_round@stack + 1)
.s4:
08d4 : ad fc 9f LDA $9ffc ; (sstack + 18)
08d7 : 85 53 __ STA T1 + 0 
08d9 : 85 0d __ STA P0 
08db : ad fd 9f LDA $9ffd ; (sstack + 19)
08de : 85 54 __ STA T1 + 1 
08e0 : 85 0e __ STA P1 
08e2 : a9 00 __ LDA #$00
08e4 : a8 __ __ TAY
08e5 : 91 53 __ STA (T1 + 0),y 
08e7 : c8 __ __ INY
08e8 : 91 53 __ STA (T1 + 0),y 
08ea : c8 __ __ INY
08eb : 91 53 __ STA (T1 + 0),y 
08ed : 20 6e 09 JSR $096e ; (clock.s4 + 0)
08f0 : a5 1b __ LDA ACCU + 0 
08f2 : a0 03 __ LDY #$03
08f4 : 91 53 __ STA (T1 + 0),y 
08f6 : a5 1c __ LDA ACCU + 1 
08f8 : c8 __ __ INY
08f9 : 91 53 __ STA (T1 + 0),y 
08fb : a5 1d __ LDA ACCU + 2 
08fd : c8 __ __ INY
08fe : 91 53 __ STA (T1 + 0),y 
0900 : a5 1e __ LDA ACCU + 3 
0902 : c8 __ __ INY
0903 : 91 53 __ STA (T1 + 0),y 
0905 : a5 1b __ LDA ACCU + 0 
0907 : c8 __ __ INY
0908 : 91 53 __ STA (T1 + 0),y 
090a : a5 1c __ LDA ACCU + 1 
090c : c8 __ __ INY
090d : 91 53 __ STA (T1 + 0),y 
090f : a5 1d __ LDA ACCU + 2 
0911 : c8 __ __ INY
0912 : 91 53 __ STA (T1 + 0),y 
0914 : a5 1e __ LDA ACCU + 3 
0916 : c8 __ __ INY
0917 : 91 53 __ STA (T1 + 0),y 
0919 : a9 00 __ LDA #$00
091b : a0 0c __ LDY #$0c
091d : 91 53 __ STA (T1 + 0),y 
091f : c8 __ __ INY
0920 : 91 53 __ STA (T1 + 0),y 
0922 : c8 __ __ INY
0923 : 91 53 __ STA (T1 + 0),y 
0925 : c8 __ __ INY
0926 : 91 53 __ STA (T1 + 0),y 
0928 : c8 __ __ INY
0929 : 91 53 __ STA (T1 + 0),y 
092b : c8 __ __ INY
092c : 91 53 __ STA (T1 + 0),y 
092e : c8 __ __ INY
092f : 91 53 __ STA (T1 + 0),y 
0931 : c8 __ __ INY
0932 : 91 53 __ STA (T1 + 0),y 
0934 : c8 __ __ INY
0935 : 91 53 __ STA (T1 + 0),y 
0937 : 20 7f 09 JSR $097f ; (clrscr.s4 + 0)
093a : 20 89 09 JSR $0989 ; (init_grid.s4 + 0)
093d : 20 bf 09 JSR $09bf ; (init_enemies.s4 + 0)
0940 : a5 53 __ LDA T1 + 0 
0942 : 85 0d __ STA P0 
0944 : a5 54 __ LDA T1 + 1 
0946 : 85 0e __ STA P1 
0948 : 20 12 0a JSR $0a12 ; (update_claimed_pct.s4 + 0)
094b : a5 0d __ LDA P0 
094d : 85 16 __ STA P9 
094f : a5 0e __ LDA P1 
0951 : 85 17 __ STA P10 
0953 : 20 85 0a JSR $0a85 ; (draw_grid.s4 + 0)
0956 : a5 53 __ LDA T1 + 0 
0958 : 8d fa 9f STA $9ffa ; (sstack + 16)
095b : a5 54 __ LDA T1 + 1 
095d : 8d fb 9f STA $9ffb ; (sstack + 17)
0960 : 20 88 0b JSR $0b88 ; (draw_hud.s4 + 0)
.s3:
0963 : ad 94 9f LDA $9f94 ; (start_round@stack + 0)
0966 : 85 53 __ STA T1 + 0 
0968 : ad 95 9f LDA $9f95 ; (start_round@stack + 1)
096b : 85 54 __ STA T1 + 1 
096d : 60 __ __ RTS
--------------------------------------------------------------------
clock: ; clock()->i32
;   8, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64/oscar64/include/time.h"
.s4:
096e : a5 a2 __ LDA $a2 
0970 : 85 1b __ STA ACCU + 0 
0972 : a5 a1 __ LDA $a1 
0974 : 85 1c __ STA ACCU + 1 
0976 : a5 a0 __ LDA $a0 
0978 : 85 1d __ STA ACCU + 2 
097a : a9 00 __ LDA #$00
097c : 85 1e __ STA ACCU + 3 
.s3:
097e : 60 __ __ RTS
--------------------------------------------------------------------
clrscr: ; clrscr()->void
;  91, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64/oscar64/include/conio.h"
.s4:
097f : a9 93 __ LDA #$93
0981 : 85 43 __ STA T0 + 0 
0983 : a5 43 __ LDA T0 + 0 
0985 : 20 d2 ff JSR $ffd2 
.s3:
0988 : 60 __ __ RTS
--------------------------------------------------------------------
init_grid: ; init_grid()->void
; 104, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64Cprograms/xonix.c"
.s4:
0989 : a9 5b __ LDA #$5b
098b : 85 1b __ STA ACCU + 0 
098d : a9 26 __ LDA #$26
098f : 85 1c __ STA ACCU + 1 
0991 : a2 00 __ LDX #$00
.l5:
0993 : a0 00 __ LDY #$00
.l6:
0995 : a9 01 __ LDA #$01
0997 : d0 02 __ BNE $099b ; (init_grid.l7 + 0)
.s12:
0999 : a9 00 __ LDA #$00
.l7:
099b : 91 1b __ STA (ACCU + 0),y 
099d : c8 __ __ INY
099e : c0 28 __ CPY #$28
09a0 : b0 0d __ BCS $09af ; (init_grid.s8 + 0)
.s9:
09a2 : c0 27 __ CPY #$27
09a4 : f0 ef __ BEQ $0995 ; (init_grid.l6 + 0)
.s10:
09a6 : 8a __ __ TXA
09a7 : f0 ec __ BEQ $0995 ; (init_grid.l6 + 0)
.s11:
09a9 : e0 16 __ CPX #$16
09ab : d0 ec __ BNE $0999 ; (init_grid.s12 + 0)
09ad : f0 e6 __ BEQ $0995 ; (init_grid.l6 + 0)
.s8:
09af : a5 1b __ LDA ACCU + 0 
09b1 : 69 27 __ ADC #$27
09b3 : 85 1b __ STA ACCU + 0 
09b5 : 90 02 __ BCC $09b9 ; (init_grid.s14 + 0)
.s13:
09b7 : e6 1c __ INC ACCU + 1 
.s14:
09b9 : e8 __ __ INX
09ba : e0 17 __ CPX #$17
09bc : 90 d5 __ BCC $0993 ; (init_grid.l5 + 0)
.s3:
09be : 60 __ __ RTS
--------------------------------------------------------------------
init_enemies: ; init_enemies(struct S#580*)->void
; 119, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64Cprograms/xonix.c"
.s4:
09bf : 18 __ __ CLC
09c0 : a5 0d __ LDA P0 ; (state + 0)
09c2 : 69 15 __ ADC #$15
09c4 : 85 0d __ STA P0 ; (state + 0)
09c6 : 90 02 __ BCC $09ca ; (init_enemies.s7 + 0)
.s6:
09c8 : e6 0e __ INC P1 ; (state + 1)
.s7:
09ca : a2 00 __ LDX #$00
.l5:
09cc : bd 1f 26 LDA $261f,x ; (start_x[0] + 1)
09cf : a0 01 __ LDY #$01
09d1 : 91 0d __ STA (P0),y ; (state + 0)
09d3 : bd 1e 26 LDA $261e,x ; (start_x[0] + 0)
09d6 : 88 __ __ DEY
09d7 : 91 0d __ STA (P0),y ; (state + 0)
09d9 : bd 27 26 LDA $2627,x ; (start_y[0] + 1)
09dc : a0 03 __ LDY #$03
09de : 91 0d __ STA (P0),y ; (state + 0)
09e0 : bd 26 26 LDA $2626,x ; (start_y[0] + 0)
09e3 : 88 __ __ DEY
09e4 : 91 0d __ STA (P0),y ; (state + 0)
09e6 : bd 2f 26 LDA $262f,x ; (start_vx[0] + 1)
09e9 : a0 05 __ LDY #$05
09eb : 91 0d __ STA (P0),y ; (state + 0)
09ed : bd 2e 26 LDA $262e,x ; (start_vx[0] + 0)
09f0 : 88 __ __ DEY
09f1 : 91 0d __ STA (P0),y ; (state + 0)
09f3 : bd 37 26 LDA $2637,x ; (start_vy[0] + 1)
09f6 : a0 07 __ LDY #$07
09f8 : 91 0d __ STA (P0),y ; (state + 0)
09fa : bd 36 26 LDA $2636,x ; (start_vy[0] + 0)
09fd : 88 __ __ DEY
09fe : 91 0d __ STA (P0),y ; (state + 0)
0a00 : 18 __ __ CLC
0a01 : a5 0d __ LDA P0 ; (state + 0)
0a03 : 69 08 __ ADC #$08
0a05 : 85 0d __ STA P0 ; (state + 0)
0a07 : 90 02 __ BCC $0a0b ; (init_enemies.s9 + 0)
.s8:
0a09 : e6 0e __ INC P1 ; (state + 1)
.s9:
0a0b : e8 __ __ INX
0a0c : e8 __ __ INX
0a0d : e0 08 __ CPX #$08
0a0f : d0 bb __ BNE $09cc ; (init_enemies.l5 + 0)
.s3:
0a11 : 60 __ __ RTS
--------------------------------------------------------------------
update_claimed_pct: ; update_claimed_pct(struct S#580*)->void
;  86, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64Cprograms/xonix.c"
.s4:
0a12 : a2 00 __ LDX #$00
0a14 : 86 44 __ STX T1 + 1 
0a16 : a9 5b __ LDA #$5b
0a18 : 85 1b __ STA ACCU + 0 
0a1a : a9 26 __ LDA #$26
0a1c : 85 1c __ STA ACCU + 1 
.l5:
0a1e : a0 00 __ LDY #$00
.l12:
0a20 : b1 1b __ LDA (ACCU + 0),y 
0a22 : c9 01 __ CMP #$01
0a24 : d0 05 __ BNE $0a2b ; (update_claimed_pct.s6 + 0)
.s11:
0a26 : e8 __ __ INX
0a27 : d0 02 __ BNE $0a2b ; (update_claimed_pct.s6 + 0)
.s13:
0a29 : e6 44 __ INC T1 + 1 
.s6:
0a2b : c8 __ __ INY
0a2c : c0 28 __ CPY #$28
0a2e : 90 f0 __ BCC $0a20 ; (update_claimed_pct.l12 + 0)
.s7:
0a30 : a5 1b __ LDA ACCU + 0 
0a32 : 69 27 __ ADC #$27
0a34 : 85 1b __ STA ACCU + 0 
0a36 : 90 02 __ BCC $0a3a ; (update_claimed_pct.s15 + 0)
.s14:
0a38 : e6 1c __ INC ACCU + 1 
.s15:
0a3a : c9 f3 __ CMP #$f3
0a3c : d0 e0 __ BNE $0a1e ; (update_claimed_pct.l5 + 0)
.s10:
0a3e : a5 1c __ LDA ACCU + 1 
0a40 : c9 29 __ CMP #$29
0a42 : d0 da __ BNE $0a1e ; (update_claimed_pct.l5 + 0)
.s8:
0a44 : 86 1b __ STX ACCU + 0 
0a46 : a5 44 __ LDA T1 + 1 
0a48 : 85 1c __ STA ACCU + 1 
0a4a : a9 00 __ LDA #$00
0a4c : 85 1d __ STA ACCU + 2 
0a4e : 85 1e __ STA ACCU + 3 
0a50 : a9 64 __ LDA #$64
0a52 : 20 dd 20 JSR $20dd ; (mul32by8 + 0)
0a55 : a5 07 __ LDA WORK + 4 
0a57 : 85 1b __ STA ACCU + 0 
0a59 : a5 08 __ LDA WORK + 5 
0a5b : 85 1c __ STA ACCU + 1 
0a5d : a5 09 __ LDA WORK + 6 
0a5f : 85 1d __ STA ACCU + 2 
0a61 : a5 0a __ LDA WORK + 7 
0a63 : 85 1e __ STA ACCU + 3 
0a65 : a9 00 __ LDA #$00
0a67 : 85 05 __ STA WORK + 2 
0a69 : 85 06 __ STA WORK + 3 
0a6b : a9 98 __ LDA #$98
0a6d : 85 03 __ STA WORK + 0 
0a6f : a9 03 __ LDA #$03
0a71 : 85 04 __ STA WORK + 1 
0a73 : 20 36 25 JSR $2536 ; (divmod32 + 0)
0a76 : a5 1b __ LDA ACCU + 0 
0a78 : c9 4b __ CMP #$4b
0a7a : a0 0b __ LDY #$0b
0a7c : 90 04 __ BCC $0a82 ; (update_claimed_pct.s3 + 0)
.s9:
0a7e : a9 01 __ LDA #$01
0a80 : a0 02 __ LDY #$02
.s3:
0a82 : 91 0d __ STA (P0),y ; (state + 0)
0a84 : 60 __ __ RTS
--------------------------------------------------------------------
draw_grid: ; draw_grid(const struct S#643*)->void
; 142, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64Cprograms/xonix.c"
.s4:
0a85 : a9 5b __ LDA #$5b
0a87 : 85 47 __ STA T2 + 0 
0a89 : a9 26 __ LDA #$26
0a8b : 85 48 __ STA T2 + 1 
0a8d : a9 00 __ LDA #$00
0a8f : 85 46 __ STA T1 + 0 
.l5:
0a91 : 85 11 __ STA P4 
0a93 : a0 00 __ LDY #$00
.l8:
0a95 : 84 49 __ STY T3 + 0 
0a97 : b1 47 __ LDA (T2 + 0),y 
0a99 : 20 52 0b JSR $0b52 ; (cell_glyph.s4 + 0)
0a9c : 85 13 __ STA P6 
0a9e : a5 49 __ LDA T3 + 0 
0aa0 : 85 0d __ STA P0 
0aa2 : a5 11 __ LDA P4 
0aa4 : 85 0e __ STA P1 
0aa6 : 20 e6 0a JSR $0ae6 ; (gotoxy.s4 + 0)
0aa9 : a5 13 __ LDA P6 
0aab : 20 ef 0a JSR $0aef ; (putpch.s4 + 0)
0aae : a4 49 __ LDY T3 + 0 
0ab0 : c8 __ __ INY
0ab1 : c0 28 __ CPY #$28
0ab3 : 90 e0 __ BCC $0a95 ; (draw_grid.l8 + 0)
.s6:
0ab5 : a5 47 __ LDA T2 + 0 
0ab7 : 69 27 __ ADC #$27
0ab9 : 85 47 __ STA T2 + 0 
0abb : 90 02 __ BCC $0abf ; (draw_grid.s10 + 0)
.s9:
0abd : e6 48 __ INC T2 + 1 
.s10:
0abf : e6 46 __ INC T1 + 0 
0ac1 : a5 46 __ LDA T1 + 0 
0ac3 : c9 17 __ CMP #$17
0ac5 : 90 ca __ BCC $0a91 ; (draw_grid.l5 + 0)
.s7:
0ac7 : a5 16 __ LDA P9 ; (state + 0)
0ac9 : 85 14 __ STA P7 
0acb : a5 17 __ LDA P10 ; (state + 1)
0acd : 85 15 __ STA P8 
0acf : 20 64 0b JSR $0b64 ; (draw_enemies.s4 + 0)
0ad2 : a0 0c __ LDY #$0c
0ad4 : b1 16 __ LDA (P9),y ; (state + 0)
0ad6 : 85 0d __ STA P0 
0ad8 : a0 0e __ LDY #$0e
0ada : b1 16 __ LDA (P9),y ; (state + 0)
0adc : 85 0e __ STA P1 
0ade : 20 e6 0a JSR $0ae6 ; (gotoxy.s4 + 0)
0ae1 : a9 58 __ LDA #$58
0ae3 : 4c ef 0a JMP $0aef ; (putpch.s4 + 0)
--------------------------------------------------------------------
gotoxy: ; gotoxy(u8,u8)->void
;  93, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64/oscar64/include/conio.h"
.s4:
0ae6 : a6 0e __ LDX P1 
0ae8 : a4 0d __ LDY P0 
0aea : 18 __ __ CLC
0aeb : 20 f0 ff JSR $fff0 
.s3:
0aee : 60 __ __ RTS
--------------------------------------------------------------------
putpch: ; putpch(u8)->void
;  69, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64/oscar64/include/conio.h"
.s4:
0aef : 85 0d __ STA P0 ; (c + 0)
0af1 : ad 3e 26 LDA $263e ; (giocharmap + 0)
0af4 : f0 32 __ BEQ $0b28 ; (putpch.s5 + 0)
.s6:
0af6 : a5 0d __ LDA P0 ; (c + 0)
0af8 : c9 0a __ CMP #$0a
0afa : d0 04 __ BNE $0b00 ; (putpch.s7 + 0)
.s18:
0afc : a9 0d __ LDA #$0d
0afe : d0 32 __ BNE $0b32 ; (putpch.s15 + 0)
.s7:
0b00 : c9 09 __ CMP #$09
0b02 : f0 36 __ BEQ $0b3a ; (putpch.s16 + 0)
.s8:
0b04 : ad 3e 26 LDA $263e ; (giocharmap + 0)
0b07 : c9 02 __ CMP #$02
0b09 : 90 1d __ BCC $0b28 ; (putpch.s5 + 0)
.s9:
0b0b : a5 0d __ LDA P0 ; (c + 0)
0b0d : c9 41 __ CMP #$41
0b0f : 90 17 __ BCC $0b28 ; (putpch.s5 + 0)
.s10:
0b11 : c9 7b __ CMP #$7b
0b13 : b0 13 __ BCS $0b28 ; (putpch.s5 + 0)
.s11:
0b15 : c9 61 __ CMP #$61
0b17 : b0 04 __ BCS $0b1d ; (putpch.s13 + 0)
.s12:
0b19 : c9 5b __ CMP #$5b
0b1b : b0 0b __ BCS $0b28 ; (putpch.s5 + 0)
.s13:
0b1d : 49 20 __ EOR #$20
0b1f : 85 0d __ STA P0 ; (c + 0)
0b21 : ad 3e 26 LDA $263e ; (giocharmap + 0)
0b24 : c9 02 __ CMP #$02
0b26 : f0 06 __ BEQ $0b2e ; (putpch.s14 + 0)
.s5:
0b28 : a5 0d __ LDA P0 ; (c + 0)
0b2a : 20 d2 ff JSR $ffd2 
.s3:
0b2d : 60 __ __ RTS
.s14:
0b2e : a5 0d __ LDA P0 ; (c + 0)
0b30 : 29 5f __ AND #$5f
.s15:
0b32 : 85 43 __ STA T0 + 0 
0b34 : a5 43 __ LDA T0 + 0 
0b36 : 20 d2 ff JSR $ffd2 
0b39 : 60 __ __ RTS
.s16:
0b3a : a5 d3 __ LDA $d3 
0b3c : 29 03 __ AND #$03
0b3e : 85 43 __ STA T0 + 0 
0b40 : a9 20 __ LDA #$20
0b42 : 85 44 __ STA T1 + 0 
.l17:
0b44 : a5 44 __ LDA T1 + 0 
0b46 : 20 d2 ff JSR $ffd2 
0b49 : e6 43 __ INC T0 + 0 
0b4b : a5 43 __ LDA T0 + 0 
0b4d : c9 04 __ CMP #$04
0b4f : 90 f3 __ BCC $0b44 ; (putpch.l17 + 0)
0b51 : 60 __ __ RTS
--------------------------------------------------------------------
cell_glyph: ; cell_glyph(enum E#551)->u8
;  65, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64Cprograms/xonix.c"
.s4:
0b52 : c9 02 __ CMP #$02
0b54 : d0 03 __ BNE $0b59 ; (cell_glyph.s5 + 0)
.s7:
0b56 : a9 2b __ LDA #$2b
.s3:
0b58 : 60 __ __ RTS
.s5:
0b59 : b0 06 __ BCS $0b61 ; (cell_glyph.s8 + 0)
.s6:
0b5b : c9 01 __ CMP #$01
0b5d : a9 23 __ LDA #$23
0b5f : b0 f7 __ BCS $0b58 ; (cell_glyph.s3 + 0)
.s8:
0b61 : a9 20 __ LDA #$20
0b63 : 60 __ __ RTS
--------------------------------------------------------------------
draw_enemies: ; draw_enemies(const struct S#643*)->void
; 134, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64Cprograms/xonix.c"
.s4:
0b64 : a9 00 __ LDA #$00
.l5:
0b66 : 18 __ __ CLC
0b67 : 69 15 __ ADC #$15
0b69 : 85 45 __ STA T3 + 0 
0b6b : a8 __ __ TAY
0b6c : b1 14 __ LDA (P7),y ; (state + 0)
0b6e : 85 0d __ STA P0 
0b70 : c8 __ __ INY
0b71 : c8 __ __ INY
0b72 : b1 14 __ LDA (P7),y ; (state + 0)
0b74 : 85 0e __ STA P1 
0b76 : 20 e6 0a JSR $0ae6 ; (gotoxy.s4 + 0)
0b79 : a9 4f __ LDA #$4f
0b7b : 20 ef 0a JSR $0aef ; (putpch.s4 + 0)
0b7e : 18 __ __ CLC
0b7f : a5 45 __ LDA T3 + 0 
0b81 : 69 f3 __ ADC #$f3
0b83 : c9 20 __ CMP #$20
0b85 : d0 df __ BNE $0b66 ; (draw_enemies.l5 + 0)
.s3:
0b87 : 60 __ __ RTS
--------------------------------------------------------------------
draw_hud: ; draw_hud(const struct S#643*)->void
; 154, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64Cprograms/xonix.c"
.s4:
0b88 : a9 00 __ LDA #$00
0b8a : 85 0d __ STA P0 
0b8c : a9 17 __ LDA #$17
0b8e : 85 0e __ STA P1 
0b90 : 20 e6 0a JSR $0ae6 ; (gotoxy.s4 + 0)
0b93 : ad fa 9f LDA $9ffa ; (sstack + 16)
0b96 : 85 43 __ STA T0 + 0 
0b98 : ad fb 9f LDA $9ffb ; (sstack + 17)
0b9b : 85 44 __ STA T0 + 1 
0b9d : a0 0b __ LDY #$0b
0b9f : b1 43 __ LDA (T0 + 0),y 
0ba1 : 85 45 __ STA T1 + 0 
0ba3 : a0 02 __ LDY #$02
0ba5 : b1 43 __ LDA (T0 + 0),y 
0ba7 : f0 17 __ BEQ $0bc0 ; (draw_hud.s5 + 0)
.s9:
0ba9 : a5 45 __ LDA T1 + 0 
0bab : 8d f4 9f STA $9ff4 ; (sstack + 10)
0bae : a9 00 __ LDA #$00
0bb0 : 8d f5 9f STA $9ff5 ; (sstack + 11)
0bb3 : a9 18 __ LDA #$18
0bb5 : a2 5e __ LDX #$5e
.s7:
0bb7 : 8e f2 9f STX $9ff2 ; (sstack + 8)
0bba : 8d f3 9f STA $9ff3 ; (sstack + 9)
0bbd : 4c 05 0c JMP $0c05 ; (printf.s4 + 0)
.s5:
0bc0 : 88 __ __ DEY
0bc1 : b1 43 __ LDA (T0 + 0),y 
0bc3 : d0 2f __ BNE $0bf4 ; (draw_hud.s8 + 0)
.s6:
0bc5 : a0 0c __ LDY #$0c
0bc7 : b1 43 __ LDA (T0 + 0),y 
0bc9 : aa __ __ TAX
0bca : c8 __ __ INY
0bcb : b1 43 __ LDA (T0 + 0),y 
0bcd : 85 48 __ STA T2 + 1 
0bcf : c8 __ __ INY
0bd0 : b1 43 __ LDA (T0 + 0),y 
0bd2 : 8d f6 9f STA $9ff6 ; (sstack + 12)
0bd5 : c8 __ __ INY
0bd6 : b1 43 __ LDA (T0 + 0),y 
0bd8 : 8e f4 9f STX $9ff4 ; (sstack + 10)
0bdb : 8d f7 9f STA $9ff7 ; (sstack + 13)
0bde : a5 48 __ LDA T2 + 1 
0be0 : 8d f5 9f STA $9ff5 ; (sstack + 11)
0be3 : a5 45 __ LDA T1 + 0 
0be5 : 8d f8 9f STA $9ff8 ; (sstack + 14)
0be8 : a9 00 __ LDA #$00
0bea : 8d f9 9f STA $9ff9 ; (sstack + 15)
0bed : a9 18 __ LDA #$18
0bef : a2 98 __ LDX #$98
0bf1 : 4c b7 0b JMP $0bb7 ; (draw_hud.s7 + 0)
.s8:
0bf4 : a5 45 __ LDA T1 + 0 
0bf6 : 8d f4 9f STA $9ff4 ; (sstack + 10)
0bf9 : a9 00 __ LDA #$00
0bfb : 8d f5 9f STA $9ff5 ; (sstack + 11)
0bfe : a9 18 __ LDA #$18
0c00 : a2 7b __ LDX #$7b
0c02 : 4c b7 0b JMP $0bb7 ; (draw_hud.s7 + 0)
--------------------------------------------------------------------
printf: ; printf(const u8*)->void
;  18, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64/oscar64/include/stdio.h"
.s4:
0c05 : a9 01 __ LDA #$01
0c07 : 8d f1 9f STA $9ff1 ; (sstack + 7)
0c0a : a9 96 __ LDA #$96
0c0c : 8d eb 9f STA $9feb ; (sstack + 1)
0c0f : a9 9f __ LDA #$9f
0c11 : 8d ec 9f STA $9fec ; (sstack + 2)
0c14 : ad f2 9f LDA $9ff2 ; (sstack + 8)
0c17 : 8d ed 9f STA $9fed ; (sstack + 3)
0c1a : ad f3 9f LDA $9ff3 ; (sstack + 9)
0c1d : 8d ee 9f STA $9fee ; (sstack + 4)
0c20 : a9 f4 __ LDA #$f4
0c22 : 8d ef 9f STA $9fef ; (sstack + 5)
0c25 : a9 9f __ LDA #$9f
0c27 : 8d f0 9f STA $9ff0 ; (sstack + 6)
0c2a : 4c 2d 0c JMP $0c2d ; (sformat.s1 + 0)
--------------------------------------------------------------------
sformat: ; sformat(u8*,const u8*,i16*,bool)->u8*
; 351, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64/oscar64/include/stdio.c"
.s1:
0c2d : a2 09 __ LDX #$09
0c2f : b5 53 __ LDA T1 + 0,x 
0c31 : 9d c8 9f STA $9fc8,x ; (sformat@stack + 0)
0c34 : ca __ __ DEX
0c35 : 10 f8 __ BPL $0c2f ; (sformat.s1 + 2)
.s4:
0c37 : ad ed 9f LDA $9fed ; (sstack + 3)
0c3a : 85 55 __ STA T3 + 0 
0c3c : a9 00 __ LDA #$00
0c3e : 85 5b __ STA T6 + 0 
0c40 : ad ee 9f LDA $9fee ; (sstack + 4)
0c43 : 85 56 __ STA T3 + 1 
0c45 : ad eb 9f LDA $9feb ; (sstack + 1)
0c48 : 85 57 __ STA T4 + 0 
0c4a : ad ec 9f LDA $9fec ; (sstack + 2)
0c4d : 85 58 __ STA T4 + 1 
.l5:
0c4f : a0 00 __ LDY #$00
0c51 : b1 55 __ LDA (T3 + 0),y 
0c53 : d0 36 __ BNE $0c8b ; (sformat.s10 + 0)
.s6:
0c55 : a4 5b __ LDY T6 + 0 
0c57 : 91 57 __ STA (T4 + 0),y 
0c59 : 98 __ __ TYA
0c5a : f0 28 __ BEQ $0c84 ; (sformat.s95 + 0)
.s7:
0c5c : ad f1 9f LDA $9ff1 ; (sstack + 7)
0c5f : d0 18 __ BNE $0c79 ; (sformat.s9 + 0)
.s8:
0c61 : 98 __ __ TYA
0c62 : 18 __ __ CLC
0c63 : 65 57 __ ADC T4 + 0 
0c65 : aa __ __ TAX
0c66 : a5 58 __ LDA T4 + 1 
0c68 : 69 00 __ ADC #$00
.s3:
0c6a : 86 1b __ STX ACCU + 0 ; (buff + 1)
0c6c : 85 1c __ STA ACCU + 1 ; (fmt + 0)
0c6e : a2 09 __ LDX #$09
0c70 : bd c8 9f LDA $9fc8,x ; (sformat@stack + 0)
0c73 : 95 53 __ STA T1 + 0,x 
0c75 : ca __ __ DEX
0c76 : 10 f8 __ BPL $0c70 ; (sformat.s3 + 6)
0c78 : 60 __ __ RTS
.s9:
0c79 : a5 57 __ LDA T4 + 0 
0c7b : 85 0e __ STA P1 
0c7d : a5 58 __ LDA T4 + 1 
0c7f : 85 0f __ STA P2 
0c81 : 20 70 10 JSR $1070 ; (puts.l4 + 0)
.s95:
0c84 : a5 58 __ LDA T4 + 1 
0c86 : a6 57 __ LDX T4 + 0 
0c88 : 4c 6a 0c JMP $0c6a ; (sformat.s3 + 0)
.s10:
0c8b : c9 25 __ CMP #$25
0c8d : f0 3e __ BEQ $0ccd ; (sformat.s15 + 0)
.s11:
0c8f : a4 5b __ LDY T6 + 0 
0c91 : 91 57 __ STA (T4 + 0),y 
0c93 : e6 55 __ INC T3 + 0 
0c95 : d0 02 __ BNE $0c99 ; (sformat.s117 + 0)
.s116:
0c97 : e6 56 __ INC T3 + 1 
.s117:
0c99 : c8 __ __ INY
0c9a : 84 5b __ STY T6 + 0 
0c9c : 98 __ __ TYA
0c9d : c0 28 __ CPY #$28
0c9f : 90 ae __ BCC $0c4f ; (sformat.l5 + 0)
.s12:
0ca1 : 85 43 __ STA T0 + 0 
0ca3 : a9 00 __ LDA #$00
0ca5 : 85 5b __ STA T6 + 0 
0ca7 : ad f1 9f LDA $9ff1 ; (sstack + 7)
0caa : f0 14 __ BEQ $0cc0 ; (sformat.s13 + 0)
.s14:
0cac : a5 57 __ LDA T4 + 0 
0cae : 85 0e __ STA P1 
0cb0 : a5 58 __ LDA T4 + 1 
0cb2 : 85 0f __ STA P2 
0cb4 : a9 00 __ LDA #$00
0cb6 : a4 43 __ LDY T0 + 0 
0cb8 : 91 0e __ STA (P1),y 
0cba : 20 70 10 JSR $1070 ; (puts.l4 + 0)
0cbd : 4c 4f 0c JMP $0c4f ; (sformat.l5 + 0)
.s13:
0cc0 : 18 __ __ CLC
0cc1 : a5 57 __ LDA T4 + 0 
0cc3 : 65 43 __ ADC T0 + 0 
0cc5 : 85 57 __ STA T4 + 0 
0cc7 : 90 86 __ BCC $0c4f ; (sformat.l5 + 0)
.s118:
0cc9 : e6 58 __ INC T4 + 1 
0ccb : b0 82 __ BCS $0c4f ; (sformat.l5 + 0)
.s15:
0ccd : a5 5b __ LDA T6 + 0 
0ccf : f0 27 __ BEQ $0cf8 ; (sformat.s16 + 0)
.s89:
0cd1 : 84 5b __ STY T6 + 0 
0cd3 : 85 43 __ STA T0 + 0 
0cd5 : ad f1 9f LDA $9ff1 ; (sstack + 7)
0cd8 : f0 13 __ BEQ $0ced ; (sformat.s90 + 0)
.s91:
0cda : a5 57 __ LDA T4 + 0 
0cdc : 85 0e __ STA P1 
0cde : a5 58 __ LDA T4 + 1 
0ce0 : 85 0f __ STA P2 
0ce2 : 98 __ __ TYA
0ce3 : a4 43 __ LDY T0 + 0 
0ce5 : 91 0e __ STA (P1),y 
0ce7 : 20 70 10 JSR $1070 ; (puts.l4 + 0)
0cea : 4c f8 0c JMP $0cf8 ; (sformat.s16 + 0)
.s90:
0ced : 18 __ __ CLC
0cee : a5 57 __ LDA T4 + 0 
0cf0 : 65 43 __ ADC T0 + 0 
0cf2 : 85 57 __ STA T4 + 0 
0cf4 : 90 02 __ BCC $0cf8 ; (sformat.s16 + 0)
.s115:
0cf6 : e6 58 __ INC T4 + 1 
.s16:
0cf8 : a9 00 __ LDA #$00
0cfa : 8d d7 9f STA $9fd7 ; (si.sign + 0)
0cfd : 8d d8 9f STA $9fd8 ; (si.left + 0)
0d00 : 8d d9 9f STA $9fd9 ; (si.prefix + 0)
0d03 : a0 01 __ LDY #$01
0d05 : b1 55 __ LDA (T3 + 0),y 
0d07 : a2 20 __ LDX #$20
0d09 : 8e d2 9f STX $9fd2 ; (si.fill + 0)
0d0c : a2 00 __ LDX #$00
0d0e : 8e d3 9f STX $9fd3 ; (si.width + 0)
0d11 : ca __ __ DEX
0d12 : 8e d4 9f STX $9fd4 ; (si.precision + 0)
0d15 : a2 0a __ LDX #$0a
0d17 : 8e d6 9f STX $9fd6 ; (si.base + 0)
0d1a : aa __ __ TAX
0d1b : a9 02 __ LDA #$02
0d1d : d0 07 __ BNE $0d26 ; (sformat.l17 + 0)
.s85:
0d1f : a0 00 __ LDY #$00
0d21 : b1 55 __ LDA (T3 + 0),y 
0d23 : aa __ __ TAX
0d24 : a9 01 __ LDA #$01
.l17:
0d26 : 18 __ __ CLC
0d27 : 65 55 __ ADC T3 + 0 
0d29 : 85 55 __ STA T3 + 0 
0d2b : 90 02 __ BCC $0d2f ; (sformat.s106 + 0)
.s105:
0d2d : e6 56 __ INC T3 + 1 
.s106:
0d2f : 8a __ __ TXA
0d30 : e0 2b __ CPX #$2b
0d32 : d0 07 __ BNE $0d3b ; (sformat.s18 + 0)
.s88:
0d34 : a9 01 __ LDA #$01
0d36 : 8d d7 9f STA $9fd7 ; (si.sign + 0)
0d39 : d0 e4 __ BNE $0d1f ; (sformat.s85 + 0)
.s18:
0d3b : c9 30 __ CMP #$30
0d3d : d0 06 __ BNE $0d45 ; (sformat.s19 + 0)
.s87:
0d3f : 8d d2 9f STA $9fd2 ; (si.fill + 0)
0d42 : 4c 1f 0d JMP $0d1f ; (sformat.s85 + 0)
.s19:
0d45 : c9 23 __ CMP #$23
0d47 : d0 07 __ BNE $0d50 ; (sformat.s20 + 0)
.s86:
0d49 : a9 01 __ LDA #$01
0d4b : 8d d9 9f STA $9fd9 ; (si.prefix + 0)
0d4e : d0 cf __ BNE $0d1f ; (sformat.s85 + 0)
.s20:
0d50 : c9 2d __ CMP #$2d
0d52 : d0 07 __ BNE $0d5b ; (sformat.s21 + 0)
.s84:
0d54 : a9 01 __ LDA #$01
0d56 : 8d d8 9f STA $9fd8 ; (si.left + 0)
0d59 : d0 c4 __ BNE $0d1f ; (sformat.s85 + 0)
.s21:
0d5b : 85 47 __ STA T2 + 0 
0d5d : c9 30 __ CMP #$30
0d5f : 90 40 __ BCC $0da1 ; (sformat.s22 + 0)
.s80:
0d61 : c9 3a __ CMP #$3a
0d63 : b0 7b __ BCS $0de0 ; (sformat.s23 + 0)
.s81:
0d65 : a0 00 __ LDY #$00
0d67 : 84 43 __ STY T0 + 0 
0d69 : c9 3a __ CMP #$3a
0d6b : a6 1c __ LDX ACCU + 1 ; (fmt + 0)
0d6d : b0 2b __ BCS $0d9a ; (sformat.s104 + 0)
.l83:
0d6f : a5 43 __ LDA T0 + 0 
0d71 : 0a __ __ ASL
0d72 : 85 1b __ STA ACCU + 0 ; (buff + 1)
0d74 : 98 __ __ TYA
0d75 : 2a __ __ ROL
0d76 : 06 1b __ ASL ACCU + 0 ; (buff + 1)
0d78 : 2a __ __ ROL
0d79 : aa __ __ TAX
0d7a : 18 __ __ CLC
0d7b : a5 1b __ LDA ACCU + 0 ; (buff + 1)
0d7d : 65 43 __ ADC T0 + 0 
0d7f : 0a __ __ ASL
0d80 : 18 __ __ CLC
0d81 : 65 47 __ ADC T2 + 0 
0d83 : 38 __ __ SEC
0d84 : e9 30 __ SBC #$30
0d86 : 85 43 __ STA T0 + 0 
0d88 : b1 55 __ LDA (T3 + 0),y 
0d8a : 85 47 __ STA T2 + 0 
0d8c : e6 55 __ INC T3 + 0 
0d8e : d0 02 __ BNE $0d92 ; (sformat.s114 + 0)
.s113:
0d90 : e6 56 __ INC T3 + 1 
.s114:
0d92 : c9 30 __ CMP #$30
0d94 : 90 04 __ BCC $0d9a ; (sformat.s104 + 0)
.s82:
0d96 : c9 3a __ CMP #$3a
0d98 : 90 d5 __ BCC $0d6f ; (sformat.l83 + 0)
.s104:
0d9a : 86 1c __ STX ACCU + 1 ; (fmt + 0)
0d9c : a6 43 __ LDX T0 + 0 
0d9e : 8e d3 9f STX $9fd3 ; (si.width + 0)
.s22:
0da1 : c9 2e __ CMP #$2e
0da3 : d0 3b __ BNE $0de0 ; (sformat.s23 + 0)
.s76:
0da5 : a9 00 __ LDA #$00
0da7 : a6 1c __ LDX ACCU + 1 ; (fmt + 0)
0da9 : 4c c3 0d JMP $0dc3 ; (sformat.l77 + 0)
.s79:
0dac : a5 43 __ LDA T0 + 0 
0dae : 0a __ __ ASL
0daf : 85 1b __ STA ACCU + 0 ; (buff + 1)
0db1 : 98 __ __ TYA
0db2 : 2a __ __ ROL
0db3 : 06 1b __ ASL ACCU + 0 ; (buff + 1)
0db5 : 2a __ __ ROL
0db6 : aa __ __ TAX
0db7 : 18 __ __ CLC
0db8 : a5 1b __ LDA ACCU + 0 ; (buff + 1)
0dba : 65 43 __ ADC T0 + 0 
0dbc : 0a __ __ ASL
0dbd : 18 __ __ CLC
0dbe : 65 47 __ ADC T2 + 0 
0dc0 : 38 __ __ SEC
0dc1 : e9 30 __ SBC #$30
.l77:
0dc3 : 85 43 __ STA T0 + 0 
0dc5 : a0 00 __ LDY #$00
0dc7 : b1 55 __ LDA (T3 + 0),y 
0dc9 : 85 47 __ STA T2 + 0 
0dcb : e6 55 __ INC T3 + 0 
0dcd : d0 02 __ BNE $0dd1 ; (sformat.s108 + 0)
.s107:
0dcf : e6 56 __ INC T3 + 1 
.s108:
0dd1 : c9 30 __ CMP #$30
0dd3 : 90 04 __ BCC $0dd9 ; (sformat.s103 + 0)
.s78:
0dd5 : c9 3a __ CMP #$3a
0dd7 : 90 d3 __ BCC $0dac ; (sformat.s79 + 0)
.s103:
0dd9 : 86 1c __ STX ACCU + 1 ; (fmt + 0)
0ddb : a6 43 __ LDX T0 + 0 
0ddd : 8e d4 9f STX $9fd4 ; (si.precision + 0)
.s23:
0de0 : c9 64 __ CMP #$64
0de2 : f0 0c __ BEQ $0df0 ; (sformat.s75 + 0)
.s24:
0de4 : c9 44 __ CMP #$44
0de6 : f0 08 __ BEQ $0df0 ; (sformat.s75 + 0)
.s25:
0de8 : c9 69 __ CMP #$69
0dea : f0 04 __ BEQ $0df0 ; (sformat.s75 + 0)
.s26:
0dec : c9 49 __ CMP #$49
0dee : d0 07 __ BNE $0df7 ; (sformat.s27 + 0)
.s75:
0df0 : a9 01 __ LDA #$01
.s93:
0df2 : 85 13 __ STA P6 
0df4 : 4c 36 10 JMP $1036 ; (sformat.s73 + 0)
.s27:
0df7 : c9 75 __ CMP #$75
0df9 : f0 04 __ BEQ $0dff ; (sformat.s74 + 0)
.s28:
0dfb : c9 55 __ CMP #$55
0dfd : d0 04 __ BNE $0e03 ; (sformat.s29 + 0)
.s74:
0dff : a9 00 __ LDA #$00
0e01 : f0 ef __ BEQ $0df2 ; (sformat.s93 + 0)
.s29:
0e03 : c9 78 __ CMP #$78
0e05 : f0 04 __ BEQ $0e0b ; (sformat.s72 + 0)
.s30:
0e07 : c9 58 __ CMP #$58
0e09 : d0 13 __ BNE $0e1e ; (sformat.s31 + 0)
.s72:
0e0b : 29 e0 __ AND #$e0
0e0d : 09 01 __ ORA #$01
0e0f : 8d d5 9f STA $9fd5 ; (si.cha + 0)
0e12 : a9 00 __ LDA #$00
0e14 : 85 13 __ STA P6 
0e16 : a9 10 __ LDA #$10
0e18 : 8d d6 9f STA $9fd6 ; (si.base + 0)
0e1b : 4c 36 10 JMP $1036 ; (sformat.s73 + 0)
.s31:
0e1e : c9 6c __ CMP #$6c
0e20 : d0 03 __ BNE $0e25 ; (sformat.s32 + 0)
0e22 : 4c a7 0f JMP $0fa7 ; (sformat.s60 + 0)
.s32:
0e25 : c9 4c __ CMP #$4c
0e27 : f0 f9 __ BEQ $0e22 ; (sformat.s31 + 4)
.s33:
0e29 : c9 66 __ CMP #$66
0e2b : f0 14 __ BEQ $0e41 ; (sformat.s59 + 0)
.s34:
0e2d : c9 67 __ CMP #$67
0e2f : f0 10 __ BEQ $0e41 ; (sformat.s59 + 0)
.s35:
0e31 : c9 65 __ CMP #$65
0e33 : f0 0c __ BEQ $0e41 ; (sformat.s59 + 0)
.s36:
0e35 : c9 46 __ CMP #$46
0e37 : f0 08 __ BEQ $0e41 ; (sformat.s59 + 0)
.s37:
0e39 : c9 47 __ CMP #$47
0e3b : f0 04 __ BEQ $0e41 ; (sformat.s59 + 0)
.s38:
0e3d : c9 45 __ CMP #$45
0e3f : d0 5c __ BNE $0e9d ; (sformat.s39 + 0)
.s59:
0e41 : a5 57 __ LDA T4 + 0 
0e43 : 85 13 __ STA P6 
0e45 : a5 58 __ LDA T4 + 1 
0e47 : 85 14 __ STA P7 
0e49 : a5 47 __ LDA T2 + 0 
0e4b : 29 e0 __ AND #$e0
0e4d : 09 01 __ ORA #$01
0e4f : 8d d5 9f STA $9fd5 ; (si.cha + 0)
0e52 : ad ef 9f LDA $9fef ; (sstack + 5)
0e55 : 85 59 __ STA T5 + 0 
0e57 : a9 d2 __ LDA #$d2
0e59 : 85 11 __ STA P4 
0e5b : a9 9f __ LDA #$9f
0e5d : 85 12 __ STA P5 
0e5f : ad f0 9f LDA $9ff0 ; (sstack + 6)
0e62 : 85 5a __ STA T5 + 1 
0e64 : a0 00 __ LDY #$00
0e66 : b1 59 __ LDA (T5 + 0),y 
0e68 : 85 15 __ STA P8 
0e6a : c8 __ __ INY
0e6b : b1 59 __ LDA (T5 + 0),y 
0e6d : 85 16 __ STA P9 
0e6f : c8 __ __ INY
0e70 : b1 59 __ LDA (T5 + 0),y 
0e72 : 85 17 __ STA P10 
0e74 : c8 __ __ INY
0e75 : b1 59 __ LDA (T5 + 0),y 
0e77 : 85 18 __ STA P11 
0e79 : a5 47 __ LDA T2 + 0 
0e7b : ed d5 9f SBC $9fd5 ; (si.cha + 0)
0e7e : 18 __ __ CLC
0e7f : 69 61 __ ADC #$61
0e81 : 8d ea 9f STA $9fea ; (sstack + 0)
0e84 : 20 e8 12 JSR $12e8 ; (nformf.s1 + 0)
0e87 : a5 1b __ LDA ACCU + 0 ; (buff + 1)
0e89 : 85 5b __ STA T6 + 0 
0e8b : 18 __ __ CLC
0e8c : a5 59 __ LDA T5 + 0 
0e8e : 69 04 __ ADC #$04
0e90 : 8d ef 9f STA $9fef ; (sstack + 5)
0e93 : a5 5a __ LDA T5 + 1 
0e95 : 69 00 __ ADC #$00
0e97 : 8d f0 9f STA $9ff0 ; (sstack + 6)
0e9a : 4c 4f 0c JMP $0c4f ; (sformat.l5 + 0)
.s39:
0e9d : c9 73 __ CMP #$73
0e9f : f0 3b __ BEQ $0edc ; (sformat.s47 + 0)
.s40:
0ea1 : c9 53 __ CMP #$53
0ea3 : f0 37 __ BEQ $0edc ; (sformat.s47 + 0)
.s41:
0ea5 : c9 63 __ CMP #$63
0ea7 : f0 12 __ BEQ $0ebb ; (sformat.s46 + 0)
.s42:
0ea9 : c9 43 __ CMP #$43
0eab : f0 0e __ BEQ $0ebb ; (sformat.s46 + 0)
.s43:
0ead : aa __ __ TAX
0eae : f0 ea __ BEQ $0e9a ; (sformat.s59 + 89)
.s44:
0eb0 : a0 00 __ LDY #$00
0eb2 : 91 57 __ STA (T4 + 0),y 
.s45:
0eb4 : a9 01 __ LDA #$01
.s96:
0eb6 : 85 5b __ STA T6 + 0 
0eb8 : 4c 4f 0c JMP $0c4f ; (sformat.l5 + 0)
.s46:
0ebb : ad ef 9f LDA $9fef ; (sstack + 5)
0ebe : 85 43 __ STA T0 + 0 
0ec0 : ad f0 9f LDA $9ff0 ; (sstack + 6)
0ec3 : 85 44 __ STA T0 + 1 
0ec5 : a0 00 __ LDY #$00
0ec7 : b1 43 __ LDA (T0 + 0),y 
0ec9 : 91 57 __ STA (T4 + 0),y 
0ecb : a5 43 __ LDA T0 + 0 
0ecd : 69 01 __ ADC #$01
0ecf : 8d ef 9f STA $9fef ; (sstack + 5)
0ed2 : a5 44 __ LDA T0 + 1 
0ed4 : 69 00 __ ADC #$00
0ed6 : 8d f0 9f STA $9ff0 ; (sstack + 6)
0ed9 : 4c b4 0e JMP $0eb4 ; (sformat.s45 + 0)
.s47:
0edc : ad ef 9f LDA $9fef ; (sstack + 5)
0edf : 85 43 __ STA T0 + 0 
0ee1 : 69 01 __ ADC #$01
0ee3 : 8d ef 9f STA $9fef ; (sstack + 5)
0ee6 : ad f0 9f LDA $9ff0 ; (sstack + 6)
0ee9 : 85 44 __ STA T0 + 1 
0eeb : 69 00 __ ADC #$00
0eed : 8d f0 9f STA $9ff0 ; (sstack + 6)
0ef0 : a0 00 __ LDY #$00
0ef2 : 84 5c __ STY T7 + 0 
0ef4 : b1 43 __ LDA (T0 + 0),y 
0ef6 : 85 1b __ STA ACCU + 0 ; (buff + 1)
0ef8 : 85 53 __ STA T1 + 0 
0efa : c8 __ __ INY
0efb : b1 43 __ LDA (T0 + 0),y 
0efd : 85 1c __ STA ACCU + 1 ; (fmt + 0)
0eff : 85 54 __ STA T1 + 1 
0f01 : ad d3 9f LDA $9fd3 ; (si.width + 0)
0f04 : f0 0c __ BEQ $0f12 ; (sformat.s48 + 0)
.s100:
0f06 : 88 __ __ DEY
0f07 : b1 1b __ LDA (ACCU + 0),y ; (buff + 1)
0f09 : f0 05 __ BEQ $0f10 ; (sformat.s101 + 0)
.l58:
0f0b : c8 __ __ INY
0f0c : b1 1b __ LDA (ACCU + 0),y ; (buff + 1)
0f0e : d0 fb __ BNE $0f0b ; (sformat.l58 + 0)
.s101:
0f10 : 84 5c __ STY T7 + 0 
.s48:
0f12 : ad d8 9f LDA $9fd8 ; (si.left + 0)
0f15 : 85 59 __ STA T5 + 0 
0f17 : d0 19 __ BNE $0f32 ; (sformat.s49 + 0)
.s98:
0f19 : a6 5c __ LDX T7 + 0 
0f1b : ec d3 9f CPX $9fd3 ; (si.width + 0)
0f1e : a0 00 __ LDY #$00
0f20 : b0 0c __ BCS $0f2e ; (sformat.s99 + 0)
.l57:
0f22 : ad d2 9f LDA $9fd2 ; (si.fill + 0)
0f25 : 91 57 __ STA (T4 + 0),y 
0f27 : c8 __ __ INY
0f28 : e8 __ __ INX
0f29 : ec d3 9f CPX $9fd3 ; (si.width + 0)
0f2c : 90 f4 __ BCC $0f22 ; (sformat.l57 + 0)
.s99:
0f2e : 86 5c __ STX T7 + 0 
0f30 : 84 5b __ STY T6 + 0 
.s49:
0f32 : ac f1 9f LDY $9ff1 ; (sstack + 7)
0f35 : d0 48 __ BNE $0f7f ; (sformat.s54 + 0)
.s50:
0f37 : b1 1b __ LDA (ACCU + 0),y ; (buff + 1)
0f39 : f0 23 __ BEQ $0f5e ; (sformat.s51 + 0)
.s53:
0f3b : 18 __ __ CLC
0f3c : a5 1b __ LDA ACCU + 0 ; (buff + 1)
0f3e : 69 01 __ ADC #$01
0f40 : 85 43 __ STA T0 + 0 
0f42 : a5 1c __ LDA ACCU + 1 ; (fmt + 0)
0f44 : 69 00 __ ADC #$00
0f46 : 85 44 __ STA T0 + 1 
0f48 : b1 1b __ LDA (ACCU + 0),y ; (buff + 1)
.l92:
0f4a : a4 5b __ LDY T6 + 0 
0f4c : 91 57 __ STA (T4 + 0),y 
0f4e : e6 5b __ INC T6 + 0 
0f50 : a0 00 __ LDY #$00
0f52 : b1 43 __ LDA (T0 + 0),y 
0f54 : a8 __ __ TAY
0f55 : e6 43 __ INC T0 + 0 
0f57 : d0 02 __ BNE $0f5b ; (sformat.s112 + 0)
.s111:
0f59 : e6 44 __ INC T0 + 1 
.s112:
0f5b : 98 __ __ TYA
0f5c : d0 ec __ BNE $0f4a ; (sformat.l92 + 0)
.s51:
0f5e : a5 59 __ LDA T5 + 0 
0f60 : d0 03 __ BNE $0f65 ; (sformat.s97 + 0)
0f62 : 4c 4f 0c JMP $0c4f ; (sformat.l5 + 0)
.s97:
0f65 : a6 5c __ LDX T7 + 0 
0f67 : ec d3 9f CPX $9fd3 ; (si.width + 0)
0f6a : a4 5b __ LDY T6 + 0 
0f6c : b0 0c __ BCS $0f7a ; (sformat.s102 + 0)
.l52:
0f6e : ad d2 9f LDA $9fd2 ; (si.fill + 0)
0f71 : 91 57 __ STA (T4 + 0),y 
0f73 : c8 __ __ INY
0f74 : e8 __ __ INX
0f75 : ec d3 9f CPX $9fd3 ; (si.width + 0)
0f78 : 90 f4 __ BCC $0f6e ; (sformat.l52 + 0)
.s102:
0f7a : 84 5b __ STY T6 + 0 
0f7c : 4c 4f 0c JMP $0c4f ; (sformat.l5 + 0)
.s54:
0f7f : a4 5b __ LDY T6 + 0 
0f81 : f0 11 __ BEQ $0f94 ; (sformat.s55 + 0)
.s56:
0f83 : a5 57 __ LDA T4 + 0 
0f85 : 85 0e __ STA P1 
0f87 : a5 58 __ LDA T4 + 1 
0f89 : 85 0f __ STA P2 
0f8b : a9 00 __ LDA #$00
0f8d : 85 5b __ STA T6 + 0 
0f8f : 91 0e __ STA (P1),y 
0f91 : 20 70 10 JSR $1070 ; (puts.l4 + 0)
.s55:
0f94 : a5 53 __ LDA T1 + 0 
0f96 : 85 0e __ STA P1 
0f98 : a5 54 __ LDA T1 + 1 
0f9a : 85 0f __ STA P2 
0f9c : 20 70 10 JSR $1070 ; (puts.l4 + 0)
0f9f : ad d8 9f LDA $9fd8 ; (si.left + 0)
0fa2 : d0 c1 __ BNE $0f65 ; (sformat.s97 + 0)
0fa4 : 4c 4f 0c JMP $0c4f ; (sformat.l5 + 0)
.s60:
0fa7 : ad ef 9f LDA $9fef ; (sstack + 5)
0faa : 85 43 __ STA T0 + 0 
0fac : 69 03 __ ADC #$03
0fae : 8d ef 9f STA $9fef ; (sstack + 5)
0fb1 : ad f0 9f LDA $9ff0 ; (sstack + 6)
0fb4 : 85 44 __ STA T0 + 1 
0fb6 : 69 00 __ ADC #$00
0fb8 : 8d f0 9f STA $9ff0 ; (sstack + 6)
0fbb : a0 00 __ LDY #$00
0fbd : b1 55 __ LDA (T3 + 0),y 
0fbf : aa __ __ TAX
0fc0 : e6 55 __ INC T3 + 0 
0fc2 : d0 02 __ BNE $0fc6 ; (sformat.s110 + 0)
.s109:
0fc4 : e6 56 __ INC T3 + 1 
.s110:
0fc6 : b1 43 __ LDA (T0 + 0),y 
0fc8 : 85 1b __ STA ACCU + 0 ; (buff + 1)
0fca : 85 11 __ STA P4 
0fcc : a0 01 __ LDY #$01
0fce : b1 43 __ LDA (T0 + 0),y 
0fd0 : 85 1c __ STA ACCU + 1 ; (fmt + 0)
0fd2 : 85 12 __ STA P5 
0fd4 : c8 __ __ INY
0fd5 : b1 43 __ LDA (T0 + 0),y 
0fd7 : 85 1d __ STA ACCU + 2 ; (fmt + 1)
0fd9 : 85 13 __ STA P6 
0fdb : c8 __ __ INY
0fdc : b1 43 __ LDA (T0 + 0),y 
0fde : 85 14 __ STA P7 
0fe0 : e0 64 __ CPX #$64
0fe2 : f0 0c __ BEQ $0ff0 ; (sformat.s71 + 0)
.s61:
0fe4 : e0 44 __ CPX #$44
0fe6 : f0 08 __ BEQ $0ff0 ; (sformat.s71 + 0)
.s62:
0fe8 : e0 69 __ CPX #$69
0fea : f0 04 __ BEQ $0ff0 ; (sformat.s71 + 0)
.s63:
0fec : e0 49 __ CPX #$49
0fee : d0 1c __ BNE $100c ; (sformat.s64 + 0)
.s71:
0ff0 : a9 01 __ LDA #$01
.s94:
0ff2 : 85 15 __ STA P8 
.s69:
0ff4 : a5 57 __ LDA T4 + 0 
0ff6 : 85 0f __ STA P2 
0ff8 : a5 58 __ LDA T4 + 1 
0ffa : 85 10 __ STA P3 
0ffc : a9 d2 __ LDA #$d2
0ffe : 85 0d __ STA P0 
1000 : a9 9f __ LDA #$9f
1002 : 85 0e __ STA P1 
1004 : 20 9e 11 JSR $119e ; (nforml.s4 + 0)
1007 : a5 1b __ LDA ACCU + 0 ; (buff + 1)
1009 : 4c b6 0e JMP $0eb6 ; (sformat.s96 + 0)
.s64:
100c : e0 75 __ CPX #$75
100e : f0 04 __ BEQ $1014 ; (sformat.s70 + 0)
.s65:
1010 : e0 55 __ CPX #$55
1012 : d0 04 __ BNE $1018 ; (sformat.s66 + 0)
.s70:
1014 : a9 00 __ LDA #$00
1016 : f0 da __ BEQ $0ff2 ; (sformat.s94 + 0)
.s66:
1018 : e0 78 __ CPX #$78
101a : f0 06 __ BEQ $1022 ; (sformat.s68 + 0)
.s67:
101c : 85 1e __ STA ACCU + 3 ; (fps + 0)
101e : e0 58 __ CPX #$58
1020 : d0 82 __ BNE $0fa4 ; (sformat.s55 + 16)
.s68:
1022 : a9 00 __ LDA #$00
1024 : 85 15 __ STA P8 
1026 : a9 10 __ LDA #$10
1028 : 8d d6 9f STA $9fd6 ; (si.base + 0)
102b : 8a __ __ TXA
102c : 29 e0 __ AND #$e0
102e : 09 01 __ ORA #$01
1030 : 8d d5 9f STA $9fd5 ; (si.cha + 0)
1033 : 4c f4 0f JMP $0ff4 ; (sformat.s69 + 0)
.s73:
1036 : a5 57 __ LDA T4 + 0 
1038 : 85 0f __ STA P2 
103a : a5 58 __ LDA T4 + 1 
103c : 85 10 __ STA P3 
103e : ad ef 9f LDA $9fef ; (sstack + 5)
1041 : 85 43 __ STA T0 + 0 
1043 : ad f0 9f LDA $9ff0 ; (sstack + 6)
1046 : 85 44 __ STA T0 + 1 
1048 : a0 00 __ LDY #$00
104a : b1 43 __ LDA (T0 + 0),y 
104c : 85 11 __ STA P4 
104e : c8 __ __ INY
104f : b1 43 __ LDA (T0 + 0),y 
1051 : 85 12 __ STA P5 
1053 : 18 __ __ CLC
1054 : a5 43 __ LDA T0 + 0 
1056 : 69 02 __ ADC #$02
1058 : 8d ef 9f STA $9fef ; (sstack + 5)
105b : a5 44 __ LDA T0 + 1 
105d : 69 00 __ ADC #$00
105f : 8d f0 9f STA $9ff0 ; (sstack + 6)
1062 : a9 d2 __ LDA #$d2
1064 : 85 0d __ STA P0 
1066 : a9 9f __ LDA #$9f
1068 : 85 0e __ STA P1 
106a : 20 83 10 JSR $1083 ; (nformi.s4 + 0)
106d : 4c b6 0e JMP $0eb6 ; (sformat.s96 + 0)
--------------------------------------------------------------------
puts: ; puts(const u8*)->void
;  12, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64/oscar64/include/stdio.h"
.l4:
1070 : a0 00 __ LDY #$00
1072 : b1 0e __ LDA (P1),y ; (str + 0)
1074 : d0 01 __ BNE $1077 ; (puts.s5 + 0)
.s3:
1076 : 60 __ __ RTS
.s5:
1077 : e6 0e __ INC P1 ; (str + 0)
1079 : d0 02 __ BNE $107d ; (puts.s7 + 0)
.s6:
107b : e6 0f __ INC P2 ; (str + 1)
.s7:
107d : 20 ef 0a JSR $0aef ; (putpch.s4 + 0)
1080 : 4c 70 10 JMP $1070 ; (puts.l4 + 0)
--------------------------------------------------------------------
nformi: ; nformi(const struct sinfo*,u8*,i16,bool)->u8
;  79, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64/oscar64/include/stdio.c"
.s4:
1083 : a9 00 __ LDA #$00
1085 : 85 43 __ STA T5 + 0 
1087 : a0 04 __ LDY #$04
1089 : b1 0d __ LDA (P0),y ; (si + 0)
108b : 85 44 __ STA T6 + 0 
108d : a5 13 __ LDA P6 ; (s + 0)
108f : f0 13 __ BEQ $10a4 ; (nformi.s5 + 0)
.s33:
1091 : 24 12 __ BIT P5 ; (v + 1)
1093 : 10 0f __ BPL $10a4 ; (nformi.s5 + 0)
.s34:
1095 : 38 __ __ SEC
1096 : a9 00 __ LDA #$00
1098 : e5 11 __ SBC P4 ; (v + 0)
109a : 85 11 __ STA P4 ; (v + 0)
109c : a9 00 __ LDA #$00
109e : e5 12 __ SBC P5 ; (v + 1)
10a0 : 85 12 __ STA P5 ; (v + 1)
10a2 : e6 43 __ INC T5 + 0 
.s5:
10a4 : a9 10 __ LDA #$10
10a6 : 85 45 __ STA T7 + 0 
10a8 : a5 11 __ LDA P4 ; (v + 0)
10aa : 05 12 __ ORA P5 ; (v + 1)
10ac : f0 33 __ BEQ $10e1 ; (nformi.s6 + 0)
.s28:
10ae : a5 11 __ LDA P4 ; (v + 0)
10b0 : 85 1b __ STA ACCU + 0 
10b2 : a5 12 __ LDA P5 ; (v + 1)
10b4 : 85 1c __ STA ACCU + 1 
.l29:
10b6 : a5 44 __ LDA T6 + 0 
10b8 : 85 03 __ STA WORK + 0 
10ba : a9 00 __ LDA #$00
10bc : 85 04 __ STA WORK + 1 
10be : 20 f5 23 JSR $23f5 ; (divmod + 0)
10c1 : a5 05 __ LDA WORK + 2 
10c3 : c9 0a __ CMP #$0a
10c5 : b0 04 __ BCS $10cb ; (nformi.s32 + 0)
.s30:
10c7 : a9 30 __ LDA #$30
10c9 : 90 06 __ BCC $10d1 ; (nformi.s31 + 0)
.s32:
10cb : a0 03 __ LDY #$03
10cd : b1 0d __ LDA (P0),y ; (si + 0)
10cf : e9 0a __ SBC #$0a
.s31:
10d1 : 18 __ __ CLC
10d2 : 65 05 __ ADC WORK + 2 
10d4 : a6 45 __ LDX T7 + 0 
10d6 : 9d d9 9f STA $9fd9,x ; (si.prefix + 0)
10d9 : c6 45 __ DEC T7 + 0 
10db : a5 1b __ LDA ACCU + 0 
10dd : 05 1c __ ORA ACCU + 1 
10df : d0 d5 __ BNE $10b6 ; (nformi.l29 + 0)
.s6:
10e1 : a0 02 __ LDY #$02
10e3 : b1 0d __ LDA (P0),y ; (si + 0)
10e5 : c9 ff __ CMP #$ff
10e7 : d0 04 __ BNE $10ed ; (nformi.s27 + 0)
.s7:
10e9 : a9 0f __ LDA #$0f
10eb : d0 05 __ BNE $10f2 ; (nformi.s39 + 0)
.s27:
10ed : 38 __ __ SEC
10ee : a9 10 __ LDA #$10
10f0 : f1 0d __ SBC (P0),y ; (si + 0)
.s39:
10f2 : c5 45 __ CMP T7 + 0 
10f4 : b0 0e __ BCS $1104 ; (nformi.s8 + 0)
.s26:
10f6 : a8 __ __ TAY
10f7 : a9 30 __ LDA #$30
.l40:
10f9 : a6 45 __ LDX T7 + 0 
10fb : 9d d9 9f STA $9fd9,x ; (si.prefix + 0)
10fe : c6 45 __ DEC T7 + 0 
1100 : c4 45 __ CPY T7 + 0 
1102 : 90 f5 __ BCC $10f9 ; (nformi.l40 + 0)
.s8:
1104 : a0 07 __ LDY #$07
1106 : b1 0d __ LDA (P0),y ; (si + 0)
1108 : f0 1c __ BEQ $1126 ; (nformi.s9 + 0)
.s24:
110a : a5 44 __ LDA T6 + 0 
110c : c9 10 __ CMP #$10
110e : d0 16 __ BNE $1126 ; (nformi.s9 + 0)
.s25:
1110 : a0 03 __ LDY #$03
1112 : b1 0d __ LDA (P0),y ; (si + 0)
1114 : a8 __ __ TAY
1115 : a9 30 __ LDA #$30
1117 : a6 45 __ LDX T7 + 0 
1119 : 9d d8 9f STA $9fd8,x ; (si.left + 0)
111c : 98 __ __ TYA
111d : 69 16 __ ADC #$16
111f : 9d d9 9f STA $9fd9,x ; (si.prefix + 0)
1122 : ca __ __ DEX
1123 : ca __ __ DEX
1124 : 86 45 __ STX T7 + 0 
.s9:
1126 : a9 00 __ LDA #$00
1128 : 85 1b __ STA ACCU + 0 
112a : a5 43 __ LDA T5 + 0 
112c : f0 0c __ BEQ $113a ; (nformi.s10 + 0)
.s23:
112e : a9 2d __ LDA #$2d
.s22:
1130 : a6 45 __ LDX T7 + 0 
1132 : 9d d9 9f STA $9fd9,x ; (si.prefix + 0)
1135 : c6 45 __ DEC T7 + 0 
1137 : 4c 44 11 JMP $1144 ; (nformi.s11 + 0)
.s10:
113a : a0 05 __ LDY #$05
113c : b1 0d __ LDA (P0),y ; (si + 0)
113e : f0 04 __ BEQ $1144 ; (nformi.s11 + 0)
.s21:
1140 : a9 2b __ LDA #$2b
1142 : d0 ec __ BNE $1130 ; (nformi.s22 + 0)
.s11:
1144 : a0 06 __ LDY #$06
1146 : a6 45 __ LDX T7 + 0 
1148 : b1 0d __ LDA (P0),y ; (si + 0)
114a : d0 2b __ BNE $1177 ; (nformi.s17 + 0)
.l12:
114c : 8a __ __ TXA
114d : 18 __ __ CLC
114e : a0 01 __ LDY #$01
1150 : 71 0d __ ADC (P0),y ; (si + 0)
1152 : b0 04 __ BCS $1158 ; (nformi.s15 + 0)
.s16:
1154 : c9 11 __ CMP #$11
1156 : 90 0a __ BCC $1162 ; (nformi.s13 + 0)
.s15:
1158 : a0 00 __ LDY #$00
115a : b1 0d __ LDA (P0),y ; (si + 0)
115c : 9d d9 9f STA $9fd9,x ; (si.prefix + 0)
115f : ca __ __ DEX
1160 : b0 ea __ BCS $114c ; (nformi.l12 + 0)
.s13:
1162 : e0 10 __ CPX #$10
1164 : b0 0e __ BCS $1174 ; (nformi.s41 + 0)
.s14:
1166 : 88 __ __ DEY
.l37:
1167 : bd da 9f LDA $9fda,x ; (buffer[0] + 0)
116a : 91 0f __ STA (P2),y ; (str + 0)
116c : c8 __ __ INY
116d : e8 __ __ INX
116e : e0 10 __ CPX #$10
1170 : 90 f5 __ BCC $1167 ; (nformi.l37 + 0)
.s38:
1172 : 84 1b __ STY ACCU + 0 
.s41:
1174 : a5 1b __ LDA ACCU + 0 
.s3:
1176 : 60 __ __ RTS
.s17:
1177 : e0 10 __ CPX #$10
1179 : b0 1a __ BCS $1195 ; (nformi.l18 + 0)
.s20:
117b : a0 00 __ LDY #$00
.l35:
117d : bd da 9f LDA $9fda,x ; (buffer[0] + 0)
1180 : 91 0f __ STA (P2),y ; (str + 0)
1182 : c8 __ __ INY
1183 : e8 __ __ INX
1184 : e0 10 __ CPX #$10
1186 : 90 f5 __ BCC $117d ; (nformi.l35 + 0)
.s36:
1188 : 84 1b __ STY ACCU + 0 
118a : b0 09 __ BCS $1195 ; (nformi.l18 + 0)
.s19:
118c : 88 __ __ DEY
118d : b1 0d __ LDA (P0),y ; (si + 0)
118f : a4 1b __ LDY ACCU + 0 
1191 : 91 0f __ STA (P2),y ; (str + 0)
1193 : e6 1b __ INC ACCU + 0 
.l18:
1195 : a5 1b __ LDA ACCU + 0 
1197 : a0 01 __ LDY #$01
1199 : d1 0d __ CMP (P0),y ; (si + 0)
119b : 90 ef __ BCC $118c ; (nformi.s19 + 0)
119d : 60 __ __ RTS
--------------------------------------------------------------------
nforml: ; nforml(const struct sinfo*,u8*,i32,bool)->u8
; 137, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64/oscar64/include/stdio.c"
.s4:
119e : a9 00 __ LDA #$00
11a0 : 85 43 __ STA T4 + 0 
11a2 : a5 15 __ LDA P8 ; (s + 0)
11a4 : f0 1f __ BEQ $11c5 ; (nforml.s5 + 0)
.s35:
11a6 : 24 14 __ BIT P7 ; (v + 3)
11a8 : 10 1b __ BPL $11c5 ; (nforml.s5 + 0)
.s36:
11aa : 38 __ __ SEC
11ab : a9 00 __ LDA #$00
11ad : e5 11 __ SBC P4 ; (v + 0)
11af : 85 11 __ STA P4 ; (v + 0)
11b1 : a9 00 __ LDA #$00
11b3 : e5 12 __ SBC P5 ; (v + 1)
11b5 : 85 12 __ STA P5 ; (v + 1)
11b7 : a9 00 __ LDA #$00
11b9 : e5 13 __ SBC P6 ; (v + 2)
11bb : 85 13 __ STA P6 ; (v + 2)
11bd : a9 00 __ LDA #$00
11bf : e5 14 __ SBC P7 ; (v + 3)
11c1 : 85 14 __ STA P7 ; (v + 3)
11c3 : e6 43 __ INC T4 + 0 
.s5:
11c5 : a9 10 __ LDA #$10
11c7 : 85 44 __ STA T5 + 0 
11c9 : a5 14 __ LDA P7 ; (v + 3)
11cb : f0 03 __ BEQ $11d0 ; (nforml.s31 + 0)
11cd : 4c 98 12 JMP $1298 ; (nforml.l28 + 0)
.s31:
11d0 : a5 13 __ LDA P6 ; (v + 2)
11d2 : d0 f9 __ BNE $11cd ; (nforml.s5 + 8)
.s32:
11d4 : a5 12 __ LDA P5 ; (v + 1)
11d6 : d0 f5 __ BNE $11cd ; (nforml.s5 + 8)
.s33:
11d8 : c5 11 __ CMP P4 ; (v + 0)
11da : 90 f1 __ BCC $11cd ; (nforml.s5 + 8)
.s6:
11dc : a0 02 __ LDY #$02
11de : b1 0d __ LDA (P0),y ; (si + 0)
11e0 : c9 ff __ CMP #$ff
11e2 : d0 04 __ BNE $11e8 ; (nforml.s27 + 0)
.s7:
11e4 : a9 0f __ LDA #$0f
11e6 : d0 05 __ BNE $11ed ; (nforml.s41 + 0)
.s27:
11e8 : 38 __ __ SEC
11e9 : a9 10 __ LDA #$10
11eb : f1 0d __ SBC (P0),y ; (si + 0)
.s41:
11ed : c5 44 __ CMP T5 + 0 
11ef : b0 0e __ BCS $11ff ; (nforml.s8 + 0)
.s26:
11f1 : a8 __ __ TAY
11f2 : a9 30 __ LDA #$30
.l42:
11f4 : a6 44 __ LDX T5 + 0 
11f6 : 9d d9 9f STA $9fd9,x ; (si.prefix + 0)
11f9 : c6 44 __ DEC T5 + 0 
11fb : c4 44 __ CPY T5 + 0 
11fd : 90 f5 __ BCC $11f4 ; (nforml.l42 + 0)
.s8:
11ff : a0 07 __ LDY #$07
1201 : b1 0d __ LDA (P0),y ; (si + 0)
1203 : f0 1d __ BEQ $1222 ; (nforml.s9 + 0)
.s24:
1205 : a0 04 __ LDY #$04
1207 : b1 0d __ LDA (P0),y ; (si + 0)
1209 : c9 10 __ CMP #$10
120b : d0 15 __ BNE $1222 ; (nforml.s9 + 0)
.s25:
120d : 88 __ __ DEY
120e : b1 0d __ LDA (P0),y ; (si + 0)
1210 : a8 __ __ TAY
1211 : a9 30 __ LDA #$30
1213 : a6 44 __ LDX T5 + 0 
1215 : 9d d8 9f STA $9fd8,x ; (si.left + 0)
1218 : 98 __ __ TYA
1219 : 69 16 __ ADC #$16
121b : 9d d9 9f STA $9fd9,x ; (si.prefix + 0)
121e : ca __ __ DEX
121f : ca __ __ DEX
1220 : 86 44 __ STX T5 + 0 
.s9:
1222 : a9 00 __ LDA #$00
1224 : 85 1b __ STA ACCU + 0 
1226 : a5 43 __ LDA T4 + 0 
1228 : f0 0c __ BEQ $1236 ; (nforml.s10 + 0)
.s23:
122a : a9 2d __ LDA #$2d
.s22:
122c : a6 44 __ LDX T5 + 0 
122e : 9d d9 9f STA $9fd9,x ; (si.prefix + 0)
1231 : c6 44 __ DEC T5 + 0 
1233 : 4c 40 12 JMP $1240 ; (nforml.s11 + 0)
.s10:
1236 : a0 05 __ LDY #$05
1238 : b1 0d __ LDA (P0),y ; (si + 0)
123a : f0 04 __ BEQ $1240 ; (nforml.s11 + 0)
.s21:
123c : a9 2b __ LDA #$2b
123e : d0 ec __ BNE $122c ; (nforml.s22 + 0)
.s11:
1240 : a6 44 __ LDX T5 + 0 
1242 : a0 06 __ LDY #$06
1244 : b1 0d __ LDA (P0),y ; (si + 0)
1246 : d0 29 __ BNE $1271 ; (nforml.s17 + 0)
.l12:
1248 : 8a __ __ TXA
1249 : 18 __ __ CLC
124a : a0 01 __ LDY #$01
124c : 71 0d __ ADC (P0),y ; (si + 0)
124e : b0 04 __ BCS $1254 ; (nforml.s15 + 0)
.s16:
1250 : c9 11 __ CMP #$11
1252 : 90 0a __ BCC $125e ; (nforml.s13 + 0)
.s15:
1254 : a0 00 __ LDY #$00
1256 : b1 0d __ LDA (P0),y ; (si + 0)
1258 : 9d d9 9f STA $9fd9,x ; (si.prefix + 0)
125b : ca __ __ DEX
125c : b0 ea __ BCS $1248 ; (nforml.l12 + 0)
.s13:
125e : e0 10 __ CPX #$10
1260 : b0 0e __ BCS $1270 ; (nforml.s3 + 0)
.s14:
1262 : 88 __ __ DEY
.l39:
1263 : bd da 9f LDA $9fda,x ; (buffer[0] + 0)
1266 : 91 0f __ STA (P2),y ; (str + 0)
1268 : c8 __ __ INY
1269 : e8 __ __ INX
126a : e0 10 __ CPX #$10
126c : 90 f5 __ BCC $1263 ; (nforml.l39 + 0)
.s40:
126e : 84 1b __ STY ACCU + 0 
.s3:
1270 : 60 __ __ RTS
.s17:
1271 : e0 10 __ CPX #$10
1273 : b0 1a __ BCS $128f ; (nforml.l18 + 0)
.s20:
1275 : a0 00 __ LDY #$00
.l37:
1277 : bd da 9f LDA $9fda,x ; (buffer[0] + 0)
127a : 91 0f __ STA (P2),y ; (str + 0)
127c : c8 __ __ INY
127d : e8 __ __ INX
127e : e0 10 __ CPX #$10
1280 : 90 f5 __ BCC $1277 ; (nforml.l37 + 0)
.s38:
1282 : 84 1b __ STY ACCU + 0 
1284 : b0 09 __ BCS $128f ; (nforml.l18 + 0)
.s19:
1286 : 88 __ __ DEY
1287 : b1 0d __ LDA (P0),y ; (si + 0)
1289 : a4 1b __ LDY ACCU + 0 
128b : 91 0f __ STA (P2),y ; (str + 0)
128d : e6 1b __ INC ACCU + 0 
.l18:
128f : a5 1b __ LDA ACCU + 0 
1291 : a0 01 __ LDY #$01
1293 : d1 0d __ CMP (P0),y ; (si + 0)
1295 : 90 ef __ BCC $1286 ; (nforml.s19 + 0)
1297 : 60 __ __ RTS
.l28:
1298 : a0 04 __ LDY #$04
129a : b1 0d __ LDA (P0),y ; (si + 0)
129c : 85 03 __ STA WORK + 0 
129e : a5 11 __ LDA P4 ; (v + 0)
12a0 : 85 1b __ STA ACCU + 0 
12a2 : a5 12 __ LDA P5 ; (v + 1)
12a4 : 85 1c __ STA ACCU + 1 
12a6 : a5 13 __ LDA P6 ; (v + 2)
12a8 : 85 1d __ STA ACCU + 2 
12aa : a5 14 __ LDA P7 ; (v + 3)
12ac : 85 1e __ STA ACCU + 3 
12ae : a9 00 __ LDA #$00
12b0 : 85 04 __ STA WORK + 1 
12b2 : 85 05 __ STA WORK + 2 
12b4 : 85 06 __ STA WORK + 3 
12b6 : 20 36 25 JSR $2536 ; (divmod32 + 0)
12b9 : a5 07 __ LDA WORK + 4 
12bb : c9 0a __ CMP #$0a
12bd : b0 04 __ BCS $12c3 ; (nforml.s34 + 0)
.s29:
12bf : a9 30 __ LDA #$30
12c1 : 90 06 __ BCC $12c9 ; (nforml.s30 + 0)
.s34:
12c3 : a0 03 __ LDY #$03
12c5 : b1 0d __ LDA (P0),y ; (si + 0)
12c7 : e9 0a __ SBC #$0a
.s30:
12c9 : 18 __ __ CLC
12ca : 65 07 __ ADC WORK + 4 
12cc : a6 44 __ LDX T5 + 0 
12ce : 9d d9 9f STA $9fd9,x ; (si.prefix + 0)
12d1 : c6 44 __ DEC T5 + 0 
12d3 : a5 1b __ LDA ACCU + 0 
12d5 : 85 11 __ STA P4 ; (v + 0)
12d7 : a5 1c __ LDA ACCU + 1 
12d9 : 85 12 __ STA P5 ; (v + 1)
12db : a5 1d __ LDA ACCU + 2 
12dd : 85 13 __ STA P6 ; (v + 2)
12df : a5 1e __ LDA ACCU + 3 
12e1 : 85 14 __ STA P7 ; (v + 3)
12e3 : d0 b3 __ BNE $1298 ; (nforml.l28 + 0)
12e5 : 4c d0 11 JMP $11d0 ; (nforml.s31 + 0)
--------------------------------------------------------------------
nformf: ; nformf(const struct sinfo*,u8*,float,u8)->u8
; 199, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64/oscar64/include/stdio.c"
.s1:
12e8 : a2 03 __ LDX #$03
12ea : b5 53 __ LDA T7 + 0,x 
12ec : 9d e1 9f STA $9fe1,x ; (nformf@stack + 0)
12ef : ca __ __ DEX
12f0 : 10 f8 __ BPL $12ea ; (nformf.s1 + 2)
.s4:
12f2 : a5 16 __ LDA P9 ; (f + 1)
12f4 : 85 44 __ STA T0 + 1 
12f6 : a5 17 __ LDA P10 ; (f + 2)
12f8 : 85 45 __ STA T0 + 2 
12fa : a5 18 __ LDA P11 ; (f + 3)
12fc : 29 7f __ AND #$7f
12fe : 05 17 __ ORA P10 ; (f + 2)
1300 : 05 16 __ ORA P9 ; (f + 1)
1302 : 05 15 __ ORA P8 ; (f + 0)
1304 : f0 21 __ BEQ $1327 ; (nformf.s5 + 0)
.s107:
1306 : 24 18 __ BIT P11 ; (f + 3)
1308 : 10 1d __ BPL $1327 ; (nformf.s5 + 0)
.s106:
130a : a9 2d __ LDA #$2d
130c : a0 00 __ LDY #$00
130e : 91 13 __ STA (P6),y ; (str + 0)
1310 : a5 18 __ LDA P11 ; (f + 3)
1312 : 49 80 __ EOR #$80
1314 : 85 10 __ STA P3 
1316 : 85 18 __ STA P11 ; (f + 3)
1318 : a5 15 __ LDA P8 ; (f + 0)
131a : 85 0d __ STA P0 
131c : a5 16 __ LDA P9 ; (f + 1)
131e : 85 0e __ STA P1 
1320 : a5 17 __ LDA P10 ; (f + 2)
1322 : 85 0f __ STA P2 
1324 : 4c 3e 18 JMP $183e ; (nformf.s104 + 0)
.s5:
1327 : a5 15 __ LDA P8 ; (f + 0)
1329 : 85 0d __ STA P0 
132b : a5 16 __ LDA P9 ; (f + 1)
132d : 85 0e __ STA P1 
132f : a5 17 __ LDA P10 ; (f + 2)
1331 : 85 0f __ STA P2 
1333 : a5 18 __ LDA P11 ; (f + 3)
1335 : 85 10 __ STA P3 
1337 : a0 05 __ LDY #$05
1339 : b1 11 __ LDA (P4),y ; (si + 0)
133b : f0 09 __ BEQ $1346 ; (nformf.s6 + 0)
.s103:
133d : a9 2b __ LDA #$2b
133f : a0 00 __ LDY #$00
1341 : 91 13 __ STA (P6),y ; (str + 0)
1343 : 4c 3e 18 JMP $183e ; (nformf.s104 + 0)
.s6:
1346 : 20 4f 18 JSR $184f ; (isinf.s4 + 0)
1349 : a2 00 __ LDX #$00
134b : 86 54 __ STX T9 + 0 
134d : a8 __ __ TAY
134e : f0 05 __ BEQ $1355 ; (nformf.s7 + 0)
.s101:
1350 : a9 02 __ LDA #$02
1352 : 4c 05 18 JMP $1805 ; (nformf.s102 + 0)
.s7:
1355 : a5 11 __ LDA P4 ; (si + 0)
1357 : 85 4b __ STA T2 + 0 
1359 : a5 12 __ LDA P5 ; (si + 1)
135b : 85 4c __ STA T2 + 1 
135d : a0 02 __ LDY #$02
135f : b1 11 __ LDA (P4),y ; (si + 0)
1361 : c9 ff __ CMP #$ff
1363 : d0 02 __ BNE $1367 ; (nformf.s100 + 0)
.s8:
1365 : a9 06 __ LDA #$06
.s100:
1367 : 85 4d __ STA T3 + 0 
1369 : 85 52 __ STA T6 + 0 
136b : a9 00 __ LDA #$00
136d : 85 4f __ STA T4 + 0 
136f : 85 50 __ STA T4 + 1 
1371 : a5 18 __ LDA P11 ; (f + 3)
1373 : 85 46 __ STA T0 + 3 
1375 : 29 7f __ AND #$7f
1377 : 05 17 __ ORA P10 ; (f + 2)
1379 : 05 16 __ ORA P9 ; (f + 1)
137b : a6 15 __ LDX P8 ; (f + 0)
137d : 86 43 __ STX T0 + 0 
137f : 05 15 __ ORA P8 ; (f + 0)
1381 : d0 03 __ BNE $1386 ; (nformf.s67 + 0)
1383 : 4c ba 14 JMP $14ba ; (nformf.s9 + 0)
.s67:
1386 : a5 18 __ LDA P11 ; (f + 3)
1388 : 10 03 __ BPL $138d ; (nformf.s95 + 0)
138a : 4c 0c 14 JMP $140c ; (nformf.l80 + 0)
.s95:
138d : c9 44 __ CMP #$44
138f : d0 0d __ BNE $139e ; (nformf.l99 + 0)
.s96:
1391 : a5 17 __ LDA P10 ; (f + 2)
1393 : c9 7a __ CMP #$7a
1395 : d0 07 __ BNE $139e ; (nformf.l99 + 0)
.s97:
1397 : a5 16 __ LDA P9 ; (f + 1)
1399 : d0 03 __ BNE $139e ; (nformf.l99 + 0)
.s98:
139b : 8a __ __ TXA
139c : f0 02 __ BEQ $13a0 ; (nformf.l90 + 0)
.l99:
139e : 90 54 __ BCC $13f4 ; (nformf.s68 + 0)
.l90:
13a0 : 18 __ __ CLC
13a1 : a5 4f __ LDA T4 + 0 
13a3 : 69 03 __ ADC #$03
13a5 : 85 4f __ STA T4 + 0 
13a7 : 90 02 __ BCC $13ab ; (nformf.s121 + 0)
.s120:
13a9 : e6 50 __ INC T4 + 1 
.s121:
13ab : a5 43 __ LDA T0 + 0 
13ad : 85 1b __ STA ACCU + 0 
13af : a5 44 __ LDA T0 + 1 
13b1 : 85 1c __ STA ACCU + 1 
13b3 : a5 45 __ LDA T0 + 2 
13b5 : 85 1d __ STA ACCU + 2 
13b7 : a5 46 __ LDA T0 + 3 
13b9 : 85 1e __ STA ACCU + 3 
13bb : a9 00 __ LDA #$00
13bd : 85 03 __ STA WORK + 0 
13bf : 85 04 __ STA WORK + 1 
13c1 : a9 7a __ LDA #$7a
13c3 : 85 05 __ STA WORK + 2 
13c5 : a9 44 __ LDA #$44
13c7 : 85 06 __ STA WORK + 3 
13c9 : 20 27 21 JSR $2127 ; (freg + 20)
13cc : 20 0d 23 JSR $230d ; (crt_fdiv + 0)
13cf : a5 1b __ LDA ACCU + 0 
13d1 : 85 43 __ STA T0 + 0 
13d3 : a5 1c __ LDA ACCU + 1 
13d5 : 85 44 __ STA T0 + 1 
13d7 : a6 1d __ LDX ACCU + 2 
13d9 : 86 45 __ STX T0 + 2 
13db : a5 1e __ LDA ACCU + 3 
13dd : 85 46 __ STA T0 + 3 
13df : 30 13 __ BMI $13f4 ; (nformf.s68 + 0)
.s91:
13e1 : c9 44 __ CMP #$44
13e3 : d0 b9 __ BNE $139e ; (nformf.l99 + 0)
.s92:
13e5 : e0 7a __ CPX #$7a
13e7 : d0 b5 __ BNE $139e ; (nformf.l99 + 0)
.s93:
13e9 : a5 1c __ LDA ACCU + 1 
13eb : 38 __ __ SEC
13ec : d0 b0 __ BNE $139e ; (nformf.l99 + 0)
.s94:
13ee : a5 1b __ LDA ACCU + 0 
13f0 : f0 ae __ BEQ $13a0 ; (nformf.l90 + 0)
13f2 : d0 aa __ BNE $139e ; (nformf.l99 + 0)
.s68:
13f4 : a5 46 __ LDA T0 + 3 
13f6 : 30 14 __ BMI $140c ; (nformf.l80 + 0)
.s86:
13f8 : c9 3f __ CMP #$3f
13fa : d0 0e __ BNE $140a ; (nformf.s85 + 0)
.s87:
13fc : a5 45 __ LDA T0 + 2 
13fe : c9 80 __ CMP #$80
1400 : d0 08 __ BNE $140a ; (nformf.s85 + 0)
.s88:
1402 : a5 44 __ LDA T0 + 1 
1404 : d0 04 __ BNE $140a ; (nformf.s85 + 0)
.s89:
1406 : a5 43 __ LDA T0 + 0 
1408 : f0 49 __ BEQ $1453 ; (nformf.s69 + 0)
.s85:
140a : b0 47 __ BCS $1453 ; (nformf.s69 + 0)
.l80:
140c : 38 __ __ SEC
140d : a5 4f __ LDA T4 + 0 
140f : e9 03 __ SBC #$03
1411 : 85 4f __ STA T4 + 0 
1413 : b0 02 __ BCS $1417 ; (nformf.s116 + 0)
.s115:
1415 : c6 50 __ DEC T4 + 1 
.s116:
1417 : a9 00 __ LDA #$00
1419 : 85 1b __ STA ACCU + 0 
141b : 85 1c __ STA ACCU + 1 
141d : a9 7a __ LDA #$7a
141f : 85 1d __ STA ACCU + 2 
1421 : a9 44 __ LDA #$44
1423 : 85 1e __ STA ACCU + 3 
1425 : a2 43 __ LDX #$43
1427 : 20 17 21 JSR $2117 ; (freg + 4)
142a : 20 45 22 JSR $2245 ; (crt_fmul + 0)
142d : a5 1b __ LDA ACCU + 0 
142f : 85 43 __ STA T0 + 0 
1431 : a5 1c __ LDA ACCU + 1 
1433 : 85 44 __ STA T0 + 1 
1435 : a6 1d __ LDX ACCU + 2 
1437 : 86 45 __ STX T0 + 2 
1439 : a5 1e __ LDA ACCU + 3 
143b : 85 46 __ STA T0 + 3 
143d : 30 cd __ BMI $140c ; (nformf.l80 + 0)
.s81:
143f : c9 3f __ CMP #$3f
1441 : 90 c9 __ BCC $140c ; (nformf.l80 + 0)
.s122:
1443 : d0 0e __ BNE $1453 ; (nformf.s69 + 0)
.s82:
1445 : e0 80 __ CPX #$80
1447 : 90 c3 __ BCC $140c ; (nformf.l80 + 0)
.s123:
1449 : d0 08 __ BNE $1453 ; (nformf.s69 + 0)
.s83:
144b : a5 1c __ LDA ACCU + 1 
144d : d0 bb __ BNE $140a ; (nformf.s85 + 0)
.s84:
144f : a5 1b __ LDA ACCU + 0 
1451 : d0 b7 __ BNE $140a ; (nformf.s85 + 0)
.s69:
1453 : a5 46 __ LDA T0 + 3 
1455 : 30 63 __ BMI $14ba ; (nformf.s9 + 0)
.s75:
1457 : c9 41 __ CMP #$41
1459 : d0 0e __ BNE $1469 ; (nformf.l79 + 0)
.s76:
145b : a5 45 __ LDA T0 + 2 
145d : c9 20 __ CMP #$20
145f : d0 08 __ BNE $1469 ; (nformf.l79 + 0)
.s77:
1461 : a5 44 __ LDA T0 + 1 
1463 : d0 04 __ BNE $1469 ; (nformf.l79 + 0)
.s78:
1465 : a5 43 __ LDA T0 + 0 
1467 : f0 02 __ BEQ $146b ; (nformf.l70 + 0)
.l79:
1469 : 90 4f __ BCC $14ba ; (nformf.s9 + 0)
.l70:
146b : e6 4f __ INC T4 + 0 
146d : d0 02 __ BNE $1471 ; (nformf.s119 + 0)
.s118:
146f : e6 50 __ INC T4 + 1 
.s119:
1471 : a5 43 __ LDA T0 + 0 
1473 : 85 1b __ STA ACCU + 0 
1475 : a5 44 __ LDA T0 + 1 
1477 : 85 1c __ STA ACCU + 1 
1479 : a5 45 __ LDA T0 + 2 
147b : 85 1d __ STA ACCU + 2 
147d : a5 46 __ LDA T0 + 3 
147f : 85 1e __ STA ACCU + 3 
1481 : a9 00 __ LDA #$00
1483 : 85 03 __ STA WORK + 0 
1485 : 85 04 __ STA WORK + 1 
1487 : a9 20 __ LDA #$20
1489 : 85 05 __ STA WORK + 2 
148b : a9 41 __ LDA #$41
148d : 85 06 __ STA WORK + 3 
148f : 20 27 21 JSR $2127 ; (freg + 20)
1492 : 20 0d 23 JSR $230d ; (crt_fdiv + 0)
1495 : a5 1b __ LDA ACCU + 0 
1497 : 85 43 __ STA T0 + 0 
1499 : a5 1c __ LDA ACCU + 1 
149b : 85 44 __ STA T0 + 1 
149d : a6 1d __ LDX ACCU + 2 
149f : 86 45 __ STX T0 + 2 
14a1 : a5 1e __ LDA ACCU + 3 
14a3 : 85 46 __ STA T0 + 3 
14a5 : 30 13 __ BMI $14ba ; (nformf.s9 + 0)
.s71:
14a7 : c9 41 __ CMP #$41
14a9 : d0 be __ BNE $1469 ; (nformf.l79 + 0)
.s72:
14ab : e0 20 __ CPX #$20
14ad : d0 ba __ BNE $1469 ; (nformf.l79 + 0)
.s73:
14af : a5 1c __ LDA ACCU + 1 
14b1 : 38 __ __ SEC
14b2 : d0 b5 __ BNE $1469 ; (nformf.l79 + 0)
.s74:
14b4 : a5 1b __ LDA ACCU + 0 
14b6 : f0 b3 __ BEQ $146b ; (nformf.l70 + 0)
14b8 : d0 af __ BNE $1469 ; (nformf.l79 + 0)
.s9:
14ba : ad ea 9f LDA $9fea ; (sstack + 0)
14bd : c9 65 __ CMP #$65
14bf : d0 04 __ BNE $14c5 ; (nformf.s11 + 0)
.s10:
14c1 : a9 01 __ LDA #$01
14c3 : d0 02 __ BNE $14c7 ; (nformf.s12 + 0)
.s11:
14c5 : a9 00 __ LDA #$00
.s12:
14c7 : 85 55 __ STA T10 + 0 
14c9 : a6 4d __ LDX T3 + 0 
14cb : e8 __ __ INX
14cc : 86 51 __ STX T5 + 0 
14ce : ad ea 9f LDA $9fea ; (sstack + 0)
14d1 : c9 67 __ CMP #$67
14d3 : d0 13 __ BNE $14e8 ; (nformf.s13 + 0)
.s63:
14d5 : a5 50 __ LDA T4 + 1 
14d7 : 30 08 __ BMI $14e1 ; (nformf.s64 + 0)
.s66:
14d9 : d0 06 __ BNE $14e1 ; (nformf.s64 + 0)
.s65:
14db : a5 4f __ LDA T4 + 0 
14dd : c9 04 __ CMP #$04
14df : 90 07 __ BCC $14e8 ; (nformf.s13 + 0)
.s64:
14e1 : a9 01 __ LDA #$01
14e3 : 85 55 __ STA T10 + 0 
14e5 : 4c 6b 17 JMP $176b ; (nformf.s53 + 0)
.s13:
14e8 : a5 55 __ LDA T10 + 0 
14ea : d0 f9 __ BNE $14e5 ; (nformf.s64 + 4)
.s14:
14ec : 24 50 __ BIT T4 + 1 
14ee : 10 43 __ BPL $1533 ; (nformf.s15 + 0)
.s52:
14f0 : a5 43 __ LDA T0 + 0 
14f2 : 85 1b __ STA ACCU + 0 
14f4 : a5 44 __ LDA T0 + 1 
14f6 : 85 1c __ STA ACCU + 1 
14f8 : a5 45 __ LDA T0 + 2 
14fa : 85 1d __ STA ACCU + 2 
14fc : a5 46 __ LDA T0 + 3 
14fe : 85 1e __ STA ACCU + 3 
.l108:
1500 : a9 00 __ LDA #$00
1502 : 85 03 __ STA WORK + 0 
1504 : 85 04 __ STA WORK + 1 
1506 : a9 20 __ LDA #$20
1508 : 85 05 __ STA WORK + 2 
150a : a9 41 __ LDA #$41
150c : 85 06 __ STA WORK + 3 
150e : 20 27 21 JSR $2127 ; (freg + 20)
1511 : 20 0d 23 JSR $230d ; (crt_fdiv + 0)
1514 : 18 __ __ CLC
1515 : a5 4f __ LDA T4 + 0 
1517 : 69 01 __ ADC #$01
1519 : 85 4f __ STA T4 + 0 
151b : a5 50 __ LDA T4 + 1 
151d : 69 00 __ ADC #$00
151f : 85 50 __ STA T4 + 1 
1521 : 30 dd __ BMI $1500 ; (nformf.l108 + 0)
.s109:
1523 : a5 1e __ LDA ACCU + 3 
1525 : 85 46 __ STA T0 + 3 
1527 : a5 1d __ LDA ACCU + 2 
1529 : 85 45 __ STA T0 + 2 
152b : a5 1c __ LDA ACCU + 1 
152d : 85 44 __ STA T0 + 1 
152f : a5 1b __ LDA ACCU + 0 
1531 : 85 43 __ STA T0 + 0 
.s15:
1533 : 18 __ __ CLC
1534 : a5 4d __ LDA T3 + 0 
1536 : 65 4f __ ADC T4 + 0 
1538 : 18 __ __ CLC
1539 : 69 01 __ ADC #$01
153b : 85 51 __ STA T5 + 0 
153d : c9 07 __ CMP #$07
153f : 90 14 __ BCC $1555 ; (nformf.s51 + 0)
.s16:
1541 : ad 57 26 LDA $2657 ; (fround5[0] + 24)
1544 : 85 47 __ STA T1 + 0 
1546 : ad 58 26 LDA $2658 ; (fround5[0] + 25)
1549 : 85 48 __ STA T1 + 1 
154b : ad 59 26 LDA $2659 ; (fround5[0] + 26)
154e : 85 49 __ STA T1 + 2 
1550 : ad 5a 26 LDA $265a ; (fround5[0] + 27)
1553 : b0 15 __ BCS $156a ; (nformf.s17 + 0)
.s51:
1555 : 0a __ __ ASL
1556 : 0a __ __ ASL
1557 : aa __ __ TAX
1558 : bd 3b 26 LDA $263b,x ; (start_vy[0] + 5)
155b : 85 47 __ STA T1 + 0 
155d : bd 3c 26 LDA $263c,x ; (start_vy[0] + 6)
1560 : 85 48 __ STA T1 + 1 
1562 : bd 3d 26 LDA $263d,x ; (start_vy[0] + 7)
1565 : 85 49 __ STA T1 + 2 
1567 : bd 3e 26 LDA $263e,x ; (giocharmap + 0)
.s17:
156a : 85 4a __ STA T1 + 3 
156c : a5 43 __ LDA T0 + 0 
156e : 85 1b __ STA ACCU + 0 
1570 : a5 44 __ LDA T0 + 1 
1572 : 85 1c __ STA ACCU + 1 
1574 : a5 45 __ LDA T0 + 2 
1576 : 85 1d __ STA ACCU + 2 
1578 : a5 46 __ LDA T0 + 3 
157a : 85 1e __ STA ACCU + 3 
157c : a2 47 __ LDX #$47
157e : 20 17 21 JSR $2117 ; (freg + 4)
1581 : 20 5e 21 JSR $215e ; (faddsub + 6)
1584 : a5 1c __ LDA ACCU + 1 
1586 : 85 16 __ STA P9 ; (f + 1)
1588 : a5 1d __ LDA ACCU + 2 
158a : 85 17 __ STA P10 ; (f + 2)
158c : a6 1b __ LDX ACCU + 0 
158e : a5 1e __ LDA ACCU + 3 
1590 : 85 18 __ STA P11 ; (f + 3)
1592 : 30 3a __ BMI $15ce ; (nformf.s18 + 0)
.s46:
1594 : c9 41 __ CMP #$41
1596 : d0 0d __ BNE $15a5 ; (nformf.s50 + 0)
.s47:
1598 : a5 17 __ LDA P10 ; (f + 2)
159a : c9 20 __ CMP #$20
159c : d0 07 __ BNE $15a5 ; (nformf.s50 + 0)
.s48:
159e : a5 16 __ LDA P9 ; (f + 1)
15a0 : d0 03 __ BNE $15a5 ; (nformf.s50 + 0)
.s49:
15a2 : 8a __ __ TXA
15a3 : f0 02 __ BEQ $15a7 ; (nformf.s45 + 0)
.s50:
15a5 : 90 27 __ BCC $15ce ; (nformf.s18 + 0)
.s45:
15a7 : a9 00 __ LDA #$00
15a9 : 85 03 __ STA WORK + 0 
15ab : 85 04 __ STA WORK + 1 
15ad : a9 20 __ LDA #$20
15af : 85 05 __ STA WORK + 2 
15b1 : a9 41 __ LDA #$41
15b3 : 85 06 __ STA WORK + 3 
15b5 : 20 27 21 JSR $2127 ; (freg + 20)
15b8 : 20 0d 23 JSR $230d ; (crt_fdiv + 0)
15bb : a5 1c __ LDA ACCU + 1 
15bd : 85 16 __ STA P9 ; (f + 1)
15bf : a5 1d __ LDA ACCU + 2 
15c1 : 85 17 __ STA P10 ; (f + 2)
15c3 : a5 1e __ LDA ACCU + 3 
15c5 : 85 18 __ STA P11 ; (f + 3)
15c7 : a6 4d __ LDX T3 + 0 
15c9 : ca __ __ DEX
15ca : 86 52 __ STX T6 + 0 
15cc : a6 1b __ LDX ACCU + 0 
.s18:
15ce : 38 __ __ SEC
15cf : a5 51 __ LDA T5 + 0 
15d1 : e5 52 __ SBC T6 + 0 
15d3 : 85 4d __ STA T3 + 0 
15d5 : a5 51 __ LDA T5 + 0 
15d7 : c9 15 __ CMP #$15
15d9 : 90 04 __ BCC $15df ; (nformf.s19 + 0)
.s44:
15db : a9 14 __ LDA #$14
15dd : 85 51 __ STA T5 + 0 
.s19:
15df : a5 4d __ LDA T3 + 0 
15e1 : d0 08 __ BNE $15eb ; (nformf.s21 + 0)
.s20:
15e3 : a9 30 __ LDA #$30
15e5 : a4 54 __ LDY T9 + 0 
15e7 : 91 13 __ STA (P6),y ; (str + 0)
15e9 : e6 54 __ INC T9 + 0 
.s21:
15eb : a9 00 __ LDA #$00
15ed : 85 56 __ STA T11 + 0 
15ef : c5 4d __ CMP T3 + 0 
15f1 : f0 6f __ BEQ $1662 ; (nformf.l43 + 0)
.s23:
15f3 : c9 07 __ CMP #$07
15f5 : 90 04 __ BCC $15fb ; (nformf.s24 + 0)
.l42:
15f7 : a9 30 __ LDA #$30
15f9 : b0 55 __ BCS $1650 ; (nformf.l25 + 0)
.s24:
15fb : 86 1b __ STX ACCU + 0 
15fd : 86 43 __ STX T0 + 0 
15ff : a5 16 __ LDA P9 ; (f + 1)
1601 : 85 1c __ STA ACCU + 1 
1603 : 85 44 __ STA T0 + 1 
1605 : a5 17 __ LDA P10 ; (f + 2)
1607 : 85 1d __ STA ACCU + 2 
1609 : 85 45 __ STA T0 + 2 
160b : a5 18 __ LDA P11 ; (f + 3)
160d : 85 1e __ STA ACCU + 3 
160f : 85 46 __ STA T0 + 3 
1611 : 20 a3 24 JSR $24a3 ; (f32_to_i16 + 0)
1614 : a5 1b __ LDA ACCU + 0 
1616 : 85 53 __ STA T7 + 0 
1618 : 20 ef 24 JSR $24ef ; (sint16_to_float + 0)
161b : a2 43 __ LDX #$43
161d : 20 17 21 JSR $2117 ; (freg + 4)
1620 : a5 1e __ LDA ACCU + 3 
1622 : 49 80 __ EOR #$80
1624 : 85 1e __ STA ACCU + 3 
1626 : 20 5e 21 JSR $215e ; (faddsub + 6)
1629 : a9 00 __ LDA #$00
162b : 85 03 __ STA WORK + 0 
162d : 85 04 __ STA WORK + 1 
162f : a9 20 __ LDA #$20
1631 : 85 05 __ STA WORK + 2 
1633 : a9 41 __ LDA #$41
1635 : 85 06 __ STA WORK + 3 
1637 : 20 27 21 JSR $2127 ; (freg + 20)
163a : 20 45 22 JSR $2245 ; (crt_fmul + 0)
163d : a5 1c __ LDA ACCU + 1 
163f : 85 16 __ STA P9 ; (f + 1)
1641 : a5 1d __ LDA ACCU + 2 
1643 : 85 17 __ STA P10 ; (f + 2)
1645 : a5 1e __ LDA ACCU + 3 
1647 : 85 18 __ STA P11 ; (f + 3)
1649 : 18 __ __ CLC
164a : a5 53 __ LDA T7 + 0 
164c : 69 30 __ ADC #$30
164e : a6 1b __ LDX ACCU + 0 
.l25:
1650 : a4 54 __ LDY T9 + 0 
1652 : 91 13 __ STA (P6),y ; (str + 0)
1654 : e6 54 __ INC T9 + 0 
1656 : e6 56 __ INC T11 + 0 
1658 : a5 56 __ LDA T11 + 0 
165a : c5 51 __ CMP T5 + 0 
165c : b0 14 __ BCS $1672 ; (nformf.s26 + 0)
.s22:
165e : c5 4d __ CMP T3 + 0 
1660 : d0 91 __ BNE $15f3 ; (nformf.s23 + 0)
.l43:
1662 : a9 2e __ LDA #$2e
1664 : a4 54 __ LDY T9 + 0 
1666 : 91 13 __ STA (P6),y ; (str + 0)
1668 : e6 54 __ INC T9 + 0 
166a : a5 56 __ LDA T11 + 0 
166c : c9 07 __ CMP #$07
166e : 90 8b __ BCC $15fb ; (nformf.s24 + 0)
1670 : b0 85 __ BCS $15f7 ; (nformf.l42 + 0)
.s26:
1672 : a5 55 __ LDA T10 + 0 
1674 : f0 66 __ BEQ $16dc ; (nformf.s124 + 0)
.s38:
1676 : a0 03 __ LDY #$03
1678 : b1 4b __ LDA (T2 + 0),y 
167a : 69 03 __ ADC #$03
167c : a4 54 __ LDY T9 + 0 
167e : 91 13 __ STA (P6),y ; (str + 0)
1680 : c8 __ __ INY
1681 : 84 54 __ STY T9 + 0 
1683 : 24 50 __ BIT T4 + 1 
1685 : 30 06 __ BMI $168d ; (nformf.s41 + 0)
.s39:
1687 : a9 2b __ LDA #$2b
1689 : 91 13 __ STA (P6),y ; (str + 0)
168b : d0 11 __ BNE $169e ; (nformf.s40 + 0)
.s41:
168d : a9 2d __ LDA #$2d
168f : 91 13 __ STA (P6),y ; (str + 0)
1691 : 38 __ __ SEC
1692 : a9 00 __ LDA #$00
1694 : e5 4f __ SBC T4 + 0 
1696 : 85 4f __ STA T4 + 0 
1698 : a9 00 __ LDA #$00
169a : e5 50 __ SBC T4 + 1 
169c : 85 50 __ STA T4 + 1 
.s40:
169e : e6 54 __ INC T9 + 0 
16a0 : a5 4f __ LDA T4 + 0 
16a2 : 85 1b __ STA ACCU + 0 
16a4 : a5 50 __ LDA T4 + 1 
16a6 : 85 1c __ STA ACCU + 1 
16a8 : a9 0a __ LDA #$0a
16aa : 85 03 __ STA WORK + 0 
16ac : a9 00 __ LDA #$00
16ae : 85 04 __ STA WORK + 1 
16b0 : 20 bb 23 JSR $23bb ; (divs16 + 0)
16b3 : 18 __ __ CLC
16b4 : a5 1b __ LDA ACCU + 0 
16b6 : 69 30 __ ADC #$30
16b8 : a4 54 __ LDY T9 + 0 
16ba : 91 13 __ STA (P6),y ; (str + 0)
16bc : e6 54 __ INC T9 + 0 
16be : a5 4f __ LDA T4 + 0 
16c0 : 85 1b __ STA ACCU + 0 
16c2 : a5 50 __ LDA T4 + 1 
16c4 : 85 1c __ STA ACCU + 1 
16c6 : a9 0a __ LDA #$0a
16c8 : 85 03 __ STA WORK + 0 
16ca : a9 00 __ LDA #$00
16cc : 85 04 __ STA WORK + 1 
16ce : 20 76 24 JSR $2476 ; (mods16 + 0)
16d1 : 18 __ __ CLC
16d2 : a5 05 __ LDA WORK + 2 
16d4 : 69 30 __ ADC #$30
16d6 : a4 54 __ LDY T9 + 0 
16d8 : 91 13 __ STA (P6),y ; (str + 0)
16da : e6 54 __ INC T9 + 0 
.s124:
16dc : a5 54 __ LDA T9 + 0 
.s27:
16de : a0 01 __ LDY #$01
16e0 : d1 11 __ CMP (P4),y ; (si + 0)
16e2 : b0 6b __ BCS $174f ; (nformf.s3 + 0)
.s28:
16e4 : a0 06 __ LDY #$06
16e6 : b1 11 __ LDA (P4),y ; (si + 0)
16e8 : f0 04 __ BEQ $16ee ; (nformf.s29 + 0)
.s110:
16ea : a6 54 __ LDX T9 + 0 
16ec : 90 6e __ BCC $175c ; (nformf.l36 + 0)
.s29:
16ee : a5 54 __ LDA T9 + 0 
16f0 : f0 3e __ BEQ $1730 ; (nformf.s30 + 0)
.s35:
16f2 : e9 00 __ SBC #$00
16f4 : a8 __ __ TAY
16f5 : a9 00 __ LDA #$00
16f7 : e9 00 __ SBC #$00
16f9 : aa __ __ TAX
16fa : 98 __ __ TYA
16fb : 18 __ __ CLC
16fc : 65 13 __ ADC P6 ; (str + 0)
16fe : 85 47 __ STA T1 + 0 
1700 : 8a __ __ TXA
1701 : 65 14 __ ADC P7 ; (str + 1)
1703 : 85 48 __ STA T1 + 1 
1705 : a9 01 __ LDA #$01
1707 : 85 4b __ STA T2 + 0 
1709 : a6 14 __ LDX P7 ; (str + 1)
170b : 38 __ __ SEC
.l111:
170c : a0 01 __ LDY #$01
170e : b1 11 __ LDA (P4),y ; (si + 0)
1710 : e5 4b __ SBC T2 + 0 
1712 : 85 4d __ STA T3 + 0 
1714 : 8a __ __ TXA
1715 : 69 ff __ ADC #$ff
1717 : 85 4e __ STA T3 + 1 
1719 : 88 __ __ DEY
171a : b1 47 __ LDA (T1 + 0),y 
171c : a4 13 __ LDY P6 ; (str + 0)
171e : 91 4d __ STA (T3 + 0),y 
1720 : a5 47 __ LDA T1 + 0 
1722 : d0 02 __ BNE $1726 ; (nformf.s114 + 0)
.s113:
1724 : c6 48 __ DEC T1 + 1 
.s114:
1726 : c6 47 __ DEC T1 + 0 
1728 : e6 4b __ INC T2 + 0 
172a : a5 54 __ LDA T9 + 0 
172c : c5 4b __ CMP T2 + 0 
172e : b0 dc __ BCS $170c ; (nformf.l111 + 0)
.s30:
1730 : a9 00 __ LDA #$00
1732 : 85 4d __ STA T3 + 0 
1734 : 90 08 __ BCC $173e ; (nformf.l31 + 0)
.s33:
1736 : a9 20 __ LDA #$20
1738 : a4 4d __ LDY T3 + 0 
173a : 91 13 __ STA (P6),y ; (str + 0)
173c : e6 4d __ INC T3 + 0 
.l31:
173e : a0 01 __ LDY #$01
1740 : b1 11 __ LDA (P4),y ; (si + 0)
1742 : 38 __ __ SEC
1743 : e5 54 __ SBC T9 + 0 
1745 : 90 ef __ BCC $1736 ; (nformf.s33 + 0)
.s34:
1747 : c5 4d __ CMP T3 + 0 
1749 : 90 02 __ BCC $174d ; (nformf.s32 + 0)
.s112:
174b : d0 e9 __ BNE $1736 ; (nformf.s33 + 0)
.s32:
174d : b1 11 __ LDA (P4),y ; (si + 0)
.s3:
174f : 85 1b __ STA ACCU + 0 
1751 : a2 03 __ LDX #$03
1753 : bd e1 9f LDA $9fe1,x ; (nformf@stack + 0)
1756 : 95 53 __ STA T7 + 0,x 
1758 : ca __ __ DEX
1759 : 10 f8 __ BPL $1753 ; (nformf.s3 + 4)
175b : 60 __ __ RTS
.l36:
175c : 8a __ __ TXA
175d : a0 01 __ LDY #$01
175f : d1 11 __ CMP (P4),y ; (si + 0)
1761 : b0 ea __ BCS $174d ; (nformf.s32 + 0)
.s37:
1763 : a8 __ __ TAY
1764 : a9 20 __ LDA #$20
1766 : 91 13 __ STA (P6),y ; (str + 0)
1768 : e8 __ __ INX
1769 : 90 f1 __ BCC $175c ; (nformf.l36 + 0)
.s53:
176b : a5 51 __ LDA T5 + 0 
176d : c9 07 __ CMP #$07
176f : 90 14 __ BCC $1785 ; (nformf.s62 + 0)
.s54:
1771 : ad 57 26 LDA $2657 ; (fround5[0] + 24)
1774 : 85 47 __ STA T1 + 0 
1776 : ad 58 26 LDA $2658 ; (fround5[0] + 25)
1779 : 85 48 __ STA T1 + 1 
177b : ad 59 26 LDA $2659 ; (fround5[0] + 26)
177e : 85 49 __ STA T1 + 2 
1780 : ad 5a 26 LDA $265a ; (fround5[0] + 27)
1783 : b0 15 __ BCS $179a ; (nformf.s55 + 0)
.s62:
1785 : 0a __ __ ASL
1786 : 0a __ __ ASL
1787 : aa __ __ TAX
1788 : bd 3b 26 LDA $263b,x ; (start_vy[0] + 5)
178b : 85 47 __ STA T1 + 0 
178d : bd 3c 26 LDA $263c,x ; (start_vy[0] + 6)
1790 : 85 48 __ STA T1 + 1 
1792 : bd 3d 26 LDA $263d,x ; (start_vy[0] + 7)
1795 : 85 49 __ STA T1 + 2 
1797 : bd 3e 26 LDA $263e,x ; (giocharmap + 0)
.s55:
179a : 85 4a __ STA T1 + 3 
179c : a5 43 __ LDA T0 + 0 
179e : 85 1b __ STA ACCU + 0 
17a0 : a5 44 __ LDA T0 + 1 
17a2 : 85 1c __ STA ACCU + 1 
17a4 : a5 45 __ LDA T0 + 2 
17a6 : 85 1d __ STA ACCU + 2 
17a8 : a5 46 __ LDA T0 + 3 
17aa : 85 1e __ STA ACCU + 3 
17ac : a2 47 __ LDX #$47
17ae : 20 17 21 JSR $2117 ; (freg + 4)
17b1 : 20 5e 21 JSR $215e ; (faddsub + 6)
17b4 : a5 1c __ LDA ACCU + 1 
17b6 : 85 16 __ STA P9 ; (f + 1)
17b8 : a5 1d __ LDA ACCU + 2 
17ba : 85 17 __ STA P10 ; (f + 2)
17bc : a6 1b __ LDX ACCU + 0 
17be : a5 1e __ LDA ACCU + 3 
17c0 : 85 18 __ STA P11 ; (f + 3)
17c2 : 10 03 __ BPL $17c7 ; (nformf.s57 + 0)
17c4 : 4c ce 15 JMP $15ce ; (nformf.s18 + 0)
.s57:
17c7 : c9 41 __ CMP #$41
17c9 : d0 0d __ BNE $17d8 ; (nformf.s61 + 0)
.s58:
17cb : a5 17 __ LDA P10 ; (f + 2)
17cd : c9 20 __ CMP #$20
17cf : d0 07 __ BNE $17d8 ; (nformf.s61 + 0)
.s59:
17d1 : a5 16 __ LDA P9 ; (f + 1)
17d3 : d0 03 __ BNE $17d8 ; (nformf.s61 + 0)
.s60:
17d5 : 8a __ __ TXA
17d6 : f0 02 __ BEQ $17da ; (nformf.s56 + 0)
.s61:
17d8 : 90 ea __ BCC $17c4 ; (nformf.s55 + 42)
.s56:
17da : a9 00 __ LDA #$00
17dc : 85 03 __ STA WORK + 0 
17de : 85 04 __ STA WORK + 1 
17e0 : a9 20 __ LDA #$20
17e2 : 85 05 __ STA WORK + 2 
17e4 : a9 41 __ LDA #$41
17e6 : 85 06 __ STA WORK + 3 
17e8 : 20 27 21 JSR $2127 ; (freg + 20)
17eb : 20 0d 23 JSR $230d ; (crt_fdiv + 0)
17ee : a5 1c __ LDA ACCU + 1 
17f0 : 85 16 __ STA P9 ; (f + 1)
17f2 : a5 1d __ LDA ACCU + 2 
17f4 : 85 17 __ STA P10 ; (f + 2)
17f6 : a5 1e __ LDA ACCU + 3 
17f8 : 85 18 __ STA P11 ; (f + 3)
17fa : a6 1b __ LDX ACCU + 0 
17fc : e6 4f __ INC T4 + 0 
17fe : d0 c4 __ BNE $17c4 ; (nformf.s55 + 42)
.s117:
1800 : e6 50 __ INC T4 + 1 
1802 : 4c ce 15 JMP $15ce ; (nformf.s18 + 0)
.s102:
1805 : 85 47 __ STA T1 + 0 
1807 : 8a __ __ TXA
1808 : 18 __ __ CLC
1809 : 65 13 __ ADC P6 ; (str + 0)
180b : 85 43 __ STA T0 + 0 
180d : a5 14 __ LDA P7 ; (str + 1)
180f : 69 00 __ ADC #$00
1811 : 85 44 __ STA T0 + 1 
1813 : a0 03 __ LDY #$03
1815 : b1 11 __ LDA (P4),y ; (si + 0)
1817 : 18 __ __ CLC
1818 : 69 08 __ ADC #$08
181a : a0 00 __ LDY #$00
181c : 91 43 __ STA (T0 + 0),y 
181e : 18 __ __ CLC
181f : a0 03 __ LDY #$03
1821 : b1 11 __ LDA (P4),y ; (si + 0)
1823 : 69 0d __ ADC #$0d
1825 : a0 01 __ LDY #$01
1827 : 91 43 __ STA (T0 + 0),y 
1829 : a0 03 __ LDY #$03
182b : b1 11 __ LDA (P4),y ; (si + 0)
182d : 18 __ __ CLC
182e : 69 05 __ ADC #$05
1830 : a4 47 __ LDY T1 + 0 
1832 : 91 13 __ STA (P6),y ; (str + 0)
1834 : 18 __ __ CLC
1835 : a5 54 __ LDA T9 + 0 
1837 : 69 03 __ ADC #$03
1839 : 85 54 __ STA T9 + 0 
183b : 4c de 16 JMP $16de ; (nformf.s27 + 0)
.s104:
183e : 20 4f 18 JSR $184f ; (isinf.s4 + 0)
1841 : a2 01 __ LDX #$01
1843 : 86 54 __ STX T9 + 0 
1845 : a8 __ __ TAY
1846 : d0 03 __ BNE $184b ; (nformf.s105 + 0)
1848 : 4c 55 13 JMP $1355 ; (nformf.s7 + 0)
.s105:
184b : a9 03 __ LDA #$03
184d : d0 b6 __ BNE $1805 ; (nformf.s102 + 0)
--------------------------------------------------------------------
isinf: ; isinf(float)->bool
;  26, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64/oscar64/include/math.h"
.s4:
184f : 06 0f __ ASL P2 ; (f + 2)
1851 : a5 10 __ LDA P3 ; (f + 3)
1853 : 2a __ __ ROL
1854 : c9 ff __ CMP #$ff
1856 : d0 03 __ BNE $185b ; (isinf.s6 + 0)
.s5:
1858 : a9 01 __ LDA #$01
185a : 60 __ __ RTS
.s6:
185b : a9 00 __ LDA #$00
.s3:
185d : 60 __ __ RTS
--------------------------------------------------------------------
185e : __ __ __ BYT 43 4c 45 41 52 20 25 33 75 25 25 20 52 3a 41 47 : CLEAR %3u%% R:AG
186e : __ __ __ BYT 41 49 4e 20 51 3a 51 55 49 54 20 20 00          : AIN Q:QUIT  .
--------------------------------------------------------------------
187b : __ __ __ BYT 44 45 41 44 20 20 25 33 75 25 25 20 52 3a 41 47 : DEAD  %3u%% R:AG
188b : __ __ __ BYT 41 49 4e 20 51 3a 51 55 49 54 20 20 00          : AIN Q:QUIT  .
--------------------------------------------------------------------
1898 : __ __ __ BYT 50 4f 53 20 25 30 32 64 3a 25 30 32 64 20 25 33 : POS %02d:%02d %3
18a8 : __ __ __ BYT 75 25 25 20 20 20 20 20 20 20 20 20 20 20 20 20 : u%%             
18b8 : __ __ __ BYT 00                                              : .
--------------------------------------------------------------------
handle_input: ; handle_input(struct S#580*)->void
; 282, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64Cprograms/xonix.c"
.s1:
18b9 : a5 53 __ LDA T2 + 0 
18bb : 8d 91 9f STA $9f91 ; (handle_input@stack + 0)
.s4:
18be : 20 7d 19 JSR $197d ; (kbhit.s4 + 0)
18c1 : aa __ __ TAX
18c2 : f0 1b __ BEQ $18df ; (handle_input.s3 + 0)
.s5:
18c4 : 20 84 19 JSR $1984 ; (getch.l4 + 0)
18c7 : c9 71 __ CMP #$71
18c9 : f0 04 __ BEQ $18cf ; (handle_input.s28 + 0)
.s6:
18cb : c9 51 __ CMP #$51
18cd : d0 16 __ BNE $18e5 ; (handle_input.s7 + 0)
.s28:
18cf : ad fe 9f LDA $9ffe ; (sstack + 20)
18d2 : 85 1b __ STA ACCU + 0 
18d4 : ad ff 9f LDA $9fff ; (sstack + 21)
18d7 : 85 1c __ STA ACCU + 1 
18d9 : a9 01 __ LDA #$01
18db : a0 00 __ LDY #$00
18dd : 91 1b __ STA (ACCU + 0),y 
.s3:
18df : ad 91 9f LDA $9f91 ; (handle_input@stack + 0)
18e2 : 85 53 __ STA T2 + 0 
18e4 : 60 __ __ RTS
.s7:
18e5 : 85 53 __ STA T2 + 0 
18e7 : ad fe 9f LDA $9ffe ; (sstack + 20)
18ea : 85 0d __ STA P0 
18ec : ad ff 9f LDA $9fff ; (sstack + 21)
18ef : 85 0e __ STA P1 
18f1 : 20 c2 19 JSR $19c2 ; (is_round_over.s4 + 0)
18f4 : aa __ __ TAX
18f5 : d0 6a __ BNE $1961 ; (handle_input.s25 + 0)
.s8:
18f7 : a5 53 __ LDA T2 + 0 
18f9 : c9 61 __ CMP #$61
18fb : f0 57 __ BEQ $1954 ; (handle_input.s24 + 0)
.s9:
18fd : 90 45 __ BCC $1944 ; (handle_input.s19 + 0)
.s10:
18ff : c9 73 __ CMP #$73
1901 : d0 1c __ BNE $191f ; (handle_input.s11 + 0)
.s18:
1903 : a9 00 __ LDA #$00
1905 : 85 15 __ STA P8 
1907 : 85 16 __ STA P9 
1909 : 85 18 __ STA P11 
190b : a9 01 __ LDA #$01
190d : 85 17 __ STA P10 
.s14:
190f : ad fe 9f LDA $9ffe ; (sstack + 20)
1912 : 85 13 __ STA P6 
1914 : ad ff 9f LDA $9fff ; (sstack + 21)
1917 : 85 14 __ STA P7 
1919 : 20 cc 19 JSR $19cc ; (set_direction.s4 + 0)
191c : 4c df 18 JMP $18df ; (handle_input.s3 + 0)
.s11:
191f : b0 15 __ BCS $1936 ; (handle_input.s12 + 0)
.s15:
1921 : c9 64 __ CMP #$64
1923 : d0 ba __ BNE $18df ; (handle_input.s3 + 0)
.s16:
1925 : a9 01 __ LDA #$01
1927 : 85 15 __ STA P8 
1929 : a9 00 __ LDA #$00
.s17:
192b : 85 16 __ STA P9 
192d : a9 00 __ LDA #$00
.s29:
192f : 85 17 __ STA P10 
1931 : 85 18 __ STA P11 
1933 : 4c 0f 19 JMP $190f ; (handle_input.s14 + 0)
.s12:
1936 : c9 77 __ CMP #$77
1938 : d0 a5 __ BNE $18df ; (handle_input.s3 + 0)
.s13:
193a : a9 00 __ LDA #$00
193c : 85 15 __ STA P8 
193e : 85 16 __ STA P9 
1940 : a9 ff __ LDA #$ff
1942 : d0 eb __ BNE $192f ; (handle_input.s29 + 0)
.s19:
1944 : c9 53 __ CMP #$53
1946 : f0 bb __ BEQ $1903 ; (handle_input.s18 + 0)
.s20:
1948 : 90 06 __ BCC $1950 ; (handle_input.s22 + 0)
.s21:
194a : c9 57 __ CMP #$57
194c : f0 ec __ BEQ $193a ; (handle_input.s13 + 0)
194e : d0 8f __ BNE $18df ; (handle_input.s3 + 0)
.s22:
1950 : c9 41 __ CMP #$41
1952 : d0 06 __ BNE $195a ; (handle_input.s23 + 0)
.s24:
1954 : a9 ff __ LDA #$ff
1956 : 85 15 __ STA P8 
1958 : d0 d1 __ BNE $192b ; (handle_input.s17 + 0)
.s23:
195a : c9 44 __ CMP #$44
195c : f0 c7 __ BEQ $1925 ; (handle_input.s16 + 0)
195e : 4c df 18 JMP $18df ; (handle_input.s3 + 0)
.s25:
1961 : a5 53 __ LDA T2 + 0 
1963 : c9 72 __ CMP #$72
1965 : f0 04 __ BEQ $196b ; (handle_input.s27 + 0)
.s26:
1967 : c9 52 __ CMP #$52
1969 : d0 f3 __ BNE $195e ; (handle_input.s23 + 4)
.s27:
196b : ad fe 9f LDA $9ffe ; (sstack + 20)
196e : 8d fc 9f STA $9ffc ; (sstack + 18)
1971 : ad ff 9f LDA $9fff ; (sstack + 21)
1974 : 8d fd 9f STA $9ffd ; (sstack + 19)
1977 : 20 ca 08 JSR $08ca ; (start_round.s1 + 0)
197a : 4c df 18 JMP $18df ; (handle_input.s3 + 0)
--------------------------------------------------------------------
kbhit: ; kbhit()->u8
;  79, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64/oscar64/include/conio.h"
.s4:
197d : a5 c6 __ LDA $c6 
197f : 85 1b __ STA ACCU + 0 
.s3:
1981 : a5 1b __ LDA ACCU + 0 
1983 : 60 __ __ RTS
--------------------------------------------------------------------
getch: ; getch()->u8
;  83, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64/oscar64/include/conio.h"
.l4:
1984 : 20 e4 ff JSR $ffe4 
1987 : 85 1b __ STA ACCU + 0 
1989 : a5 1b __ LDA ACCU + 0 
198b : f0 f7 __ BEQ $1984 ; (getch.l4 + 0)
.s5:
198d : 4c 90 19 JMP $1990 ; (convch.s4 + 0)
--------------------------------------------------------------------
convch: ; convch(u8)->u8
; 242, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64/oscar64/include/conio.c"
.s4:
1990 : a8 __ __ TAY
1991 : ad 3e 26 LDA $263e ; (giocharmap + 0)
1994 : f0 27 __ BEQ $19bd ; (convch.s5 + 0)
.s6:
1996 : c0 0d __ CPY #$0d
1998 : d0 03 __ BNE $199d ; (convch.s7 + 0)
.s16:
199a : a9 0a __ LDA #$0a
.s3:
199c : 60 __ __ RTS
.s7:
199d : c9 02 __ CMP #$02
199f : 90 1c __ BCC $19bd ; (convch.s5 + 0)
.s8:
19a1 : 98 __ __ TYA
19a2 : c0 41 __ CPY #$41
19a4 : 90 17 __ BCC $19bd ; (convch.s5 + 0)
.s9:
19a6 : c9 db __ CMP #$db
19a8 : b0 13 __ BCS $19bd ; (convch.s5 + 0)
.s10:
19aa : c9 c1 __ CMP #$c1
19ac : 90 03 __ BCC $19b1 ; (convch.s11 + 0)
.s15:
19ae : 49 a0 __ EOR #$a0
19b0 : a8 __ __ TAY
.s11:
19b1 : c9 7b __ CMP #$7b
19b3 : b0 08 __ BCS $19bd ; (convch.s5 + 0)
.s12:
19b5 : c9 61 __ CMP #$61
19b7 : b0 06 __ BCS $19bf ; (convch.s14 + 0)
.s13:
19b9 : c9 5b __ CMP #$5b
19bb : 90 02 __ BCC $19bf ; (convch.s14 + 0)
.s5:
19bd : 98 __ __ TYA
19be : 60 __ __ RTS
.s14:
19bf : 49 20 __ EOR #$20
19c1 : 60 __ __ RTS
--------------------------------------------------------------------
is_round_over: ; is_round_over(const struct S#643*)->bool
;  82, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64Cprograms/xonix.c"
.s4:
19c2 : a0 01 __ LDY #$01
19c4 : b1 0d __ LDA (P0),y ; (state + 0)
19c6 : d0 03 __ BNE $19cb ; (is_round_over.s3 + 0)
.s5:
19c8 : c8 __ __ INY
19c9 : b1 0d __ LDA (P0),y ; (state + 0)
.s3:
19cb : 60 __ __ RTS
--------------------------------------------------------------------
set_direction: ; set_direction(struct S#580*,i16,i16)->void
; 251, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64Cprograms/xonix.c"
.s4:
19cc : a0 14 __ LDY #$14
19ce : b1 13 __ LDA (P6),y ; (state + 0)
19d0 : f0 23 __ BEQ $19f5 ; (set_direction.s5 + 0)
.s6:
19d2 : 18 __ __ CLC
19d3 : a5 13 __ LDA P6 ; (state + 0)
19d5 : 69 0c __ ADC #$0c
19d7 : 85 0d __ STA P0 
19d9 : a5 14 __ LDA P7 ; (state + 1)
19db : 69 00 __ ADC #$00
19dd : 85 0e __ STA P1 
19df : a5 15 __ LDA P8 ; (vx + 0)
19e1 : 85 0f __ STA P2 
19e3 : a5 16 __ LDA P9 ; (vx + 1)
19e5 : 85 10 __ STA P3 
19e7 : a5 17 __ LDA P10 ; (vy + 0)
19e9 : 85 11 __ STA P4 
19eb : a5 18 __ LDA P11 ; (vy + 1)
19ed : 85 12 __ STA P5 
19ef : 20 0b 1a JSR $1a0b ; (is_opposite_direction.s4 + 0)
19f2 : aa __ __ TAX
19f3 : d0 15 __ BNE $1a0a ; (set_direction.s3 + 0)
.s5:
19f5 : a5 15 __ LDA P8 ; (vx + 0)
19f7 : a0 10 __ LDY #$10
19f9 : 91 13 __ STA (P6),y ; (state + 0)
19fb : a5 16 __ LDA P9 ; (vx + 1)
19fd : c8 __ __ INY
19fe : 91 13 __ STA (P6),y ; (state + 0)
1a00 : a5 17 __ LDA P10 ; (vy + 0)
1a02 : c8 __ __ INY
1a03 : 91 13 __ STA (P6),y ; (state + 0)
1a05 : a5 18 __ LDA P11 ; (vy + 1)
1a07 : c8 __ __ INY
1a08 : 91 13 __ STA (P6),y ; (state + 0)
.s3:
1a0a : 60 __ __ RTS
--------------------------------------------------------------------
is_opposite_direction: ; is_opposite_direction(const struct S#801*,i16,i16)->bool
; 247, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64Cprograms/xonix.c"
.s4:
1a0b : a0 04 __ LDY #$04
1a0d : b1 0d __ LDA (P0),y ; (p + 0)
1a0f : 85 1b __ STA ACCU + 0 
1a11 : c8 __ __ INY
1a12 : 11 0d __ ORA (P0),y ; (p + 0)
1a14 : f0 15 __ BEQ $1a2b ; (is_opposite_direction.s5 + 0)
.s10:
1a16 : 38 __ __ SEC
1a17 : a9 00 __ LDA #$00
1a19 : e5 1b __ SBC ACCU + 0 
1a1b : 85 1b __ STA ACCU + 0 
1a1d : a9 00 __ LDA #$00
1a1f : f1 0d __ SBC (P0),y ; (p + 0)
1a21 : c5 10 __ CMP P3 ; (vx + 1)
1a23 : d0 06 __ BNE $1a2b ; (is_opposite_direction.s5 + 0)
.s11:
1a25 : a5 0f __ LDA P2 ; (vx + 0)
1a27 : c5 1b __ CMP ACCU + 0 
1a29 : f0 20 __ BEQ $1a4b ; (is_opposite_direction.s8 + 0)
.s5:
1a2b : a0 06 __ LDY #$06
1a2d : b1 0d __ LDA (P0),y ; (p + 0)
1a2f : 85 1b __ STA ACCU + 0 
1a31 : c8 __ __ INY
1a32 : 11 0d __ ORA (P0),y ; (p + 0)
1a34 : f0 18 __ BEQ $1a4e ; (is_opposite_direction.s6 + 0)
.s7:
1a36 : 38 __ __ SEC
1a37 : a9 00 __ LDA #$00
1a39 : e5 1b __ SBC ACCU + 0 
1a3b : 85 1b __ STA ACCU + 0 
1a3d : a9 00 __ LDA #$00
1a3f : f1 0d __ SBC (P0),y ; (p + 0)
1a41 : c5 12 __ CMP P5 ; (vy + 1)
1a43 : d0 09 __ BNE $1a4e ; (is_opposite_direction.s6 + 0)
.s9:
1a45 : a5 11 __ LDA P4 ; (vy + 0)
1a47 : c5 1b __ CMP ACCU + 0 
1a49 : d0 03 __ BNE $1a4e ; (is_opposite_direction.s6 + 0)
.s8:
1a4b : a9 01 __ LDA #$01
1a4d : 60 __ __ RTS
.s6:
1a4e : a9 00 __ LDA #$00
.s3:
1a50 : 60 __ __ RTS
--------------------------------------------------------------------
update_game: ; update_game(struct S#580*)->void
; 423, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64Cprograms/xonix.c"
.s1:
1a51 : a2 06 __ LDX #$06
1a53 : b5 53 __ LDA T1 + 0,x 
1a55 : 9d 8f 9f STA $9f8f,x ; (update_game@stack + 0)
1a58 : ca __ __ DEX
1a59 : 10 f8 __ BPL $1a53 ; (update_game.s1 + 2)
.s4:
1a5b : 20 6e 09 JSR $096e ; (clock.s4 + 0)
1a5e : a5 1b __ LDA ACCU + 0 
1a60 : 85 53 __ STA T1 + 0 
1a62 : a5 1c __ LDA ACCU + 1 
1a64 : 85 54 __ STA T1 + 1 
1a66 : a5 1d __ LDA ACCU + 2 
1a68 : 85 55 __ STA T1 + 2 
1a6a : a5 1e __ LDA ACCU + 3 
1a6c : 85 56 __ STA T1 + 3 
1a6e : ad fc 9f LDA $9ffc ; (sstack + 18)
1a71 : 85 57 __ STA T2 + 0 
1a73 : 85 0d __ STA P0 
1a75 : ad fd 9f LDA $9ffd ; (sstack + 19)
1a78 : 85 58 __ STA T2 + 1 
1a7a : 85 0e __ STA P1 
1a7c : 20 c2 19 JSR $19c2 ; (is_round_over.s4 + 0)
1a7f : aa __ __ TAX
1a80 : f0 03 __ BEQ $1a85 ; (update_game.s5 + 0)
1a82 : 4c 20 1b JMP $1b20 ; (update_game.s3 + 0)
.s5:
1a85 : a5 53 __ LDA T1 + 0 
1a87 : 38 __ __ SEC
1a88 : a0 03 __ LDY #$03
1a8a : f1 57 __ SBC (T2 + 0),y 
1a8c : aa __ __ TAX
1a8d : a5 54 __ LDA T1 + 1 
1a8f : c8 __ __ INY
1a90 : f1 57 __ SBC (T2 + 0),y 
1a92 : 85 44 __ STA T0 + 1 
1a94 : a5 55 __ LDA T1 + 2 
1a96 : c8 __ __ INY
1a97 : f1 57 __ SBC (T2 + 0),y 
1a99 : 85 45 __ STA T0 + 2 
1a9b : a5 56 __ LDA T1 + 3 
1a9d : c8 __ __ INY
1a9e : f1 57 __ SBC (T2 + 0),y 
1aa0 : 30 11 __ BMI $1ab3 ; (update_game.s6 + 0)
.s18:
1aa2 : f0 03 __ BEQ $1aa7 ; (update_game.s19 + 0)
1aa4 : 4c 2b 1b JMP $1b2b ; (update_game.s17 + 0)
.s19:
1aa7 : a5 45 __ LDA T0 + 2 
1aa9 : d0 f9 __ BNE $1aa4 ; (update_game.s18 + 2)
.s20:
1aab : a5 44 __ LDA T0 + 1 
1aad : d0 7c __ BNE $1b2b ; (update_game.s17 + 0)
.s21:
1aaf : e0 06 __ CPX #$06
1ab1 : b0 78 __ BCS $1b2b ; (update_game.s17 + 0)
.s6:
1ab3 : 20 c2 19 JSR $19c2 ; (is_round_over.s4 + 0)
1ab6 : aa __ __ TAX
1ab7 : d0 54 __ BNE $1b0d ; (update_game.s10 + 0)
.s7:
1ab9 : 85 59 __ STA T3 + 0 
.s8:
1abb : a5 53 __ LDA T1 + 0 
1abd : 38 __ __ SEC
1abe : a0 07 __ LDY #$07
1ac0 : f1 0d __ SBC (P0),y 
1ac2 : aa __ __ TAX
1ac3 : a5 54 __ LDA T1 + 1 
1ac5 : c8 __ __ INY
1ac6 : f1 0d __ SBC (P0),y 
1ac8 : 85 44 __ STA T0 + 1 
1aca : a5 55 __ LDA T1 + 2 
1acc : c8 __ __ INY
1acd : f1 0d __ SBC (P0),y 
1acf : 85 45 __ STA T0 + 2 
1ad1 : a5 56 __ LDA T1 + 3 
1ad3 : c8 __ __ INY
1ad4 : f1 0d __ SBC (P0),y 
1ad6 : 30 31 __ BMI $1b09 ; (update_game.s9 + 0)
.s13:
1ad8 : d0 0c __ BNE $1ae6 ; (update_game.s12 + 0)
.s14:
1ada : a5 45 __ LDA T0 + 2 
1adc : d0 08 __ BNE $1ae6 ; (update_game.s12 + 0)
.s15:
1ade : a5 44 __ LDA T0 + 1 
1ae0 : d0 04 __ BNE $1ae6 ; (update_game.s12 + 0)
.s16:
1ae2 : e0 0c __ CPX #$0c
1ae4 : 90 23 __ BCC $1b09 ; (update_game.s9 + 0)
.s12:
1ae6 : a5 0d __ LDA P0 
1ae8 : 85 14 __ STA P7 
1aea : a5 0e __ LDA P1 
1aec : 85 15 __ STA P8 
1aee : a5 53 __ LDA T1 + 0 
1af0 : a0 07 __ LDY #$07
1af2 : 91 0d __ STA (P0),y 
1af4 : a5 54 __ LDA T1 + 1 
1af6 : c8 __ __ INY
1af7 : 91 0d __ STA (P0),y 
1af9 : a5 55 __ LDA T1 + 2 
1afb : c8 __ __ INY
1afc : 91 0d __ STA (P0),y 
1afe : a5 56 __ LDA T1 + 3 
1b00 : c8 __ __ INY
1b01 : 91 0d __ STA (P0),y 
1b03 : 20 16 1f JSR $1f16 ; (step_enemies.s4 + 0)
1b06 : 4c 13 1b JMP $1b13 ; (update_game.s11 + 0)
.s9:
1b09 : a5 59 __ LDA T3 + 0 
1b0b : d0 06 __ BNE $1b13 ; (update_game.s11 + 0)
.s10:
1b0d : 20 c2 19 JSR $19c2 ; (is_round_over.s4 + 0)
1b10 : aa __ __ TAX
1b11 : f0 0d __ BEQ $1b20 ; (update_game.s3 + 0)
.s11:
1b13 : a5 57 __ LDA T2 + 0 
1b15 : 8d fa 9f STA $9ffa ; (sstack + 16)
1b18 : a5 58 __ LDA T2 + 1 
1b1a : 8d fb 9f STA $9ffb ; (sstack + 17)
1b1d : 20 88 0b JSR $0b88 ; (draw_hud.s4 + 0)
.s3:
1b20 : a2 06 __ LDX #$06
1b22 : bd 8f 9f LDA $9f8f,x ; (update_game@stack + 0)
1b25 : 95 53 __ STA T1 + 0,x 
1b27 : ca __ __ DEX
1b28 : 10 f8 __ BPL $1b22 ; (update_game.s3 + 2)
1b2a : 60 __ __ RTS
.s17:
1b2b : a5 57 __ LDA T2 + 0 
1b2d : 8d ec 9f STA $9fec ; (sstack + 2)
1b30 : a5 58 __ LDA T2 + 1 
1b32 : 8d ed 9f STA $9fed ; (sstack + 3)
1b35 : a5 53 __ LDA T1 + 0 
1b37 : a0 03 __ LDY #$03
1b39 : 91 57 __ STA (T2 + 0),y 
1b3b : a5 54 __ LDA T1 + 1 
1b3d : c8 __ __ INY
1b3e : 91 57 __ STA (T2 + 0),y 
1b40 : a5 55 __ LDA T1 + 2 
1b42 : c8 __ __ INY
1b43 : 91 57 __ STA (T2 + 0),y 
1b45 : a5 56 __ LDA T1 + 3 
1b47 : c8 __ __ INY
1b48 : 91 57 __ STA (T2 + 0),y 
1b4a : 20 62 1b JSR $1b62 ; (step_player.s1 + 0)
1b4d : a5 1b __ LDA ACCU + 0 
1b4f : 85 59 __ STA T3 + 0 
1b51 : a5 57 __ LDA T2 + 0 
1b53 : 85 0d __ STA P0 
1b55 : a5 58 __ LDA T2 + 1 
1b57 : 85 0e __ STA P1 
1b59 : 20 c2 19 JSR $19c2 ; (is_round_over.s4 + 0)
1b5c : aa __ __ TAX
1b5d : d0 aa __ BNE $1b09 ; (update_game.s9 + 0)
1b5f : 4c bb 1a JMP $1abb ; (update_game.s8 + 0)
--------------------------------------------------------------------
step_player: ; step_player(struct S#580*)->bool
; 328, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64Cprograms/xonix.c"
.s1:
1b62 : a5 53 __ LDA T5 + 0 
1b64 : 8d e8 9f STA $9fe8 ; (step_player@stack + 0)
1b67 : a5 54 __ LDA T5 + 1 
1b69 : 8d e9 9f STA $9fe9 ; (step_player@stack + 1)
.s4:
1b6c : ad ec 9f LDA $9fec ; (sstack + 2)
1b6f : 85 4c __ STA T2 + 0 
1b71 : ad ed 9f LDA $9fed ; (sstack + 3)
1b74 : 85 4d __ STA T2 + 1 
1b76 : a0 10 __ LDY #$10
1b78 : b1 4c __ LDA (T2 + 0),y 
1b7a : 85 43 __ STA T0 + 0 
1b7c : c8 __ __ INY
1b7d : b1 4c __ LDA (T2 + 0),y 
1b7f : 85 44 __ STA T0 + 1 
1b81 : 05 43 __ ORA T0 + 0 
1b83 : d0 11 __ BNE $1b96 ; (step_player.s5 + 0)
.s31:
1b85 : 85 43 __ STA T0 + 0 
1b87 : 85 44 __ STA T0 + 1 
1b89 : c8 __ __ INY
1b8a : b1 4c __ LDA (T2 + 0),y 
1b8c : c8 __ __ INY
1b8d : 11 4c __ ORA (T2 + 0),y 
1b8f : d0 05 __ BNE $1b96 ; (step_player.s5 + 0)
.s22:
1b91 : a9 00 __ LDA #$00
1b93 : 4c f6 1c JMP $1cf6 ; (step_player.s3 + 0)
.s5:
1b96 : a0 0e __ LDY #$0e
1b98 : b1 4c __ LDA (T2 + 0),y 
1b9a : 85 4e __ STA T3 + 0 
1b9c : c8 __ __ INY
1b9d : b1 4c __ LDA (T2 + 0),y 
1b9f : 85 4f __ STA T3 + 1 
1ba1 : a0 12 __ LDY #$12
1ba3 : b1 4c __ LDA (T2 + 0),y 
1ba5 : 18 __ __ CLC
1ba6 : 65 4e __ ADC T3 + 0 
1ba8 : 85 4a __ STA T1 + 0 
1baa : c8 __ __ INY
1bab : b1 4c __ LDA (T2 + 0),y 
1bad : 65 4f __ ADC T3 + 1 
1baf : 85 4b __ STA T1 + 1 
1bb1 : a0 0c __ LDY #$0c
1bb3 : b1 4c __ LDA (T2 + 0),y 
1bb5 : 85 50 __ STA T4 + 0 
1bb7 : 18 __ __ CLC
1bb8 : 65 43 __ ADC T0 + 0 
1bba : 85 53 __ STA T5 + 0 
1bbc : c8 __ __ INY
1bbd : b1 4c __ LDA (T2 + 0),y 
1bbf : 85 51 __ STA T4 + 1 
1bc1 : 65 44 __ ADC T0 + 1 
1bc3 : 10 08 __ BPL $1bcd ; (step_player.s6 + 0)
.s30:
1bc5 : a9 00 __ LDA #$00
1bc7 : 85 53 __ STA T5 + 0 
.s33:
1bc9 : 85 54 __ STA T5 + 1 
1bcb : f0 12 __ BEQ $1bdf ; (step_player.s7 + 0)
.s6:
1bcd : 85 54 __ STA T5 + 1 
1bcf : d0 06 __ BNE $1bd7 ; (step_player.s28 + 0)
.s29:
1bd1 : a5 53 __ LDA T5 + 0 
1bd3 : c9 28 __ CMP #$28
1bd5 : 90 08 __ BCC $1bdf ; (step_player.s7 + 0)
.s28:
1bd7 : a9 27 __ LDA #$27
1bd9 : 85 53 __ STA T5 + 0 
1bdb : a9 00 __ LDA #$00
1bdd : 85 54 __ STA T5 + 1 
.s7:
1bdf : a5 4b __ LDA T1 + 1 
1be1 : 10 08 __ BPL $1beb ; (step_player.s8 + 0)
.s27:
1be3 : a9 00 __ LDA #$00
1be5 : 85 4a __ STA T1 + 0 
.s34:
1be7 : 85 4b __ STA T1 + 1 
1be9 : f0 10 __ BEQ $1bfb ; (step_player.s9 + 0)
.s8:
1beb : d0 06 __ BNE $1bf3 ; (step_player.s25 + 0)
.s26:
1bed : a5 4a __ LDA T1 + 0 
1bef : c9 17 __ CMP #$17
1bf1 : 90 08 __ BCC $1bfb ; (step_player.s9 + 0)
.s25:
1bf3 : a9 16 __ LDA #$16
1bf5 : 85 4a __ STA T1 + 0 
1bf7 : a9 00 __ LDA #$00
1bf9 : 85 4b __ STA T1 + 1 
.s9:
1bfb : a5 54 __ LDA T5 + 1 
1bfd : c5 51 __ CMP T4 + 1 
1bff : f0 03 __ BEQ $1c04 ; (step_player.s24 + 0)
1c01 : 4c 03 1d JMP $1d03 ; (step_player.s35 + 0)
.s24:
1c04 : a5 53 __ LDA T5 + 0 
1c06 : c5 50 __ CMP T4 + 0 
1c08 : d0 f7 __ BNE $1c01 ; (step_player.s9 + 6)
.s21:
1c0a : a5 4b __ LDA T1 + 1 
1c0c : c5 4f __ CMP T3 + 1 
1c0e : d0 f1 __ BNE $1c01 ; (step_player.s9 + 6)
.s23:
1c10 : a5 4a __ LDA T1 + 0 
1c12 : c5 4e __ CMP T3 + 0 
1c14 : d0 03 __ BNE $1c19 ; (step_player.s10 + 0)
1c16 : 4c 91 1b JMP $1b91 ; (step_player.s22 + 0)
.s10:
1c19 : 0a __ __ ASL
1c1a : 0a __ __ ASL
1c1b : 65 4a __ ADC T1 + 0 
1c1d : 0a __ __ ASL
1c1e : 0a __ __ ASL
1c1f : 85 43 __ STA T0 + 0 
1c21 : a9 00 __ LDA #$00
1c23 : 2a __ __ ROL
1c24 : 06 43 __ ASL T0 + 0 
1c26 : 2a __ __ ROL
1c27 : aa __ __ TAX
1c28 : a9 5b __ LDA #$5b
1c2a : 65 43 __ ADC T0 + 0 
1c2c : 85 43 __ STA T0 + 0 
1c2e : 8a __ __ TXA
1c2f : 69 26 __ ADC #$26
1c31 : 85 44 __ STA T0 + 1 
1c33 : a4 53 __ LDY T5 + 0 
1c35 : b1 43 __ LDA (T0 + 0),y 
1c37 : c9 02 __ CMP #$02
1c39 : d0 08 __ BNE $1c43 ; (step_player.s11 + 0)
.s20:
1c3b : a9 01 __ LDA #$01
1c3d : a8 __ __ TAY
1c3e : 91 4c __ STA (T2 + 0),y 
1c40 : 4c f6 1c JMP $1cf6 ; (step_player.s3 + 0)
.s11:
1c43 : 85 52 __ STA T7 + 0 
1c45 : a5 4e __ LDA T3 + 0 
1c47 : 0a __ __ ASL
1c48 : 85 1b __ STA ACCU + 0 ; (state + 0)
1c4a : a5 4f __ LDA T3 + 1 
1c4c : 2a __ __ ROL
1c4d : 06 1b __ ASL ACCU + 0 ; (state + 0)
1c4f : 2a __ __ ROL
1c50 : aa __ __ TAX
1c51 : 18 __ __ CLC
1c52 : a5 1b __ LDA ACCU + 0 ; (state + 0)
1c54 : 65 4e __ ADC T3 + 0 
1c56 : 85 43 __ STA T0 + 0 
1c58 : 8a __ __ TXA
1c59 : 65 4f __ ADC T3 + 1 
1c5b : 06 43 __ ASL T0 + 0 
1c5d : 2a __ __ ROL
1c5e : 06 43 __ ASL T0 + 0 
1c60 : 2a __ __ ROL
1c61 : 06 43 __ ASL T0 + 0 
1c63 : 2a __ __ ROL
1c64 : aa __ __ TAX
1c65 : 18 __ __ CLC
1c66 : a9 5b __ LDA #$5b
1c68 : 65 43 __ ADC T0 + 0 
1c6a : 85 43 __ STA T0 + 0 
1c6c : 8a __ __ TXA
1c6d : 69 26 __ ADC #$26
1c6f : 85 44 __ STA T0 + 1 
1c71 : a0 14 __ LDY #$14
1c73 : b1 4c __ LDA (T2 + 0),y 
1c75 : f0 0a __ BEQ $1c81 ; (step_player.s12 + 0)
.s19:
1c77 : a9 02 __ LDA #$02
1c79 : a4 50 __ LDY T4 + 0 
1c7b : 91 43 __ STA (T0 + 0),y 
1c7d : a9 2b __ LDA #$2b
1c7f : d0 07 __ BNE $1c88 ; (step_player.s13 + 0)
.s12:
1c81 : a4 50 __ LDY T4 + 0 
1c83 : b1 43 __ LDA (T0 + 0),y 
1c85 : 20 52 0b JSR $0b52 ; (cell_glyph.s4 + 0)
.s13:
1c88 : 85 13 __ STA P6 
1c8a : a5 50 __ LDA T4 + 0 
1c8c : 85 0d __ STA P0 
1c8e : a5 4e __ LDA T3 + 0 
1c90 : 85 0e __ STA P1 
1c92 : 20 e6 0a JSR $0ae6 ; (gotoxy.s4 + 0)
1c95 : a5 13 __ LDA P6 
1c97 : 20 ef 0a JSR $0aef ; (putpch.s4 + 0)
1c9a : a5 53 __ LDA T5 + 0 
1c9c : a0 0c __ LDY #$0c
1c9e : 91 4c __ STA (T2 + 0),y 
1ca0 : a5 54 __ LDA T5 + 1 
1ca2 : c8 __ __ INY
1ca3 : 91 4c __ STA (T2 + 0),y 
1ca5 : a5 4a __ LDA T1 + 0 
1ca7 : c8 __ __ INY
1ca8 : 91 4c __ STA (T2 + 0),y 
1caa : a5 4b __ LDA T1 + 1 
1cac : c8 __ __ INY
1cad : 91 4c __ STA (T2 + 0),y 
1caf : a9 01 __ LDA #$01
1cb1 : a0 14 __ LDY #$14
1cb3 : c5 52 __ CMP T7 + 0 
1cb5 : f0 05 __ BEQ $1cbc ; (step_player.s17 + 0)
.s14:
1cb7 : 91 4c __ STA (T2 + 0),y 
1cb9 : 4c d1 1c JMP $1cd1 ; (step_player.s15 + 0)
.s17:
1cbc : b1 4c __ LDA (T2 + 0),y 
1cbe : f0 11 __ BEQ $1cd1 ; (step_player.s15 + 0)
.s18:
1cc0 : a5 4c __ LDA T2 + 0 
1cc2 : 8d ea 9f STA $9fea ; (sstack + 0)
1cc5 : a5 4d __ LDA T2 + 1 
1cc7 : 8d eb 9f STA $9feb ; (sstack + 1)
1cca : a9 00 __ LDA #$00
1ccc : 91 4c __ STA (T2 + 0),y 
1cce : 20 08 1d JSR $1d08 ; (capture_territory.s4 + 0)
.s15:
1cd1 : a5 4c __ LDA T2 + 0 
1cd3 : 85 0d __ STA P0 
1cd5 : a5 4d __ LDA T2 + 1 
1cd7 : 85 0e __ STA P1 
1cd9 : 20 c2 19 JSR $19c2 ; (is_round_over.s4 + 0)
1cdc : aa __ __ TAX
1cdd : d0 15 __ BNE $1cf4 ; (step_player.s32 + 0)
.s16:
1cdf : a0 0c __ LDY #$0c
1ce1 : b1 0d __ LDA (P0),y 
1ce3 : aa __ __ TAX
1ce4 : a0 0e __ LDY #$0e
1ce6 : b1 0d __ LDA (P0),y 
1ce8 : 86 0d __ STX P0 
1cea : 85 0e __ STA P1 
1cec : 20 e6 0a JSR $0ae6 ; (gotoxy.s4 + 0)
1cef : a9 58 __ LDA #$58
1cf1 : 20 ef 0a JSR $0aef ; (putpch.s4 + 0)
.s32:
1cf4 : a9 01 __ LDA #$01
.s3:
1cf6 : 85 1b __ STA ACCU + 0 ; (state + 0)
1cf8 : ad e8 9f LDA $9fe8 ; (step_player@stack + 0)
1cfb : 85 53 __ STA T5 + 0 
1cfd : ad e9 9f LDA $9fe9 ; (step_player@stack + 1)
1d00 : 85 54 __ STA T5 + 1 
1d02 : 60 __ __ RTS
.s35:
1d03 : a5 4a __ LDA T1 + 0 
1d05 : 4c 19 1c JMP $1c19 ; (step_player.s10 + 0)
--------------------------------------------------------------------
capture_territory: ; capture_territory(struct S#580*)->void
; 239, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64Cprograms/xonix.c"
.s4:
1d08 : 20 31 1d JSR $1d31 ; (reset_flood_grid.s4 + 0)
1d0b : ad ea 9f LDA $9fea ; (sstack + 0)
1d0e : 85 15 __ STA P8 
1d10 : ad eb 9f LDA $9feb ; (sstack + 1)
1d13 : 85 16 __ STA P9 
1d15 : 20 75 1d JSR $1d75 ; (seed_enemy_regions.s4 + 0)
1d18 : a5 15 __ LDA P8 
1d1a : 85 0d __ STA P0 
1d1c : a5 16 __ LDA P9 
1d1e : 85 0e __ STA P1 
1d20 : 20 ce 1e JSR $1ece ; (apply_territory_capture.s4 + 0)
1d23 : 20 12 0a JSR $0a12 ; (update_claimed_pct.s4 + 0)
1d26 : a5 15 __ LDA P8 
1d28 : 85 16 __ STA P9 
1d2a : a5 0e __ LDA P1 
1d2c : 85 17 __ STA P10 
1d2e : 4c 85 0a JMP $0a85 ; (draw_grid.s4 + 0)
--------------------------------------------------------------------
reset_flood_grid: ; reset_flood_grid()->void
; 168, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64Cprograms/xonix.c"
.s4:
1d31 : a9 00 __ LDA #$00
1d33 : 8d f3 29 STA $29f3 ; (flood_sp + 0)
1d36 : 8d f4 29 STA $29f4 ; (flood_sp + 1)
1d39 : a9 f5 __ LDA #$f5
1d3b : 85 1b __ STA ACCU + 0 
1d3d : a9 29 __ LDA #$29
1d3f : 85 1c __ STA ACCU + 1 
1d41 : a9 5b __ LDA #$5b
1d43 : 85 43 __ STA T1 + 0 
1d45 : a9 26 __ LDA #$26
1d47 : 85 44 __ STA T1 + 1 
.l5:
1d49 : a0 00 __ LDY #$00
.l7:
1d4b : b1 43 __ LDA (T1 + 0),y 
1d4d : 91 1b __ STA (ACCU + 0),y 
1d4f : c8 __ __ INY
1d50 : c0 28 __ CPY #$28
1d52 : d0 f7 __ BNE $1d4b ; (reset_flood_grid.l7 + 0)
.s8:
1d54 : 18 __ __ CLC
1d55 : a5 1b __ LDA ACCU + 0 
1d57 : 69 28 __ ADC #$28
1d59 : 85 1b __ STA ACCU + 0 
1d5b : 90 03 __ BCC $1d60 ; (reset_flood_grid.s10 + 0)
.s9:
1d5d : e6 1c __ INC ACCU + 1 
1d5f : 18 __ __ CLC
.s10:
1d60 : a5 43 __ LDA T1 + 0 
1d62 : 69 28 __ ADC #$28
1d64 : 85 43 __ STA T1 + 0 
1d66 : 90 02 __ BCC $1d6a ; (reset_flood_grid.s12 + 0)
.s11:
1d68 : e6 44 __ INC T1 + 1 
.s12:
1d6a : c9 f3 __ CMP #$f3
1d6c : d0 db __ BNE $1d49 ; (reset_flood_grid.l5 + 0)
.s6:
1d6e : a5 44 __ LDA T1 + 1 
1d70 : c9 29 __ CMP #$29
1d72 : d0 d5 __ BNE $1d49 ; (reset_flood_grid.l5 + 0)
.s3:
1d74 : 60 __ __ RTS
--------------------------------------------------------------------
seed_enemy_regions: ; seed_enemy_regions(const struct S#643*)->void
; 217, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64Cprograms/xonix.c"
.s4:
1d75 : a9 00 __ LDA #$00
.l5:
1d77 : 18 __ __ CLC
1d78 : 69 15 __ ADC #$15
1d7a : 85 48 __ STA T3 + 0 
1d7c : a8 __ __ TAY
1d7d : b1 15 __ LDA (P8),y ; (state + 0)
1d7f : 85 11 __ STA P4 
1d81 : c8 __ __ INY
1d82 : b1 15 __ LDA (P8),y ; (state + 0)
1d84 : 85 12 __ STA P5 
1d86 : c8 __ __ INY
1d87 : b1 15 __ LDA (P8),y ; (state + 0)
1d89 : 85 13 __ STA P6 
1d8b : c8 __ __ INY
1d8c : b1 15 __ LDA (P8),y ; (state + 0)
1d8e : 85 14 __ STA P7 
1d90 : 20 9d 1d JSR $1d9d ; (flood_from.s4 + 0)
1d93 : 18 __ __ CLC
1d94 : a5 48 __ LDA T3 + 0 
1d96 : 69 f3 __ ADC #$f3
1d98 : c9 20 __ CMP #$20
1d9a : d0 db __ BNE $1d77 ; (seed_enemy_regions.l5 + 0)
.s3:
1d9c : 60 __ __ RTS
--------------------------------------------------------------------
flood_from: ; flood_from(i16,i16)->void
; 196, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64Cprograms/xonix.c"
.s4:
1d9d : a9 00 __ LDA #$00
1d9f : 8d f3 29 STA $29f3 ; (flood_sp + 0)
1da2 : 8d f4 29 STA $29f4 ; (flood_sp + 1)
1da5 : a5 11 __ LDA P4 ; (start_x + 0)
1da7 : 85 0d __ STA P0 
1da9 : a5 12 __ LDA P5 ; (start_x + 1)
1dab : 85 0e __ STA P1 
1dad : a5 13 __ LDA P6 ; (start_y + 0)
1daf : 85 0f __ STA P2 
1db1 : a5 14 __ LDA P7 ; (start_y + 1)
1db3 : 85 10 __ STA P3 
1db5 : 20 47 1e JSR $1e47 ; (push_flood_cell.s4 + 0)
1db8 : aa __ __ TAX
1db9 : d0 01 __ BNE $1dbc ; (flood_from.l5 + 0)
1dbb : 60 __ __ RTS
.l5:
1dbc : ad f3 29 LDA $29f3 ; (flood_sp + 0)
1dbf : 85 43 __ STA T0 + 0 
1dc1 : ad f4 29 LDA $29f4 ; (flood_sp + 1)
1dc4 : 10 01 __ BPL $1dc7 ; (flood_from.s7 + 0)
1dc6 : 60 __ __ RTS
.s7:
1dc7 : 85 44 __ STA T0 + 1 
1dc9 : 05 43 __ ORA T0 + 0 
1dcb : f0 79 __ BEQ $1e46 ; (flood_from.s3 + 0)
.s6:
1dcd : 18 __ __ CLC
1dce : a5 43 __ LDA T0 + 0 
1dd0 : 69 ff __ ADC #$ff
1dd2 : 8d f3 29 STA $29f3 ; (flood_sp + 0)
1dd5 : a5 44 __ LDA T0 + 1 
1dd7 : 69 ff __ ADC #$ff
1dd9 : 8d f4 29 STA $29f4 ; (flood_sp + 1)
1ddc : a9 8c __ LDA #$8c
1dde : 85 45 __ STA T1 + 0 
1de0 : 18 __ __ CLC
1de1 : a9 2d __ LDA #$2d
1de3 : 65 44 __ ADC T0 + 1 
1de5 : 85 46 __ STA T1 + 1 
1de7 : a4 43 __ LDY T0 + 0 
1de9 : b1 45 __ LDA (T1 + 0),y 
1deb : 85 47 __ STA T2 + 0 
1ded : 38 __ __ SEC
1dee : e9 01 __ SBC #$01
1df0 : 85 0d __ STA P0 
1df2 : a9 00 __ LDA #$00
1df4 : e9 00 __ SBC #$00
1df6 : 85 0e __ STA P1 
1df8 : 98 __ __ TYA
1df9 : 18 __ __ CLC
1dfa : 69 24 __ ADC #$24
1dfc : 85 43 __ STA T0 + 0 
1dfe : a9 31 __ LDA #$31
1e00 : 65 44 __ ADC T0 + 1 
1e02 : 85 44 __ STA T0 + 1 
1e04 : a0 00 __ LDY #$00
1e06 : 84 10 __ STY P3 
1e08 : b1 43 __ LDA (T0 + 0),y 
1e0a : 85 45 __ STA T1 + 0 
1e0c : 85 0f __ STA P2 
1e0e : 20 47 1e JSR $1e47 ; (push_flood_cell.s4 + 0)
1e11 : 18 __ __ CLC
1e12 : a5 47 __ LDA T2 + 0 
1e14 : 69 01 __ ADC #$01
1e16 : 85 0d __ STA P0 
1e18 : a9 00 __ LDA #$00
1e1a : 2a __ __ ROL
1e1b : 85 0e __ STA P1 
1e1d : 20 47 1e JSR $1e47 ; (push_flood_cell.s4 + 0)
1e20 : c6 0d __ DEC P0 
1e22 : 38 __ __ SEC
1e23 : a5 0f __ LDA P2 
1e25 : e9 01 __ SBC #$01
1e27 : 85 0f __ STA P2 
1e29 : a9 00 __ LDA #$00
1e2b : 85 0e __ STA P1 
1e2d : e9 00 __ SBC #$00
1e2f : 85 10 __ STA P3 
1e31 : 20 47 1e JSR $1e47 ; (push_flood_cell.s4 + 0)
1e34 : 18 __ __ CLC
1e35 : a5 45 __ LDA T1 + 0 
1e37 : 69 01 __ ADC #$01
1e39 : 85 0f __ STA P2 
1e3b : a9 00 __ LDA #$00
1e3d : 2a __ __ ROL
1e3e : 85 10 __ STA P3 
1e40 : 20 47 1e JSR $1e47 ; (push_flood_cell.s4 + 0)
1e43 : 4c bc 1d JMP $1dbc ; (flood_from.l5 + 0)
.s3:
1e46 : 60 __ __ RTS
--------------------------------------------------------------------
push_flood_cell: ; push_flood_cell(i16,i16)->bool
; 179, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64Cprograms/xonix.c"
.s4:
1e47 : a5 0e __ LDA P1 ; (x + 1)
1e49 : 10 03 __ BPL $1e4e ; (push_flood_cell.s5 + 0)
1e4b : 4c cb 1e JMP $1ecb ; (push_flood_cell.s11 + 0)
.s5:
1e4e : d0 7b __ BNE $1ecb ; (push_flood_cell.s11 + 0)
.s15:
1e50 : a5 0d __ LDA P0 ; (x + 0)
1e52 : c9 28 __ CMP #$28
1e54 : b0 75 __ BCS $1ecb ; (push_flood_cell.s11 + 0)
.s6:
1e56 : a5 10 __ LDA P3 ; (y + 1)
1e58 : 30 71 __ BMI $1ecb ; (push_flood_cell.s11 + 0)
.s7:
1e5a : d0 6f __ BNE $1ecb ; (push_flood_cell.s11 + 0)
.s14:
1e5c : a5 0f __ LDA P2 ; (y + 0)
1e5e : c9 17 __ CMP #$17
1e60 : b0 69 __ BCS $1ecb ; (push_flood_cell.s11 + 0)
.s8:
1e62 : 0a __ __ ASL
1e63 : 0a __ __ ASL
1e64 : 65 0f __ ADC P2 ; (y + 0)
1e66 : 0a __ __ ASL
1e67 : 0a __ __ ASL
1e68 : 85 1b __ STA ACCU + 0 
1e6a : a9 00 __ LDA #$00
1e6c : 2a __ __ ROL
1e6d : 06 1b __ ASL ACCU + 0 
1e6f : 2a __ __ ROL
1e70 : aa __ __ TAX
1e71 : a9 f5 __ LDA #$f5
1e73 : 65 1b __ ADC ACCU + 0 
1e75 : 85 1b __ STA ACCU + 0 
1e77 : 8a __ __ TXA
1e78 : 69 29 __ ADC #$29
1e7a : 85 1c __ STA ACCU + 1 
1e7c : a4 0d __ LDY P0 ; (x + 0)
1e7e : b1 1b __ LDA (ACCU + 0),y 
1e80 : d0 49 __ BNE $1ecb ; (push_flood_cell.s11 + 0)
.s9:
1e82 : ad f3 29 LDA $29f3 ; (flood_sp + 0)
1e85 : 85 43 __ STA T3 + 0 
1e87 : ad f4 29 LDA $29f4 ; (flood_sp + 1)
1e8a : 85 44 __ STA T3 + 1 
1e8c : 49 80 __ EOR #$80
1e8e : c9 83 __ CMP #$83
1e90 : d0 04 __ BNE $1e96 ; (push_flood_cell.s13 + 0)
.s12:
1e92 : a5 43 __ LDA T3 + 0 
1e94 : c9 98 __ CMP #$98
.s13:
1e96 : b0 33 __ BCS $1ecb ; (push_flood_cell.s11 + 0)
.s10:
1e98 : a9 03 __ LDA #$03
1e9a : 91 1b __ STA (ACCU + 0),y 
1e9c : a9 8d __ LDA #$8d
1e9e : 85 1b __ STA ACCU + 0 
1ea0 : a9 2d __ LDA #$2d
1ea2 : 65 44 __ ADC T3 + 1 
1ea4 : 85 1c __ STA ACCU + 1 
1ea6 : 98 __ __ TYA
1ea7 : a4 43 __ LDY T3 + 0 
1ea9 : 91 1b __ STA (ACCU + 0),y 
1eab : a9 25 __ LDA #$25
1ead : 85 1b __ STA ACCU + 0 
1eaf : 18 __ __ CLC
1eb0 : a9 31 __ LDA #$31
1eb2 : 65 44 __ ADC T3 + 1 
1eb4 : 85 1c __ STA ACCU + 1 
1eb6 : a5 0f __ LDA P2 ; (y + 0)
1eb8 : 91 1b __ STA (ACCU + 0),y 
1eba : 98 __ __ TYA
1ebb : 18 __ __ CLC
1ebc : 69 01 __ ADC #$01
1ebe : 8d f3 29 STA $29f3 ; (flood_sp + 0)
1ec1 : a5 44 __ LDA T3 + 1 
1ec3 : 69 00 __ ADC #$00
1ec5 : 8d f4 29 STA $29f4 ; (flood_sp + 1)
1ec8 : a9 01 __ LDA #$01
1eca : 60 __ __ RTS
.s11:
1ecb : a9 00 __ LDA #$00
.s3:
1ecd : 60 __ __ RTS
--------------------------------------------------------------------
apply_territory_capture: ; apply_territory_capture()->void
; 226, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64Cprograms/xonix.c"
.s4:
1ece : a9 5b __ LDA #$5b
1ed0 : 85 1b __ STA ACCU + 0 
1ed2 : a9 26 __ LDA #$26
1ed4 : 85 1c __ STA ACCU + 1 
1ed6 : a9 f5 __ LDA #$f5
1ed8 : 85 43 __ STA T1 + 0 
1eda : a9 29 __ LDA #$29
1edc : 85 44 __ STA T1 + 1 
.l5:
1ede : a0 00 __ LDY #$00
.l12:
1ee0 : b1 1b __ LDA (ACCU + 0),y 
1ee2 : c9 02 __ CMP #$02
1ee4 : f0 07 __ BEQ $1eed ; (apply_territory_capture.s8 + 0)
.s6:
1ee6 : aa __ __ TAX
1ee7 : d0 08 __ BNE $1ef1 ; (apply_territory_capture.s9 + 0)
.s7:
1ee9 : b1 43 __ LDA (T1 + 0),y 
1eeb : d0 04 __ BNE $1ef1 ; (apply_territory_capture.s9 + 0)
.s8:
1eed : a9 01 __ LDA #$01
1eef : 91 1b __ STA (ACCU + 0),y 
.s9:
1ef1 : c8 __ __ INY
1ef2 : c0 28 __ CPY #$28
1ef4 : 90 ea __ BCC $1ee0 ; (apply_territory_capture.l12 + 0)
.s10:
1ef6 : a5 1b __ LDA ACCU + 0 
1ef8 : 69 27 __ ADC #$27
1efa : 85 1b __ STA ACCU + 0 
1efc : 90 03 __ BCC $1f01 ; (apply_territory_capture.s14 + 0)
.s13:
1efe : e6 1c __ INC ACCU + 1 
1f00 : 18 __ __ CLC
.s14:
1f01 : a5 43 __ LDA T1 + 0 
1f03 : 69 28 __ ADC #$28
1f05 : 85 43 __ STA T1 + 0 
1f07 : 90 02 __ BCC $1f0b ; (apply_territory_capture.s16 + 0)
.s15:
1f09 : e6 44 __ INC T1 + 1 
.s16:
1f0b : c9 8d __ CMP #$8d
1f0d : d0 cf __ BNE $1ede ; (apply_territory_capture.l5 + 0)
.s11:
1f0f : a5 44 __ LDA T1 + 1 
1f11 : c9 2d __ CMP #$2d
1f13 : d0 c9 __ BNE $1ede ; (apply_territory_capture.l5 + 0)
.s3:
1f15 : 60 __ __ RTS
--------------------------------------------------------------------
step_enemies: ; step_enemies(struct S#580*)->void
; 387, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64Cprograms/xonix.c"
.s4:
1f16 : a9 00 __ LDA #$00
1f18 : 85 49 __ STA T2 + 0 
1f1a : 18 __ __ CLC
.l5:
1f1b : 69 02 __ ADC #$02
1f1d : 0a __ __ ASL
1f1e : 0a __ __ ASL
1f1f : 0a __ __ ASL
1f20 : 09 05 __ ORA #$05
1f22 : 18 __ __ CLC
1f23 : 65 14 __ ADC P7 ; (state + 0)
1f25 : 85 47 __ STA T1 + 0 
1f27 : a5 15 __ LDA P8 ; (state + 1)
1f29 : 69 00 __ ADC #$00
1f2b : 85 48 __ STA T1 + 1 
1f2d : a0 02 __ LDY #$02
1f2f : b1 47 __ LDA (T1 + 0),y 
1f31 : 85 4a __ STA T4 + 0 
1f33 : 0a __ __ ASL
1f34 : 0a __ __ ASL
1f35 : 65 4a __ ADC T4 + 0 
1f37 : 0a __ __ ASL
1f38 : 0a __ __ ASL
1f39 : 85 45 __ STA T0 + 0 
1f3b : a9 00 __ LDA #$00
1f3d : 2a __ __ ROL
1f3e : 06 45 __ ASL T0 + 0 
1f40 : 2a __ __ ROL
1f41 : aa __ __ TAX
1f42 : a9 5b __ LDA #$5b
1f44 : 65 45 __ ADC T0 + 0 
1f46 : 85 45 __ STA T0 + 0 
1f48 : 8a __ __ TXA
1f49 : 69 26 __ ADC #$26
1f4b : 85 46 __ STA T0 + 1 
1f4d : a0 00 __ LDY #$00
1f4f : b1 47 __ LDA (T1 + 0),y 
1f51 : 85 4c __ STA T5 + 0 
1f53 : a8 __ __ TAY
1f54 : b1 45 __ LDA (T0 + 0),y 
1f56 : 20 52 0b JSR $0b52 ; (cell_glyph.s4 + 0)
1f59 : 85 13 __ STA P6 
1f5b : a5 4c __ LDA T5 + 0 
1f5d : 85 0d __ STA P0 
1f5f : a5 4a __ LDA T4 + 0 
1f61 : 85 0e __ STA P1 
1f63 : 20 e6 0a JSR $0ae6 ; (gotoxy.s4 + 0)
1f66 : a5 13 __ LDA P6 
1f68 : 20 ef 0a JSR $0aef ; (putpch.s4 + 0)
1f6b : a0 00 __ LDY #$00
1f6d : b1 47 __ LDA (T1 + 0),y 
1f6f : 85 4a __ STA T4 + 0 
1f71 : c8 __ __ INY
1f72 : b1 47 __ LDA (T1 + 0),y 
1f74 : 85 4b __ STA T4 + 1 
1f76 : a0 04 __ LDY #$04
1f78 : b1 47 __ LDA (T1 + 0),y 
1f7a : 85 45 __ STA T0 + 0 
1f7c : 18 __ __ CLC
1f7d : 65 4a __ ADC T4 + 0 
1f7f : 85 4c __ STA T5 + 0 
1f81 : 85 0d __ STA P0 
1f83 : c8 __ __ INY
1f84 : b1 47 __ LDA (T1 + 0),y 
1f86 : 85 46 __ STA T0 + 1 
1f88 : 65 4b __ ADC T4 + 1 
1f8a : 85 4d __ STA T5 + 1 
1f8c : 85 0e __ STA P1 
1f8e : a0 02 __ LDY #$02
1f90 : b1 47 __ LDA (T1 + 0),y 
1f92 : 85 4e __ STA T6 + 0 
1f94 : 85 0f __ STA P2 
1f96 : c8 __ __ INY
1f97 : b1 47 __ LDA (T1 + 0),y 
1f99 : 85 4f __ STA T6 + 1 
1f9b : 85 10 __ STA P3 
1f9d : 20 9f 20 JSR $209f ; (enemy_blocked_at.s4 + 0)
1fa0 : aa __ __ TAX
1fa1 : f0 1f __ BEQ $1fc2 ; (step_enemies.s6 + 0)
.s19:
1fa3 : 38 __ __ SEC
1fa4 : a9 00 __ LDA #$00
1fa6 : e5 45 __ SBC T0 + 0 
1fa8 : a0 04 __ LDY #$04
1faa : 91 47 __ STA (T1 + 0),y 
1fac : aa __ __ TAX
1fad : a9 00 __ LDA #$00
1faf : e5 46 __ SBC T0 + 1 
1fb1 : 85 46 __ STA T0 + 1 
1fb3 : c8 __ __ INY
1fb4 : 91 47 __ STA (T1 + 0),y 
1fb6 : 8a __ __ TXA
1fb7 : 18 __ __ CLC
1fb8 : 65 4a __ ADC T4 + 0 
1fba : 85 4c __ STA T5 + 0 
1fbc : a5 46 __ LDA T0 + 1 
1fbe : 65 4b __ ADC T4 + 1 
1fc0 : 85 4d __ STA T5 + 1 
.s6:
1fc2 : a5 4c __ LDA T5 + 0 
1fc4 : 85 0d __ STA P0 
1fc6 : a5 4d __ LDA T5 + 1 
1fc8 : 85 0e __ STA P1 
1fca : 20 9f 20 JSR $209f ; (enemy_blocked_at.s4 + 0)
1fcd : aa __ __ TAX
1fce : d0 0b __ BNE $1fdb ; (step_enemies.s8 + 0)
.s7:
1fd0 : a5 0d __ LDA P0 
1fd2 : a0 00 __ LDY #$00
1fd4 : 91 47 __ STA (T1 + 0),y 
1fd6 : a5 0e __ LDA P1 
1fd8 : c8 __ __ INY
1fd9 : 91 47 __ STA (T1 + 0),y 
.s8:
1fdb : a0 00 __ LDY #$00
1fdd : b1 47 __ LDA (T1 + 0),y 
1fdf : 85 0d __ STA P0 
1fe1 : c8 __ __ INY
1fe2 : b1 47 __ LDA (T1 + 0),y 
1fe4 : 85 0e __ STA P1 
1fe6 : a0 06 __ LDY #$06
1fe8 : b1 47 __ LDA (T1 + 0),y 
1fea : 85 45 __ STA T0 + 0 
1fec : 18 __ __ CLC
1fed : 65 0f __ ADC P2 
1fef : 85 4c __ STA T5 + 0 
1ff1 : 85 0f __ STA P2 
1ff3 : c8 __ __ INY
1ff4 : b1 47 __ LDA (T1 + 0),y 
1ff6 : 85 46 __ STA T0 + 1 
1ff8 : 65 10 __ ADC P3 
1ffa : 85 4d __ STA T5 + 1 
1ffc : 85 10 __ STA P3 
1ffe : 20 9f 20 JSR $209f ; (enemy_blocked_at.s4 + 0)
2001 : aa __ __ TAX
2002 : f0 1f __ BEQ $2023 ; (step_enemies.s9 + 0)
.s18:
2004 : 38 __ __ SEC
2005 : a9 00 __ LDA #$00
2007 : e5 45 __ SBC T0 + 0 
2009 : a0 06 __ LDY #$06
200b : 91 47 __ STA (T1 + 0),y 
200d : aa __ __ TAX
200e : a9 00 __ LDA #$00
2010 : e5 46 __ SBC T0 + 1 
2012 : 85 46 __ STA T0 + 1 
2014 : c8 __ __ INY
2015 : 91 47 __ STA (T1 + 0),y 
2017 : 8a __ __ TXA
2018 : 18 __ __ CLC
2019 : 65 4e __ ADC T6 + 0 
201b : 85 4c __ STA T5 + 0 
201d : a5 46 __ LDA T0 + 1 
201f : 65 4f __ ADC T6 + 1 
2021 : 85 4d __ STA T5 + 1 
.s9:
2023 : a5 4c __ LDA T5 + 0 
2025 : 85 0f __ STA P2 
2027 : a5 4d __ LDA T5 + 1 
2029 : 85 10 __ STA P3 
202b : 20 9f 20 JSR $209f ; (enemy_blocked_at.s4 + 0)
202e : aa __ __ TAX
202f : d0 0b __ BNE $203c ; (step_enemies.s11 + 0)
.s10:
2031 : a5 0f __ LDA P2 
2033 : a0 02 __ LDY #$02
2035 : 91 47 __ STA (T1 + 0),y 
2037 : a5 10 __ LDA P3 
2039 : c8 __ __ INY
203a : 91 47 __ STA (T1 + 0),y 
.s11:
203c : a0 02 __ LDY #$02
203e : b1 47 __ LDA (T1 + 0),y 
2040 : 85 11 __ STA P4 
2042 : 0a __ __ ASL
2043 : 0a __ __ ASL
2044 : 65 11 __ ADC P4 
2046 : 0a __ __ ASL
2047 : 0a __ __ ASL
2048 : 85 47 __ STA T1 + 0 
204a : a9 00 __ LDA #$00
204c : 2a __ __ ROL
204d : 06 47 __ ASL T1 + 0 
204f : 2a __ __ ROL
2050 : aa __ __ TAX
2051 : a9 5b __ LDA #$5b
2053 : 65 47 __ ADC T1 + 0 
2055 : 85 47 __ STA T1 + 0 
2057 : 8a __ __ TXA
2058 : 69 26 __ ADC #$26
205a : 85 48 __ STA T1 + 1 
205c : a4 0d __ LDY P0 
205e : b1 47 __ LDA (T1 + 0),y 
2060 : c9 02 __ CMP #$02
2062 : f0 1e __ BEQ $2082 ; (step_enemies.s15 + 0)
.s12:
2064 : a5 0e __ LDA P1 
2066 : a0 0d __ LDY #$0d
2068 : d1 14 __ CMP (P7),y ; (state + 0)
206a : d0 1b __ BNE $2087 ; (step_enemies.s13 + 0)
.s17:
206c : a5 0d __ LDA P0 
206e : 88 __ __ DEY
206f : d1 14 __ CMP (P7),y ; (state + 0)
2071 : d0 14 __ BNE $2087 ; (step_enemies.s13 + 0)
.s14:
2073 : a9 00 __ LDA #$00
2075 : a0 0f __ LDY #$0f
2077 : d1 14 __ CMP (P7),y ; (state + 0)
2079 : d0 0c __ BNE $2087 ; (step_enemies.s13 + 0)
.s16:
207b : a5 11 __ LDA P4 
207d : 88 __ __ DEY
207e : d1 14 __ CMP (P7),y ; (state + 0)
2080 : d0 05 __ BNE $2087 ; (step_enemies.s13 + 0)
.s15:
2082 : a9 01 __ LDA #$01
2084 : a8 __ __ TAY
2085 : 91 14 __ STA (P7),y ; (state + 0)
.s13:
2087 : a5 11 __ LDA P4 
2089 : 85 0e __ STA P1 
208b : 20 e6 0a JSR $0ae6 ; (gotoxy.s4 + 0)
208e : a9 4f __ LDA #$4f
2090 : 20 ef 0a JSR $0aef ; (putpch.s4 + 0)
2093 : e6 49 __ INC T2 + 0 
2095 : a5 49 __ LDA T2 + 0 
2097 : c9 04 __ CMP #$04
2099 : b0 03 __ BCS $209e ; (step_enemies.s3 + 0)
209b : 4c 1b 1f JMP $1f1b ; (step_enemies.l5 + 0)
.s3:
209e : 60 __ __ RTS
--------------------------------------------------------------------
enemy_blocked_at: ; enemy_blocked_at(i16,i16)->bool
; 379, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64Cprograms/xonix.c"
.s4:
209f : a4 0d __ LDY P0 ; (x + 0)
20a1 : a5 0e __ LDA P1 ; (x + 1)
20a3 : 30 12 __ BMI $20b7 ; (enemy_blocked_at.s10 + 0)
.s5:
20a5 : d0 10 __ BNE $20b7 ; (enemy_blocked_at.s10 + 0)
.s12:
20a7 : c0 28 __ CPY #$28
20a9 : b0 0c __ BCS $20b7 ; (enemy_blocked_at.s10 + 0)
.s6:
20ab : a5 10 __ LDA P3 ; (y + 1)
20ad : 30 08 __ BMI $20b7 ; (enemy_blocked_at.s10 + 0)
.s7:
20af : d0 06 __ BNE $20b7 ; (enemy_blocked_at.s10 + 0)
.s11:
20b1 : a5 0f __ LDA P2 ; (y + 0)
20b3 : c9 17 __ CMP #$17
20b5 : 90 03 __ BCC $20ba ; (enemy_blocked_at.s8 + 0)
.s10:
20b7 : a9 01 __ LDA #$01
.s3:
20b9 : 60 __ __ RTS
.s8:
20ba : 0a __ __ ASL
20bb : 0a __ __ ASL
20bc : 65 0f __ ADC P2 ; (y + 0)
20be : 0a __ __ ASL
20bf : 0a __ __ ASL
20c0 : 85 1b __ STA ACCU + 0 
20c2 : a9 00 __ LDA #$00
20c4 : 2a __ __ ROL
20c5 : 06 1b __ ASL ACCU + 0 
20c7 : 2a __ __ ROL
20c8 : aa __ __ TAX
20c9 : a9 5b __ LDA #$5b
20cb : 65 1b __ ADC ACCU + 0 
20cd : 85 1b __ STA ACCU + 0 
20cf : 8a __ __ TXA
20d0 : 69 26 __ ADC #$26
20d2 : 85 1c __ STA ACCU + 1 
20d4 : b1 1b __ LDA (ACCU + 0),y 
20d6 : c9 01 __ CMP #$01
20d8 : f0 df __ BEQ $20b9 ; (enemy_blocked_at.s3 + 0)
.s9:
20da : a9 00 __ LDA #$00
20dc : 60 __ __ RTS
--------------------------------------------------------------------
mul32by8: ; mul32by8
20dd : a0 00 __ LDY #$00
20df : 84 07 __ STY WORK + 4 
20e1 : 84 08 __ STY WORK + 5 
20e3 : 84 09 __ STY WORK + 6 
20e5 : 4a __ __ LSR
20e6 : b0 0d __ BCS $20f5 ; (mul32by8 + 24)
20e8 : f0 26 __ BEQ $2110 ; (mul32by8 + 51)
20ea : 06 1b __ ASL ACCU + 0 
20ec : 26 1c __ ROL ACCU + 1 
20ee : 26 1d __ ROL ACCU + 2 
20f0 : 26 1e __ ROL ACCU + 3 
20f2 : 4a __ __ LSR
20f3 : 90 f5 __ BCC $20ea ; (mul32by8 + 13)
20f5 : aa __ __ TAX
20f6 : 18 __ __ CLC
20f7 : a5 07 __ LDA WORK + 4 
20f9 : 65 1b __ ADC ACCU + 0 
20fb : 85 07 __ STA WORK + 4 
20fd : a5 08 __ LDA WORK + 5 
20ff : 65 1c __ ADC ACCU + 1 
2101 : 85 08 __ STA WORK + 5 
2103 : a5 09 __ LDA WORK + 6 
2105 : 65 1d __ ADC ACCU + 2 
2107 : 85 09 __ STA WORK + 6 
2109 : 98 __ __ TYA
210a : 65 1e __ ADC ACCU + 3 
210c : a8 __ __ TAY
210d : 8a __ __ TXA
210e : d0 da __ BNE $20ea ; (mul32by8 + 13)
2110 : 84 0a __ STY WORK + 7 
2112 : 60 __ __ RTS
--------------------------------------------------------------------
freg: ; freg
2113 : b1 19 __ LDA (IP + 0),y 
2115 : c8 __ __ INY
2116 : aa __ __ TAX
2117 : b5 00 __ LDA $00,x 
2119 : 85 03 __ STA WORK + 0 
211b : b5 01 __ LDA $01,x 
211d : 85 04 __ STA WORK + 1 
211f : b5 02 __ LDA $02,x 
2121 : 85 05 __ STA WORK + 2 
2123 : b5 03 __ LDA WORK + 0,x 
2125 : 85 06 __ STA WORK + 3 
2127 : a5 05 __ LDA WORK + 2 
2129 : 0a __ __ ASL
212a : a5 06 __ LDA WORK + 3 
212c : 2a __ __ ROL
212d : 85 08 __ STA WORK + 5 
212f : f0 06 __ BEQ $2137 ; (freg + 36)
2131 : a5 05 __ LDA WORK + 2 
2133 : 09 80 __ ORA #$80
2135 : 85 05 __ STA WORK + 2 
2137 : a5 1d __ LDA ACCU + 2 
2139 : 0a __ __ ASL
213a : a5 1e __ LDA ACCU + 3 
213c : 2a __ __ ROL
213d : 85 07 __ STA WORK + 4 
213f : f0 06 __ BEQ $2147 ; (freg + 52)
2141 : a5 1d __ LDA ACCU + 2 
2143 : 09 80 __ ORA #$80
2145 : 85 1d __ STA ACCU + 2 
2147 : 60 __ __ RTS
2148 : 06 1e __ ASL ACCU + 3 
214a : a5 07 __ LDA WORK + 4 
214c : 6a __ __ ROR
214d : 85 1e __ STA ACCU + 3 
214f : b0 06 __ BCS $2157 ; (freg + 68)
2151 : a5 1d __ LDA ACCU + 2 
2153 : 29 7f __ AND #$7f
2155 : 85 1d __ STA ACCU + 2 
2157 : 60 __ __ RTS
--------------------------------------------------------------------
faddsub: ; faddsub
2158 : a5 06 __ LDA WORK + 3 
215a : 49 80 __ EOR #$80
215c : 85 06 __ STA WORK + 3 
215e : a9 ff __ LDA #$ff
2160 : c5 07 __ CMP WORK + 4 
2162 : f0 04 __ BEQ $2168 ; (faddsub + 16)
2164 : c5 08 __ CMP WORK + 5 
2166 : d0 11 __ BNE $2179 ; (faddsub + 33)
2168 : a5 1e __ LDA ACCU + 3 
216a : 09 7f __ ORA #$7f
216c : 85 1e __ STA ACCU + 3 
216e : a9 80 __ LDA #$80
2170 : 85 1d __ STA ACCU + 2 
2172 : a9 00 __ LDA #$00
2174 : 85 1b __ STA ACCU + 0 
2176 : 85 1c __ STA ACCU + 1 
2178 : 60 __ __ RTS
2179 : 38 __ __ SEC
217a : a5 07 __ LDA WORK + 4 
217c : e5 08 __ SBC WORK + 5 
217e : f0 38 __ BEQ $21b8 ; (faddsub + 96)
2180 : aa __ __ TAX
2181 : b0 25 __ BCS $21a8 ; (faddsub + 80)
2183 : e0 e9 __ CPX #$e9
2185 : b0 0e __ BCS $2195 ; (faddsub + 61)
2187 : a5 08 __ LDA WORK + 5 
2189 : 85 07 __ STA WORK + 4 
218b : a9 00 __ LDA #$00
218d : 85 1b __ STA ACCU + 0 
218f : 85 1c __ STA ACCU + 1 
2191 : 85 1d __ STA ACCU + 2 
2193 : f0 23 __ BEQ $21b8 ; (faddsub + 96)
2195 : a5 1d __ LDA ACCU + 2 
2197 : 4a __ __ LSR
2198 : 66 1c __ ROR ACCU + 1 
219a : 66 1b __ ROR ACCU + 0 
219c : e8 __ __ INX
219d : d0 f8 __ BNE $2197 ; (faddsub + 63)
219f : 85 1d __ STA ACCU + 2 
21a1 : a5 08 __ LDA WORK + 5 
21a3 : 85 07 __ STA WORK + 4 
21a5 : 4c b8 21 JMP $21b8 ; (faddsub + 96)
21a8 : e0 18 __ CPX #$18
21aa : b0 33 __ BCS $21df ; (faddsub + 135)
21ac : a5 05 __ LDA WORK + 2 
21ae : 4a __ __ LSR
21af : 66 04 __ ROR WORK + 1 
21b1 : 66 03 __ ROR WORK + 0 
21b3 : ca __ __ DEX
21b4 : d0 f8 __ BNE $21ae ; (faddsub + 86)
21b6 : 85 05 __ STA WORK + 2 
21b8 : a5 1e __ LDA ACCU + 3 
21ba : 29 80 __ AND #$80
21bc : 85 1e __ STA ACCU + 3 
21be : 45 06 __ EOR WORK + 3 
21c0 : 30 31 __ BMI $21f3 ; (faddsub + 155)
21c2 : 18 __ __ CLC
21c3 : a5 1b __ LDA ACCU + 0 
21c5 : 65 03 __ ADC WORK + 0 
21c7 : 85 1b __ STA ACCU + 0 
21c9 : a5 1c __ LDA ACCU + 1 
21cb : 65 04 __ ADC WORK + 1 
21cd : 85 1c __ STA ACCU + 1 
21cf : a5 1d __ LDA ACCU + 2 
21d1 : 65 05 __ ADC WORK + 2 
21d3 : 85 1d __ STA ACCU + 2 
21d5 : 90 08 __ BCC $21df ; (faddsub + 135)
21d7 : 66 1d __ ROR ACCU + 2 
21d9 : 66 1c __ ROR ACCU + 1 
21db : 66 1b __ ROR ACCU + 0 
21dd : e6 07 __ INC WORK + 4 
21df : a5 07 __ LDA WORK + 4 
21e1 : c9 ff __ CMP #$ff
21e3 : f0 83 __ BEQ $2168 ; (faddsub + 16)
21e5 : 4a __ __ LSR
21e6 : 05 1e __ ORA ACCU + 3 
21e8 : 85 1e __ STA ACCU + 3 
21ea : b0 06 __ BCS $21f2 ; (faddsub + 154)
21ec : a5 1d __ LDA ACCU + 2 
21ee : 29 7f __ AND #$7f
21f0 : 85 1d __ STA ACCU + 2 
21f2 : 60 __ __ RTS
21f3 : 38 __ __ SEC
21f4 : a5 1b __ LDA ACCU + 0 
21f6 : e5 03 __ SBC WORK + 0 
21f8 : 85 1b __ STA ACCU + 0 
21fa : a5 1c __ LDA ACCU + 1 
21fc : e5 04 __ SBC WORK + 1 
21fe : 85 1c __ STA ACCU + 1 
2200 : a5 1d __ LDA ACCU + 2 
2202 : e5 05 __ SBC WORK + 2 
2204 : 85 1d __ STA ACCU + 2 
2206 : b0 19 __ BCS $2221 ; (faddsub + 201)
2208 : 38 __ __ SEC
2209 : a9 00 __ LDA #$00
220b : e5 1b __ SBC ACCU + 0 
220d : 85 1b __ STA ACCU + 0 
220f : a9 00 __ LDA #$00
2211 : e5 1c __ SBC ACCU + 1 
2213 : 85 1c __ STA ACCU + 1 
2215 : a9 00 __ LDA #$00
2217 : e5 1d __ SBC ACCU + 2 
2219 : 85 1d __ STA ACCU + 2 
221b : a5 1e __ LDA ACCU + 3 
221d : 49 80 __ EOR #$80
221f : 85 1e __ STA ACCU + 3 
2221 : a5 1d __ LDA ACCU + 2 
2223 : 30 ba __ BMI $21df ; (faddsub + 135)
2225 : 05 1c __ ORA ACCU + 1 
2227 : 05 1b __ ORA ACCU + 0 
2229 : f0 0f __ BEQ $223a ; (faddsub + 226)
222b : c6 07 __ DEC WORK + 4 
222d : f0 0b __ BEQ $223a ; (faddsub + 226)
222f : 06 1b __ ASL ACCU + 0 
2231 : 26 1c __ ROL ACCU + 1 
2233 : 26 1d __ ROL ACCU + 2 
2235 : 10 f4 __ BPL $222b ; (faddsub + 211)
2237 : 4c df 21 JMP $21df ; (faddsub + 135)
223a : a9 00 __ LDA #$00
223c : 85 1b __ STA ACCU + 0 
223e : 85 1c __ STA ACCU + 1 
2240 : 85 1d __ STA ACCU + 2 
2242 : 85 1e __ STA ACCU + 3 
2244 : 60 __ __ RTS
--------------------------------------------------------------------
crt_fmul: ; crt_fmul
2245 : a5 1b __ LDA ACCU + 0 
2247 : 05 1c __ ORA ACCU + 1 
2249 : 05 1d __ ORA ACCU + 2 
224b : f0 0e __ BEQ $225b ; (crt_fmul + 22)
224d : a5 03 __ LDA WORK + 0 
224f : 05 04 __ ORA WORK + 1 
2251 : 05 05 __ ORA WORK + 2 
2253 : d0 09 __ BNE $225e ; (crt_fmul + 25)
2255 : 85 1b __ STA ACCU + 0 
2257 : 85 1c __ STA ACCU + 1 
2259 : 85 1d __ STA ACCU + 2 
225b : 85 1e __ STA ACCU + 3 
225d : 60 __ __ RTS
225e : a5 1e __ LDA ACCU + 3 
2260 : 45 06 __ EOR WORK + 3 
2262 : 29 80 __ AND #$80
2264 : 85 1e __ STA ACCU + 3 
2266 : a9 ff __ LDA #$ff
2268 : c5 07 __ CMP WORK + 4 
226a : f0 42 __ BEQ $22ae ; (crt_fmul + 105)
226c : c5 08 __ CMP WORK + 5 
226e : f0 3e __ BEQ $22ae ; (crt_fmul + 105)
2270 : a9 00 __ LDA #$00
2272 : 85 09 __ STA WORK + 6 
2274 : 85 0a __ STA WORK + 7 
2276 : 85 0b __ STA WORK + 8 
2278 : a4 1b __ LDY ACCU + 0 
227a : a5 03 __ LDA WORK + 0 
227c : d0 06 __ BNE $2284 ; (crt_fmul + 63)
227e : a5 04 __ LDA WORK + 1 
2280 : f0 0a __ BEQ $228c ; (crt_fmul + 71)
2282 : d0 05 __ BNE $2289 ; (crt_fmul + 68)
2284 : 20 df 22 JSR $22df ; (crt_fmul8 + 0)
2287 : a5 04 __ LDA WORK + 1 
2289 : 20 df 22 JSR $22df ; (crt_fmul8 + 0)
228c : a5 05 __ LDA WORK + 2 
228e : 20 df 22 JSR $22df ; (crt_fmul8 + 0)
2291 : 38 __ __ SEC
2292 : a5 0b __ LDA WORK + 8 
2294 : 30 06 __ BMI $229c ; (crt_fmul + 87)
2296 : 06 09 __ ASL WORK + 6 
2298 : 26 0a __ ROL WORK + 7 
229a : 2a __ __ ROL
229b : 18 __ __ CLC
229c : 29 7f __ AND #$7f
229e : 85 0b __ STA WORK + 8 
22a0 : a5 07 __ LDA WORK + 4 
22a2 : 65 08 __ ADC WORK + 5 
22a4 : 90 19 __ BCC $22bf ; (crt_fmul + 122)
22a6 : e9 7f __ SBC #$7f
22a8 : b0 04 __ BCS $22ae ; (crt_fmul + 105)
22aa : c9 ff __ CMP #$ff
22ac : d0 15 __ BNE $22c3 ; (crt_fmul + 126)
22ae : a5 1e __ LDA ACCU + 3 
22b0 : 09 7f __ ORA #$7f
22b2 : 85 1e __ STA ACCU + 3 
22b4 : a9 80 __ LDA #$80
22b6 : 85 1d __ STA ACCU + 2 
22b8 : a9 00 __ LDA #$00
22ba : 85 1b __ STA ACCU + 0 
22bc : 85 1c __ STA ACCU + 1 
22be : 60 __ __ RTS
22bf : e9 7e __ SBC #$7e
22c1 : 90 15 __ BCC $22d8 ; (crt_fmul + 147)
22c3 : 4a __ __ LSR
22c4 : 05 1e __ ORA ACCU + 3 
22c6 : 85 1e __ STA ACCU + 3 
22c8 : a9 00 __ LDA #$00
22ca : 6a __ __ ROR
22cb : 05 0b __ ORA WORK + 8 
22cd : 85 1d __ STA ACCU + 2 
22cf : a5 0a __ LDA WORK + 7 
22d1 : 85 1c __ STA ACCU + 1 
22d3 : a5 09 __ LDA WORK + 6 
22d5 : 85 1b __ STA ACCU + 0 
22d7 : 60 __ __ RTS
22d8 : a9 00 __ LDA #$00
22da : 85 1e __ STA ACCU + 3 
22dc : f0 d8 __ BEQ $22b6 ; (crt_fmul + 113)
22de : 60 __ __ RTS
--------------------------------------------------------------------
crt_fmul8: ; crt_fmul8
22df : 38 __ __ SEC
22e0 : 6a __ __ ROR
22e1 : 90 1e __ BCC $2301 ; (crt_fmul8 + 34)
22e3 : aa __ __ TAX
22e4 : 18 __ __ CLC
22e5 : 98 __ __ TYA
22e6 : 65 09 __ ADC WORK + 6 
22e8 : 85 09 __ STA WORK + 6 
22ea : a5 0a __ LDA WORK + 7 
22ec : 65 1c __ ADC ACCU + 1 
22ee : 85 0a __ STA WORK + 7 
22f0 : a5 0b __ LDA WORK + 8 
22f2 : 65 1d __ ADC ACCU + 2 
22f4 : 6a __ __ ROR
22f5 : 85 0b __ STA WORK + 8 
22f7 : 8a __ __ TXA
22f8 : 66 0a __ ROR WORK + 7 
22fa : 66 09 __ ROR WORK + 6 
22fc : 4a __ __ LSR
22fd : f0 0d __ BEQ $230c ; (crt_fmul8 + 45)
22ff : b0 e2 __ BCS $22e3 ; (crt_fmul8 + 4)
2301 : 66 0b __ ROR WORK + 8 
2303 : 66 0a __ ROR WORK + 7 
2305 : 66 09 __ ROR WORK + 6 
2307 : 4a __ __ LSR
2308 : 90 f7 __ BCC $2301 ; (crt_fmul8 + 34)
230a : d0 d7 __ BNE $22e3 ; (crt_fmul8 + 4)
230c : 60 __ __ RTS
--------------------------------------------------------------------
crt_fdiv: ; crt_fdiv
230d : a5 1b __ LDA ACCU + 0 
230f : 05 1c __ ORA ACCU + 1 
2311 : 05 1d __ ORA ACCU + 2 
2313 : d0 03 __ BNE $2318 ; (crt_fdiv + 11)
2315 : 85 1e __ STA ACCU + 3 
2317 : 60 __ __ RTS
2318 : a5 1e __ LDA ACCU + 3 
231a : 45 06 __ EOR WORK + 3 
231c : 29 80 __ AND #$80
231e : 85 1e __ STA ACCU + 3 
2320 : a5 08 __ LDA WORK + 5 
2322 : f0 62 __ BEQ $2386 ; (crt_fdiv + 121)
2324 : a5 07 __ LDA WORK + 4 
2326 : c9 ff __ CMP #$ff
2328 : f0 5c __ BEQ $2386 ; (crt_fdiv + 121)
232a : a9 00 __ LDA #$00
232c : 85 09 __ STA WORK + 6 
232e : 85 0a __ STA WORK + 7 
2330 : 85 0b __ STA WORK + 8 
2332 : a2 18 __ LDX #$18
2334 : a5 1b __ LDA ACCU + 0 
2336 : c5 03 __ CMP WORK + 0 
2338 : a5 1c __ LDA ACCU + 1 
233a : e5 04 __ SBC WORK + 1 
233c : a5 1d __ LDA ACCU + 2 
233e : e5 05 __ SBC WORK + 2 
2340 : 90 13 __ BCC $2355 ; (crt_fdiv + 72)
2342 : a5 1b __ LDA ACCU + 0 
2344 : e5 03 __ SBC WORK + 0 
2346 : 85 1b __ STA ACCU + 0 
2348 : a5 1c __ LDA ACCU + 1 
234a : e5 04 __ SBC WORK + 1 
234c : 85 1c __ STA ACCU + 1 
234e : a5 1d __ LDA ACCU + 2 
2350 : e5 05 __ SBC WORK + 2 
2352 : 85 1d __ STA ACCU + 2 
2354 : 38 __ __ SEC
2355 : 26 09 __ ROL WORK + 6 
2357 : 26 0a __ ROL WORK + 7 
2359 : 26 0b __ ROL WORK + 8 
235b : ca __ __ DEX
235c : f0 0a __ BEQ $2368 ; (crt_fdiv + 91)
235e : 06 1b __ ASL ACCU + 0 
2360 : 26 1c __ ROL ACCU + 1 
2362 : 26 1d __ ROL ACCU + 2 
2364 : b0 dc __ BCS $2342 ; (crt_fdiv + 53)
2366 : 90 cc __ BCC $2334 ; (crt_fdiv + 39)
2368 : 38 __ __ SEC
2369 : a5 0b __ LDA WORK + 8 
236b : 30 06 __ BMI $2373 ; (crt_fdiv + 102)
236d : 06 09 __ ASL WORK + 6 
236f : 26 0a __ ROL WORK + 7 
2371 : 2a __ __ ROL
2372 : 18 __ __ CLC
2373 : 29 7f __ AND #$7f
2375 : 85 0b __ STA WORK + 8 
2377 : a5 07 __ LDA WORK + 4 
2379 : e5 08 __ SBC WORK + 5 
237b : 90 1a __ BCC $2397 ; (crt_fdiv + 138)
237d : 18 __ __ CLC
237e : 69 7f __ ADC #$7f
2380 : b0 04 __ BCS $2386 ; (crt_fdiv + 121)
2382 : c9 ff __ CMP #$ff
2384 : d0 15 __ BNE $239b ; (crt_fdiv + 142)
2386 : a5 1e __ LDA ACCU + 3 
2388 : 09 7f __ ORA #$7f
238a : 85 1e __ STA ACCU + 3 
238c : a9 80 __ LDA #$80
238e : 85 1d __ STA ACCU + 2 
2390 : a9 00 __ LDA #$00
2392 : 85 1c __ STA ACCU + 1 
2394 : 85 1b __ STA ACCU + 0 
2396 : 60 __ __ RTS
2397 : 69 7f __ ADC #$7f
2399 : 90 15 __ BCC $23b0 ; (crt_fdiv + 163)
239b : 4a __ __ LSR
239c : 05 1e __ ORA ACCU + 3 
239e : 85 1e __ STA ACCU + 3 
23a0 : a9 00 __ LDA #$00
23a2 : 6a __ __ ROR
23a3 : 05 0b __ ORA WORK + 8 
23a5 : 85 1d __ STA ACCU + 2 
23a7 : a5 0a __ LDA WORK + 7 
23a9 : 85 1c __ STA ACCU + 1 
23ab : a5 09 __ LDA WORK + 6 
23ad : 85 1b __ STA ACCU + 0 
23af : 60 __ __ RTS
23b0 : a9 00 __ LDA #$00
23b2 : 85 1e __ STA ACCU + 3 
23b4 : 85 1d __ STA ACCU + 2 
23b6 : 85 1c __ STA ACCU + 1 
23b8 : 85 1b __ STA ACCU + 0 
23ba : 60 __ __ RTS
--------------------------------------------------------------------
divs16: ; divs16
23bb : 24 1c __ BIT ACCU + 1 
23bd : 10 0d __ BPL $23cc ; (divs16 + 17)
23bf : 20 d9 23 JSR $23d9 ; (negaccu + 0)
23c2 : 24 04 __ BIT WORK + 1 
23c4 : 10 0d __ BPL $23d3 ; (divs16 + 24)
23c6 : 20 e7 23 JSR $23e7 ; (negtmp + 0)
23c9 : 4c f5 23 JMP $23f5 ; (divmod + 0)
23cc : 24 04 __ BIT WORK + 1 
23ce : 10 f9 __ BPL $23c9 ; (divs16 + 14)
23d0 : 20 e7 23 JSR $23e7 ; (negtmp + 0)
23d3 : 20 f5 23 JSR $23f5 ; (divmod + 0)
23d6 : 4c d9 23 JMP $23d9 ; (negaccu + 0)
--------------------------------------------------------------------
negaccu: ; negaccu
23d9 : 38 __ __ SEC
23da : a9 00 __ LDA #$00
23dc : e5 1b __ SBC ACCU + 0 
23de : 85 1b __ STA ACCU + 0 
23e0 : a9 00 __ LDA #$00
23e2 : e5 1c __ SBC ACCU + 1 
23e4 : 85 1c __ STA ACCU + 1 
23e6 : 60 __ __ RTS
--------------------------------------------------------------------
negtmp: ; negtmp
23e7 : 38 __ __ SEC
23e8 : a9 00 __ LDA #$00
23ea : e5 03 __ SBC WORK + 0 
23ec : 85 03 __ STA WORK + 0 
23ee : a9 00 __ LDA #$00
23f0 : e5 04 __ SBC WORK + 1 
23f2 : 85 04 __ STA WORK + 1 
23f4 : 60 __ __ RTS
--------------------------------------------------------------------
divmod: ; divmod
23f5 : a5 1c __ LDA ACCU + 1 
23f7 : d0 31 __ BNE $242a ; (divmod + 53)
23f9 : a5 04 __ LDA WORK + 1 
23fb : d0 1e __ BNE $241b ; (divmod + 38)
23fd : 85 06 __ STA WORK + 3 
23ff : a2 04 __ LDX #$04
2401 : 06 1b __ ASL ACCU + 0 
2403 : 2a __ __ ROL
2404 : c5 03 __ CMP WORK + 0 
2406 : 90 02 __ BCC $240a ; (divmod + 21)
2408 : e5 03 __ SBC WORK + 0 
240a : 26 1b __ ROL ACCU + 0 
240c : 2a __ __ ROL
240d : c5 03 __ CMP WORK + 0 
240f : 90 02 __ BCC $2413 ; (divmod + 30)
2411 : e5 03 __ SBC WORK + 0 
2413 : 26 1b __ ROL ACCU + 0 
2415 : ca __ __ DEX
2416 : d0 eb __ BNE $2403 ; (divmod + 14)
2418 : 85 05 __ STA WORK + 2 
241a : 60 __ __ RTS
241b : a5 1b __ LDA ACCU + 0 
241d : 85 05 __ STA WORK + 2 
241f : a5 1c __ LDA ACCU + 1 
2421 : 85 06 __ STA WORK + 3 
2423 : a9 00 __ LDA #$00
2425 : 85 1b __ STA ACCU + 0 
2427 : 85 1c __ STA ACCU + 1 
2429 : 60 __ __ RTS
242a : a5 04 __ LDA WORK + 1 
242c : d0 1f __ BNE $244d ; (divmod + 88)
242e : a5 03 __ LDA WORK + 0 
2430 : 30 1b __ BMI $244d ; (divmod + 88)
2432 : a9 00 __ LDA #$00
2434 : 85 06 __ STA WORK + 3 
2436 : a2 10 __ LDX #$10
2438 : 06 1b __ ASL ACCU + 0 
243a : 26 1c __ ROL ACCU + 1 
243c : 2a __ __ ROL
243d : c5 03 __ CMP WORK + 0 
243f : 90 02 __ BCC $2443 ; (divmod + 78)
2441 : e5 03 __ SBC WORK + 0 
2443 : 26 1b __ ROL ACCU + 0 
2445 : 26 1c __ ROL ACCU + 1 
2447 : ca __ __ DEX
2448 : d0 f2 __ BNE $243c ; (divmod + 71)
244a : 85 05 __ STA WORK + 2 
244c : 60 __ __ RTS
244d : a9 00 __ LDA #$00
244f : 85 05 __ STA WORK + 2 
2451 : 85 06 __ STA WORK + 3 
2453 : a0 10 __ LDY #$10
2455 : 18 __ __ CLC
2456 : 26 1b __ ROL ACCU + 0 
2458 : 26 1c __ ROL ACCU + 1 
245a : 26 05 __ ROL WORK + 2 
245c : 26 06 __ ROL WORK + 3 
245e : 38 __ __ SEC
245f : a5 05 __ LDA WORK + 2 
2461 : e5 03 __ SBC WORK + 0 
2463 : aa __ __ TAX
2464 : a5 06 __ LDA WORK + 3 
2466 : e5 04 __ SBC WORK + 1 
2468 : 90 04 __ BCC $246e ; (divmod + 121)
246a : 86 05 __ STX WORK + 2 
246c : 85 06 __ STA WORK + 3 
246e : 88 __ __ DEY
246f : d0 e5 __ BNE $2456 ; (divmod + 97)
2471 : 26 1b __ ROL ACCU + 0 
2473 : 26 1c __ ROL ACCU + 1 
2475 : 60 __ __ RTS
--------------------------------------------------------------------
mods16: ; mods16
2476 : 24 1c __ BIT ACCU + 1 
2478 : 10 10 __ BPL $248a ; (mods16 + 20)
247a : 20 d9 23 JSR $23d9 ; (negaccu + 0)
247d : 24 04 __ BIT WORK + 1 
247f : 10 03 __ BPL $2484 ; (mods16 + 14)
2481 : 20 e7 23 JSR $23e7 ; (negtmp + 0)
2484 : 20 f5 23 JSR $23f5 ; (divmod + 0)
2487 : 4c 95 24 JMP $2495 ; (negtmpb + 0)
248a : 24 04 __ BIT WORK + 1 
248c : 10 03 __ BPL $2491 ; (mods16 + 27)
248e : 20 e7 23 JSR $23e7 ; (negtmp + 0)
2491 : 4c f5 23 JMP $23f5 ; (divmod + 0)
2494 : 60 __ __ RTS
--------------------------------------------------------------------
negtmpb: ; negtmpb
2495 : 38 __ __ SEC
2496 : a9 00 __ LDA #$00
2498 : e5 05 __ SBC WORK + 2 
249a : 85 05 __ STA WORK + 2 
249c : a9 00 __ LDA #$00
249e : e5 06 __ SBC WORK + 3 
24a0 : 85 06 __ STA WORK + 3 
24a2 : 60 __ __ RTS
--------------------------------------------------------------------
f32_to_i16: ; f32_to_i16
24a3 : 20 37 21 JSR $2137 ; (freg + 36)
24a6 : a5 07 __ LDA WORK + 4 
24a8 : c9 7f __ CMP #$7f
24aa : b0 07 __ BCS $24b3 ; (f32_to_i16 + 16)
24ac : a9 00 __ LDA #$00
24ae : 85 1b __ STA ACCU + 0 
24b0 : 85 1c __ STA ACCU + 1 
24b2 : 60 __ __ RTS
24b3 : e9 8e __ SBC #$8e
24b5 : 90 16 __ BCC $24cd ; (f32_to_i16 + 42)
24b7 : 24 1e __ BIT ACCU + 3 
24b9 : 30 09 __ BMI $24c4 ; (f32_to_i16 + 33)
24bb : a9 ff __ LDA #$ff
24bd : 85 1b __ STA ACCU + 0 
24bf : a9 7f __ LDA #$7f
24c1 : 85 1c __ STA ACCU + 1 
24c3 : 60 __ __ RTS
24c4 : a9 00 __ LDA #$00
24c6 : 85 1b __ STA ACCU + 0 
24c8 : a9 80 __ LDA #$80
24ca : 85 1c __ STA ACCU + 1 
24cc : 60 __ __ RTS
24cd : aa __ __ TAX
24ce : a5 1c __ LDA ACCU + 1 
24d0 : 46 1d __ LSR ACCU + 2 
24d2 : 6a __ __ ROR
24d3 : e8 __ __ INX
24d4 : d0 fa __ BNE $24d0 ; (f32_to_i16 + 45)
24d6 : 24 1e __ BIT ACCU + 3 
24d8 : 10 0e __ BPL $24e8 ; (f32_to_i16 + 69)
24da : 38 __ __ SEC
24db : 49 ff __ EOR #$ff
24dd : 69 00 __ ADC #$00
24df : 85 1b __ STA ACCU + 0 
24e1 : a9 00 __ LDA #$00
24e3 : e5 1d __ SBC ACCU + 2 
24e5 : 85 1c __ STA ACCU + 1 
24e7 : 60 __ __ RTS
24e8 : 85 1b __ STA ACCU + 0 
24ea : a5 1d __ LDA ACCU + 2 
24ec : 85 1c __ STA ACCU + 1 
24ee : 60 __ __ RTS
--------------------------------------------------------------------
sint16_to_float: ; sint16_to_float
24ef : 24 1c __ BIT ACCU + 1 
24f1 : 30 03 __ BMI $24f6 ; (sint16_to_float + 7)
24f3 : 4c 0d 25 JMP $250d ; (uint16_to_float + 0)
24f6 : 38 __ __ SEC
24f7 : a9 00 __ LDA #$00
24f9 : e5 1b __ SBC ACCU + 0 
24fb : 85 1b __ STA ACCU + 0 
24fd : a9 00 __ LDA #$00
24ff : e5 1c __ SBC ACCU + 1 
2501 : 85 1c __ STA ACCU + 1 
2503 : 20 0d 25 JSR $250d ; (uint16_to_float + 0)
2506 : a5 1e __ LDA ACCU + 3 
2508 : 09 80 __ ORA #$80
250a : 85 1e __ STA ACCU + 3 
250c : 60 __ __ RTS
--------------------------------------------------------------------
uint16_to_float: ; uint16_to_float
250d : a5 1b __ LDA ACCU + 0 
250f : 05 1c __ ORA ACCU + 1 
2511 : d0 05 __ BNE $2518 ; (uint16_to_float + 11)
2513 : 85 1d __ STA ACCU + 2 
2515 : 85 1e __ STA ACCU + 3 
2517 : 60 __ __ RTS
2518 : a2 8e __ LDX #$8e
251a : a5 1c __ LDA ACCU + 1 
251c : 30 06 __ BMI $2524 ; (uint16_to_float + 23)
251e : ca __ __ DEX
251f : 06 1b __ ASL ACCU + 0 
2521 : 2a __ __ ROL
2522 : 10 fa __ BPL $251e ; (uint16_to_float + 17)
2524 : 0a __ __ ASL
2525 : 85 1d __ STA ACCU + 2 
2527 : a5 1b __ LDA ACCU + 0 
2529 : 85 1c __ STA ACCU + 1 
252b : 8a __ __ TXA
252c : 4a __ __ LSR
252d : 85 1e __ STA ACCU + 3 
252f : a9 00 __ LDA #$00
2531 : 85 1b __ STA ACCU + 0 
2533 : 66 1d __ ROR ACCU + 2 
2535 : 60 __ __ RTS
--------------------------------------------------------------------
divmod32: ; divmod32
2536 : a9 00 __ LDA #$00
2538 : 85 07 __ STA WORK + 4 
253a : 85 08 __ STA WORK + 5 
253c : 85 09 __ STA WORK + 6 
253e : 85 0a __ STA WORK + 7 
2540 : a5 05 __ LDA WORK + 2 
2542 : 05 06 __ ORA WORK + 3 
2544 : f0 4b __ BEQ $2591 ; (divmod32 + 91)
2546 : a0 10 __ LDY #$10
2548 : a5 1e __ LDA ACCU + 3 
254a : 85 08 __ STA WORK + 5 
254c : a5 1d __ LDA ACCU + 2 
254e : 85 07 __ STA WORK + 4 
2550 : a9 00 __ LDA #$00
2552 : 85 1d __ STA ACCU + 2 
2554 : 85 1e __ STA ACCU + 3 
2556 : 18 __ __ CLC
2557 : 26 1b __ ROL ACCU + 0 
2559 : 26 1c __ ROL ACCU + 1 
255b : 26 07 __ ROL WORK + 4 
255d : 26 08 __ ROL WORK + 5 
255f : 26 09 __ ROL WORK + 6 
2561 : 26 0a __ ROL WORK + 7 
2563 : a5 07 __ LDA WORK + 4 
2565 : c5 03 __ CMP WORK + 0 
2567 : a5 08 __ LDA WORK + 5 
2569 : e5 04 __ SBC WORK + 1 
256b : a5 09 __ LDA WORK + 6 
256d : e5 05 __ SBC WORK + 2 
256f : aa __ __ TAX
2570 : a5 0a __ LDA WORK + 7 
2572 : e5 06 __ SBC WORK + 3 
2574 : 90 11 __ BCC $2587 ; (divmod32 + 81)
2576 : 86 09 __ STX WORK + 6 
2578 : 85 0a __ STA WORK + 7 
257a : a5 07 __ LDA WORK + 4 
257c : e5 03 __ SBC WORK + 0 
257e : 85 07 __ STA WORK + 4 
2580 : a5 08 __ LDA WORK + 5 
2582 : e5 04 __ SBC WORK + 1 
2584 : 85 08 __ STA WORK + 5 
2586 : 38 __ __ SEC
2587 : 88 __ __ DEY
2588 : d0 cd __ BNE $2557 ; (divmod32 + 33)
258a : 26 1b __ ROL ACCU + 0 
258c : 26 1c __ ROL ACCU + 1 
258e : a4 02 __ LDY $02 
2590 : 60 __ __ RTS
2591 : a5 1d __ LDA ACCU + 2 
2593 : 05 1e __ ORA ACCU + 3 
2595 : d0 0c __ BNE $25a3 ; (divmod32 + 109)
2597 : 20 f5 23 JSR $23f5 ; (divmod + 0)
259a : a5 05 __ LDA WORK + 2 
259c : 85 07 __ STA WORK + 4 
259e : a5 06 __ LDA WORK + 3 
25a0 : 85 08 __ STA WORK + 5 
25a2 : 60 __ __ RTS
25a3 : a0 20 __ LDY #$20
25a5 : a5 04 __ LDA WORK + 1 
25a7 : d0 27 __ BNE $25d0 ; (divmod32 + 154)
25a9 : 18 __ __ CLC
25aa : 26 1b __ ROL ACCU + 0 
25ac : 26 1c __ ROL ACCU + 1 
25ae : 26 1d __ ROL ACCU + 2 
25b0 : 26 1e __ ROL ACCU + 3 
25b2 : 2a __ __ ROL
25b3 : 90 05 __ BCC $25ba ; (divmod32 + 132)
25b5 : e5 03 __ SBC WORK + 0 
25b7 : 38 __ __ SEC
25b8 : b0 06 __ BCS $25c0 ; (divmod32 + 138)
25ba : c5 03 __ CMP WORK + 0 
25bc : 90 02 __ BCC $25c0 ; (divmod32 + 138)
25be : e5 03 __ SBC WORK + 0 
25c0 : 88 __ __ DEY
25c1 : d0 e7 __ BNE $25aa ; (divmod32 + 116)
25c3 : 85 07 __ STA WORK + 4 
25c5 : 26 1b __ ROL ACCU + 0 
25c7 : 26 1c __ ROL ACCU + 1 
25c9 : 26 1d __ ROL ACCU + 2 
25cb : 26 1e __ ROL ACCU + 3 
25cd : a4 02 __ LDY $02 
25cf : 60 __ __ RTS
25d0 : a5 1e __ LDA ACCU + 3 
25d2 : d0 10 __ BNE $25e4 ; (divmod32 + 174)
25d4 : a6 1d __ LDX ACCU + 2 
25d6 : 86 1e __ STX ACCU + 3 
25d8 : a6 1c __ LDX ACCU + 1 
25da : 86 1d __ STX ACCU + 2 
25dc : a6 1b __ LDX ACCU + 0 
25de : 86 1c __ STX ACCU + 1 
25e0 : 85 1b __ STA ACCU + 0 
25e2 : a0 18 __ LDY #$18
25e4 : 18 __ __ CLC
25e5 : 26 1b __ ROL ACCU + 0 
25e7 : 26 1c __ ROL ACCU + 1 
25e9 : 26 1d __ ROL ACCU + 2 
25eb : 26 1e __ ROL ACCU + 3 
25ed : 26 07 __ ROL WORK + 4 
25ef : 26 08 __ ROL WORK + 5 
25f1 : 90 0c __ BCC $25ff ; (divmod32 + 201)
25f3 : a5 07 __ LDA WORK + 4 
25f5 : e5 03 __ SBC WORK + 0 
25f7 : aa __ __ TAX
25f8 : a5 08 __ LDA WORK + 5 
25fa : e5 04 __ SBC WORK + 1 
25fc : 38 __ __ SEC
25fd : b0 0c __ BCS $260b ; (divmod32 + 213)
25ff : 38 __ __ SEC
2600 : a5 07 __ LDA WORK + 4 
2602 : e5 03 __ SBC WORK + 0 
2604 : aa __ __ TAX
2605 : a5 08 __ LDA WORK + 5 
2607 : e5 04 __ SBC WORK + 1 
2609 : 90 04 __ BCC $260f ; (divmod32 + 217)
260b : 86 07 __ STX WORK + 4 
260d : 85 08 __ STA WORK + 5 
260f : 88 __ __ DEY
2610 : d0 d3 __ BNE $25e5 ; (divmod32 + 175)
2612 : 26 1b __ ROL ACCU + 0 
2614 : 26 1c __ ROL ACCU + 1 
2616 : 26 1d __ ROL ACCU + 2 
2618 : 26 1e __ ROL ACCU + 3 
261a : a4 02 __ LDY $02 
261c : 60 __ __ RTS
--------------------------------------------------------------------
spentry:
261d : __ __ __ BYT 00                                              : .
--------------------------------------------------------------------
start_x:
261e : __ __ __ BYT 0a 00 1c 00 0e 00 18 00                         : ........
--------------------------------------------------------------------
start_y:
2626 : __ __ __ BYT 06 00 07 00 10 00 0f 00                         : ........
--------------------------------------------------------------------
start_vx:
262e : __ __ __ BYT 01 00 ff ff 01 00 ff ff                         : ........
--------------------------------------------------------------------
start_vy:
2636 : __ __ __ BYT 01 00 01 00 ff ff ff ff                         : ........
--------------------------------------------------------------------
giocharmap:
263e : __ __ __ BYT 01                                              : .
--------------------------------------------------------------------
fround5:
263f : __ __ __ BYT 00 00 00 3f cd cc 4c 3d 0a d7 a3 3b 6f 12 03 3a : ...?..L=...;o..:
264f : __ __ __ BYT 17 b7 51 38 ac c5 a7 36 bd 37 06 35             : ..Q8...6.7.5
--------------------------------------------------------------------
grid:
265b : __ __ __ BSS	920
--------------------------------------------------------------------
flood_sp:
29f3 : __ __ __ BSS	2
--------------------------------------------------------------------
flood:
29f5 : __ __ __ BSS	920
--------------------------------------------------------------------
stack_x:
2d8d : __ __ __ BSS	920
--------------------------------------------------------------------
stack_y:
3125 : __ __ __ BSS	920
