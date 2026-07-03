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
080e : 8e fd 1d STX $1dfd ; (spentry + 0)
0811 : a2 23 __ LDX #$23
0813 : a0 f9 __ LDY #$f9
0815 : a9 00 __ LDA #$00
0817 : 85 19 __ STA IP + 0 
0819 : 86 1a __ STX IP + 1 
081b : e0 27 __ CPX #$27
081d : f0 0b __ BEQ $082a ; (startup + 41)
081f : 91 19 __ STA (IP + 0),y 
0821 : c8 __ __ INY
0822 : d0 fb __ BNE $081f ; (startup + 30)
0824 : e8 __ __ INX
0825 : d0 f2 __ BNE $0819 ; (startup + 24)
0827 : 91 19 __ STA (IP + 0),y 
0829 : c8 __ __ INY
082a : c0 f9 __ CPY #$f9
082c : d0 f9 __ BNE $0827 ; (startup + 38)
082e : a9 00 __ LDA #$00
0830 : a2 f7 __ LDX #$f7
0832 : d0 03 __ BNE $0837 ; (startup + 54)
0834 : 95 00 __ STA $00,x 
0836 : e8 __ __ INX
0837 : e0 f7 __ CPX #$f7
0839 : d0 f9 __ BNE $0834 ; (startup + 51)
083b : a9 92 __ LDA #$92
083d : 85 23 __ STA SP + 0 
083f : a9 9f __ LDA #$9f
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
;  97, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64Cprograms/joust.c"
.s1:
0880 : a2 0b __ LDX #$0b
0882 : b5 53 __ LDA T0 + 0,x 
0884 : 9d 94 9f STA $9f94,x ; (main@stack + 0)
0887 : ca __ __ DEX
0888 : 10 f8 __ BPL $0882 ; (main.s1 + 2)
.s4:
088a : a9 0c __ LDA #$0c
088c : 8d fc 23 STA $23fc ; (py + 1)
088f : 85 0e __ STA P1 
0891 : a9 00 __ LDA #$00
0893 : 8d 0f 24 STA $240f ; (enemy_flap_cooldown + 0)
0896 : 8d 10 24 STA $2410 ; (enemy_flap_cooldown + 1)
0899 : 8d 0e 24 STA $240e ; (enemy_alive + 1)
089c : 8d 0b 24 STA $240b ; (evy + 0)
089f : 8d 0c 24 STA $240c ; (evy + 1)
08a2 : 8d 09 24 STA $2409 ; (evx + 0)
08a5 : 8d 0a 24 STA $240a ; (evx + 1)
08a8 : 8d 07 24 STA $2407 ; (ey + 0)
08ab : 8d 05 24 STA $2405 ; (ex + 0)
08ae : 8d 03 24 STA $2403 ; (flap_cooldown + 0)
08b1 : 8d 04 24 STA $2404 ; (flap_cooldown + 1)
08b4 : 8d 02 24 STA $2402 ; (player_alive + 1)
08b7 : 8d ff 23 STA $23ff ; (vy + 0)
08ba : 8d 00 24 STA $2400 ; (vy + 1)
08bd : 8d fd 23 STA $23fd ; (vx + 0)
08c0 : 8d fe 23 STA $23fe ; (vx + 1)
08c3 : 8d fb 23 STA $23fb ; (py + 0)
08c6 : 8d f9 23 STA $23f9 ; (px + 0)
08c9 : a9 01 __ LDA #$01
08cb : 8d 0d 24 STA $240d ; (enemy_alive + 0)
08ce : 8d 01 24 STA $2401 ; (player_alive + 0)
08d1 : a9 0a __ LDA #$0a
08d3 : 85 0d __ STA P0 
08d5 : 8d fa 23 STA $23fa ; (px + 1)
08d8 : a9 06 __ LDA #$06
08da : 8d 08 24 STA $2408 ; (ey + 1)
08dd : a9 1e __ LDA #$1e
08df : 8d 06 24 STA $2406 ; (ex + 1)
08e2 : 20 8b 10 JSR $108b ; (clrscr.s4 + 0)
08e5 : 20 95 10 JSR $1095 ; (init_map.s4 + 0)
08e8 : a9 57 __ LDA #$57
08ea : 8d 0e 05 STA $050e 
08ed : a9 51 __ LDA #$51
08ef : 8d ea 05 STA $05ea 
08f2 : a9 02 __ LDA #$02
08f4 : 8d 0e d9 STA $d90e 
08f7 : a9 07 __ LDA #$07
08f9 : 8d ea d9 STA $d9ea 
08fc : 20 38 11 JSR $1138 ; (gotoxy.s4 + 0)
08ff : a9 00 __ LDA #$00
0901 : 8d fc 9f STA $9ffc ; (sstack + 8)
0904 : a9 1e __ LDA #$1e
0906 : 8d fd 9f STA $9ffd ; (sstack + 9)
0909 : 20 41 11 JSR $1141 ; (printf.s4 + 0)
.l5:
090c : a5 c5 __ LDA $c5 
090e : c9 3c __ CMP #$3c
0910 : f0 09 __ BEQ $091b ; (main.s7 + 0)
.s6:
0912 : ad 00 dc LDA $dc00 
0915 : 49 ff __ EOR #$ff
0917 : 29 10 __ AND #$10
0919 : f0 f1 __ BEQ $090c ; (main.l5 + 0)
.s7:
091b : a9 0a __ LDA #$0a
091d : 85 0d __ STA P0 
091f : a9 0c __ LDA #$0c
0921 : 85 0e __ STA P1 
0923 : 20 38 11 JSR $1138 ; (gotoxy.s4 + 0)
0926 : a9 17 __ LDA #$17
0928 : 8d fc 9f STA $9ffc ; (sstack + 8)
092b : a9 1e __ LDA #$1e
092d : 8d fd 9f STA $9ffd ; (sstack + 9)
0930 : 20 41 11 JSR $1141 ; (printf.s4 + 0)
.l8:
0933 : ad 0d 24 LDA $240d ; (enemy_alive + 0)
0936 : 85 53 __ STA T0 + 0 
0938 : ad 01 24 LDA $2401 ; (player_alive + 0)
093b : 0d 02 24 ORA $2402 ; (player_alive + 1)
093e : c9 01 __ CMP #$01
0940 : a9 00 __ LDA #$00
0942 : 6a __ __ ROR
0943 : 85 5d __ STA T6 + 0 
0945 : f0 50 __ BEQ $0997 ; (main.s9 + 0)
.s141:
0947 : ad fc 23 LDA $23fc ; (py + 1)
094a : 49 80 __ EOR #$80
094c : e9 7f __ SBC #$7f
094e : 85 55 __ STA T1 + 0 
0950 : e5 55 __ SBC T1 + 0 
0952 : 85 56 __ STA T1 + 1 
0954 : a5 55 __ LDA T1 + 0 
0956 : 0a __ __ ASL
0957 : 85 1b __ STA ACCU + 0 
0959 : a5 56 __ LDA T1 + 1 
095b : 2a __ __ ROL
095c : 06 1b __ ASL ACCU + 0 
095e : 2a __ __ ROL
095f : aa __ __ TAX
0960 : 18 __ __ CLC
0961 : a5 1b __ LDA ACCU + 0 
0963 : 65 55 __ ADC T1 + 0 
0965 : 85 55 __ STA T1 + 0 
0967 : 8a __ __ TXA
0968 : 65 56 __ ADC T1 + 1 
096a : 06 55 __ ASL T1 + 0 
096c : 2a __ __ ROL
096d : 06 55 __ ASL T1 + 0 
096f : 2a __ __ ROL
0970 : 06 55 __ ASL T1 + 0 
0972 : 2a __ __ ROL
0973 : 85 56 __ STA T1 + 1 
0975 : ad fa 23 LDA $23fa ; (px + 1)
0978 : 49 80 __ EOR #$80
097a : 38 __ __ SEC
097b : e9 80 __ SBC #$80
097d : 85 57 __ STA T2 + 0 
097f : e5 57 __ SBC T2 + 0 
0981 : aa __ __ TAX
0982 : 18 __ __ CLC
0983 : a5 57 __ LDA T2 + 0 
0985 : 65 55 __ ADC T1 + 0 
0987 : 85 55 __ STA T1 + 0 
0989 : 8a __ __ TXA
098a : 65 56 __ ADC T1 + 1 
098c : 18 __ __ CLC
098d : 69 04 __ ADC #$04
098f : 85 56 __ STA T1 + 1 
0991 : a9 20 __ LDA #$20
0993 : a0 00 __ LDY #$00
0995 : 91 55 __ STA (T1 + 0),y 
.s9:
0997 : a5 53 __ LDA T0 + 0 
0999 : 0d 0e 24 ORA $240e ; (enemy_alive + 1)
099c : c9 01 __ CMP #$01
099e : a9 00 __ LDA #$00
09a0 : 6a __ __ ROR
09a1 : 85 5e __ STA T7 + 0 
09a3 : f0 50 __ BEQ $09f5 ; (main.s10 + 0)
.s140:
09a5 : ad 08 24 LDA $2408 ; (ey + 1)
09a8 : 49 80 __ EOR #$80
09aa : e9 7f __ SBC #$7f
09ac : 85 53 __ STA T0 + 0 
09ae : e5 53 __ SBC T0 + 0 
09b0 : 85 54 __ STA T0 + 1 
09b2 : a5 53 __ LDA T0 + 0 
09b4 : 0a __ __ ASL
09b5 : 85 1b __ STA ACCU + 0 
09b7 : a5 54 __ LDA T0 + 1 
09b9 : 2a __ __ ROL
09ba : 06 1b __ ASL ACCU + 0 
09bc : 2a __ __ ROL
09bd : aa __ __ TAX
09be : 18 __ __ CLC
09bf : a5 1b __ LDA ACCU + 0 
09c1 : 65 53 __ ADC T0 + 0 
09c3 : 85 53 __ STA T0 + 0 
09c5 : 8a __ __ TXA
09c6 : 65 54 __ ADC T0 + 1 
09c8 : 06 53 __ ASL T0 + 0 
09ca : 2a __ __ ROL
09cb : 06 53 __ ASL T0 + 0 
09cd : 2a __ __ ROL
09ce : 06 53 __ ASL T0 + 0 
09d0 : 2a __ __ ROL
09d1 : 85 54 __ STA T0 + 1 
09d3 : ad 06 24 LDA $2406 ; (ex + 1)
09d6 : 49 80 __ EOR #$80
09d8 : 38 __ __ SEC
09d9 : e9 80 __ SBC #$80
09db : 85 55 __ STA T1 + 0 
09dd : e5 55 __ SBC T1 + 0 
09df : aa __ __ TAX
09e0 : 18 __ __ CLC
09e1 : a5 55 __ LDA T1 + 0 
09e3 : 65 53 __ ADC T0 + 0 
09e5 : 85 53 __ STA T0 + 0 
09e7 : 8a __ __ TXA
09e8 : 65 54 __ ADC T0 + 1 
09ea : 18 __ __ CLC
09eb : 69 04 __ ADC #$04
09ed : 85 54 __ STA T0 + 1 
09ef : a9 20 __ LDA #$20
09f1 : a0 00 __ LDY #$00
09f3 : 91 53 __ STA (T0 + 0),y 
.s10:
09f5 : a6 c5 __ LDX $c5 
09f7 : e0 3e __ CPX #$3e
09f9 : d0 03 __ BNE $09fe ; (main.s11 + 0)
09fb : 4c 63 0d JMP $0d63 ; (main.s3 + 0)
.s11:
09fe : ad 00 dc LDA $dc00 
0a01 : 49 1f __ EOR #$1f
0a03 : 29 1f __ AND #$1f
0a05 : a8 __ __ TAY
0a06 : ad 04 24 LDA $2404 ; (flap_cooldown + 1)
0a09 : 30 13 __ BMI $0a1e ; (main.s12 + 0)
.s139:
0a0b : 0d 03 24 ORA $2403 ; (flap_cooldown + 0)
0a0e : f0 0e __ BEQ $0a1e ; (main.s12 + 0)
.s138:
0a10 : ad 03 24 LDA $2403 ; (flap_cooldown + 0)
0a13 : 18 __ __ CLC
0a14 : 69 ff __ ADC #$ff
0a16 : 8d 03 24 STA $2403 ; (flap_cooldown + 0)
0a19 : b0 03 __ BCS $0a1e ; (main.s12 + 0)
.s148:
0a1b : ce 04 24 DEC $2404 ; (flap_cooldown + 1)
.s12:
0a1e : e0 3c __ CPX #$3c
0a20 : f0 09 __ BEQ $0a2b ; (main.s136 + 0)
.s13:
0a22 : 98 __ __ TYA
0a23 : 29 10 __ AND #$10
0a25 : d0 04 __ BNE $0a2b ; (main.s136 + 0)
.s14:
0a27 : 98 __ __ TYA
0a28 : 4a __ __ LSR
0a29 : 90 20 __ BCC $0a4b ; (main.s15 + 0)
.s136:
0a2b : ad 03 24 LDA $2403 ; (flap_cooldown + 0)
0a2e : 0d 04 24 ORA $2404 ; (flap_cooldown + 1)
0a31 : d0 18 __ BNE $0a4b ; (main.s15 + 0)
.s137:
0a33 : a9 14 __ LDA #$14
0a35 : 8d 03 24 STA $2403 ; (flap_cooldown + 0)
0a38 : a9 00 __ LDA #$00
0a3a : 8d 04 24 STA $2404 ; (flap_cooldown + 1)
0a3d : ad ff 23 LDA $23ff ; (vy + 0)
0a40 : 38 __ __ SEC
0a41 : e9 b4 __ SBC #$b4
0a43 : 8d ff 23 STA $23ff ; (vy + 0)
0a46 : b0 03 __ BCS $0a4b ; (main.s15 + 0)
.s149:
0a48 : ce 00 24 DEC $2400 ; (vy + 1)
.s15:
0a4b : e0 0a __ CPX #$0a
0a4d : f0 05 __ BEQ $0a54 ; (main.s135 + 0)
.s16:
0a4f : 98 __ __ TYA
0a50 : 29 04 __ AND #$04
0a52 : f0 0e __ BEQ $0a62 ; (main.s17 + 0)
.s135:
0a54 : ad fd 23 LDA $23fd ; (vx + 0)
0a57 : 38 __ __ SEC
0a58 : e9 28 __ SBC #$28
0a5a : 8d fd 23 STA $23fd ; (vx + 0)
0a5d : b0 03 __ BCS $0a62 ; (main.s17 + 0)
.s150:
0a5f : ce fe 23 DEC $23fe ; (vx + 1)
.s17:
0a62 : e0 12 __ CPX #$12
0a64 : f0 05 __ BEQ $0a6b ; (main.s134 + 0)
.s18:
0a66 : 98 __ __ TYA
0a67 : 29 08 __ AND #$08
0a69 : f0 0e __ BEQ $0a79 ; (main.s19 + 0)
.s134:
0a6b : ad fd 23 LDA $23fd ; (vx + 0)
0a6e : 18 __ __ CLC
0a6f : 69 28 __ ADC #$28
0a71 : 8d fd 23 STA $23fd ; (vx + 0)
0a74 : 90 03 __ BCC $0a79 ; (main.s19 + 0)
.s151:
0a76 : ee fe 23 INC $23fe ; (vx + 1)
.s19:
0a79 : ad ff 23 LDA $23ff ; (vy + 0)
0a7c : aa __ __ TAX
0a7d : 18 __ __ CLC
0a7e : 69 08 __ ADC #$08
0a80 : 8d ff 23 STA $23ff ; (vy + 0)
0a83 : ad 00 24 LDA $2400 ; (vy + 1)
0a86 : a8 __ __ TAY
0a87 : 69 00 __ ADC #$00
0a89 : 8d 00 24 STA $2400 ; (vy + 1)
0a8c : ad fd 23 LDA $23fd ; (vx + 0)
0a8f : 85 55 __ STA T1 + 0 
0a91 : ad fe 23 LDA $23fe ; (vx + 1)
0a94 : 85 56 __ STA T1 + 1 
0a96 : 30 07 __ BMI $0a9f ; (main.s20 + 0)
.s133:
0a98 : 05 55 __ ORA T1 + 0 
0a9a : f0 03 __ BEQ $0a9f ; (main.s20 + 0)
0a9c : 4c 74 10 JMP $1074 ; (main.s132 + 0)
.s20:
0a9f : 24 56 __ BIT T1 + 1 
0aa1 : 10 27 __ BPL $0aca ; (main.s21 + 0)
.s128:
0aa3 : 18 __ __ CLC
0aa4 : a5 55 __ LDA T1 + 0 
0aa6 : 69 02 __ ADC #$02
0aa8 : 8d fd 23 STA $23fd ; (vx + 0)
0aab : a5 56 __ LDA T1 + 1 
0aad : 69 00 __ ADC #$00
0aaf : 8d fe 23 STA $23fe ; (vx + 1)
0ab2 : a5 56 __ LDA T1 + 1 
0ab4 : 49 80 __ EOR #$80
0ab6 : c9 7f __ CMP #$7f
0ab8 : d0 04 __ BNE $0abe ; (main.s131 + 0)
.s130:
0aba : a5 55 __ LDA T1 + 0 
0abc : c9 ff __ CMP #$ff
.s131:
0abe : 90 0a __ BCC $0aca ; (main.s21 + 0)
.s129:
0ac0 : a9 00 __ LDA #$00
0ac2 : 8d fd 23 STA $23fd ; (vx + 0)
0ac5 : 8d fe 23 STA $23fe ; (vx + 1)
0ac8 : f0 1b __ BEQ $0ae5 ; (main.s22 + 0)
.s21:
0aca : ad fe 23 LDA $23fe ; (vx + 1)
0acd : 30 16 __ BMI $0ae5 ; (main.s22 + 0)
.s127:
0acf : d0 07 __ BNE $0ad8 ; (main.s125 + 0)
.s126:
0ad1 : ad fd 23 LDA $23fd ; (vx + 0)
0ad4 : c9 79 __ CMP #$79
0ad6 : 90 0d __ BCC $0ae5 ; (main.s22 + 0)
.s125:
0ad8 : a9 78 __ LDA #$78
0ada : 8d fd 23 STA $23fd ; (vx + 0)
0add : a9 00 __ LDA #$00
.s143:
0adf : 8d fe 23 STA $23fe ; (vx + 1)
0ae2 : 4c ff 0a JMP $0aff ; (main.s23 + 0)
.s22:
0ae5 : ad fe 23 LDA $23fe ; (vx + 1)
0ae8 : 49 80 __ EOR #$80
0aea : c9 7f __ CMP #$7f
0aec : d0 05 __ BNE $0af3 ; (main.s124 + 0)
.s123:
0aee : ad fd 23 LDA $23fd ; (vx + 0)
0af1 : c9 88 __ CMP #$88
.s124:
0af3 : b0 0a __ BCS $0aff ; (main.s23 + 0)
.s122:
0af5 : a9 88 __ LDA #$88
0af7 : 8d fd 23 STA $23fd ; (vx + 0)
0afa : a9 ff __ LDA #$ff
0afc : 8d fe 23 STA $23fe ; (vx + 1)
.s23:
0aff : 98 __ __ TYA
0b00 : 30 13 __ BMI $0b15 ; (main.s24 + 0)
.s121:
0b02 : d0 04 __ BNE $0b08 ; (main.s119 + 0)
.s120:
0b04 : e0 f3 __ CPX #$f3
0b06 : 90 0d __ BCC $0b15 ; (main.s24 + 0)
.s119:
0b08 : a9 fa __ LDA #$fa
0b0a : 8d ff 23 STA $23ff ; (vy + 0)
0b0d : a9 00 __ LDA #$00
.s144:
0b0f : 8d 00 24 STA $2400 ; (vy + 1)
0b12 : 4c 29 0b JMP $0b29 ; (main.s25 + 0)
.s24:
0b15 : 49 80 __ EOR #$80
0b17 : c9 7e __ CMP #$7e
0b19 : d0 02 __ BNE $0b1d ; (main.s118 + 0)
.s117:
0b1b : e0 fe __ CPX #$fe
.s118:
0b1d : b0 0a __ BCS $0b29 ; (main.s25 + 0)
.s116:
0b1f : a9 06 __ LDA #$06
0b21 : 8d ff 23 STA $23ff ; (vy + 0)
0b24 : a9 ff __ LDA #$ff
0b26 : 8d 00 24 STA $2400 ; (vy + 1)
.s25:
0b29 : ad fd 23 LDA $23fd ; (vx + 0)
0b2c : 85 55 __ STA T1 + 0 
0b2e : 18 __ __ CLC
0b2f : 6d f9 23 ADC $23f9 ; (px + 0)
0b32 : 8d f9 23 STA $23f9 ; (px + 0)
0b35 : ad fe 23 LDA $23fe ; (vx + 1)
0b38 : 85 56 __ STA T1 + 1 
0b3a : 6d fa 23 ADC $23fa ; (px + 1)
0b3d : 8d fa 23 STA $23fa ; (px + 1)
0b40 : 10 0d __ BPL $0b4f ; (main.s26 + 0)
.s115:
0b42 : a9 00 __ LDA #$00
0b44 : 8d f9 23 STA $23f9 ; (px + 0)
0b47 : a9 27 __ LDA #$27
.s145:
0b49 : 8d fa 23 STA $23fa ; (px + 1)
0b4c : 4c 5b 0b JMP $0b5b ; (main.s27 + 0)
.s26:
0b4f : c9 28 __ CMP #$28
0b51 : 90 08 __ BCC $0b5b ; (main.s27 + 0)
.s114:
0b53 : a9 00 __ LDA #$00
0b55 : 8d f9 23 STA $23f9 ; (px + 0)
0b58 : 8d fa 23 STA $23fa ; (px + 1)
.s27:
0b5b : ad f9 23 LDA $23f9 ; (px + 0)
0b5e : 85 0d __ STA P0 
0b60 : ad fa 23 LDA $23fa ; (px + 1)
0b63 : 85 0e __ STA P1 
0b65 : ad fb 23 LDA $23fb ; (py + 0)
0b68 : 85 0f __ STA P2 
0b6a : ad fc 23 LDA $23fc ; (py + 1)
0b6d : 85 10 __ STA P3 
0b6f : 20 2e 1e JSR $1e2e ; (get_map.s4 + 0)
0b72 : c9 20 __ CMP #$20
0b74 : f0 17 __ BEQ $0b8d ; (main.s28 + 0)
.s113:
0b76 : a9 00 __ LDA #$00
0b78 : 8d fd 23 STA $23fd ; (vx + 0)
0b7b : 8d fe 23 STA $23fe ; (vx + 1)
0b7e : a5 0d __ LDA P0 
0b80 : 38 __ __ SEC
0b81 : e5 55 __ SBC T1 + 0 
0b83 : 8d f9 23 STA $23f9 ; (px + 0)
0b86 : a5 0e __ LDA P1 
0b88 : e5 56 __ SBC T1 + 1 
0b8a : 8d fa 23 STA $23fa ; (px + 1)
.s28:
0b8d : ad ff 23 LDA $23ff ; (vy + 0)
0b90 : 18 __ __ CLC
0b91 : 65 0f __ ADC P2 
0b93 : 8d fb 23 STA $23fb ; (py + 0)
0b96 : ad 00 24 LDA $2400 ; (vy + 1)
0b99 : 65 10 __ ADC P3 
0b9b : 10 0b __ BPL $0ba8 ; (main.s29 + 0)
.s112:
0b9d : a9 00 __ LDA #$00
0b9f : 8d ff 23 STA $23ff ; (vy + 0)
0ba2 : 8d 00 24 STA $2400 ; (vy + 1)
0ba5 : 8d fb 23 STA $23fb ; (py + 0)
.s29:
0ba8 : 8d fc 23 STA $23fc ; (py + 1)
0bab : ad f9 23 LDA $23f9 ; (px + 0)
0bae : 85 5b __ STA T5 + 0 
0bb0 : 85 0d __ STA P0 
0bb2 : ad fa 23 LDA $23fa ; (px + 1)
0bb5 : 85 5c __ STA T5 + 1 
0bb7 : 85 0e __ STA P1 
0bb9 : ad fb 23 LDA $23fb ; (py + 0)
0bbc : 85 0f __ STA P2 
0bbe : ad fc 23 LDA $23fc ; (py + 1)
0bc1 : 85 10 __ STA P3 
0bc3 : 20 2e 1e JSR $1e2e ; (get_map.s4 + 0)
0bc6 : c9 20 __ CMP #$20
0bc8 : f0 21 __ BEQ $0beb ; (main.s30 + 0)
.s111:
0bca : ad ff 23 LDA $23ff ; (vy + 0)
0bcd : 85 53 __ STA T0 + 0 
0bcf : ad 00 24 LDA $2400 ; (vy + 1)
0bd2 : 85 54 __ STA T0 + 1 
0bd4 : a9 00 __ LDA #$00
0bd6 : 8d ff 23 STA $23ff ; (vy + 0)
0bd9 : 8d 00 24 STA $2400 ; (vy + 1)
0bdc : a5 0f __ LDA P2 
0bde : 38 __ __ SEC
0bdf : e5 53 __ SBC T0 + 0 
0be1 : 8d fb 23 STA $23fb ; (py + 0)
0be4 : a5 10 __ LDA P3 
0be6 : e5 54 __ SBC T0 + 1 
0be8 : 8d fc 23 STA $23fc ; (py + 1)
.s30:
0beb : 24 5e __ BIT T7 + 0 
0bed : 10 03 __ BPL $0bf2 ; (main.s31 + 0)
0bef : 4c 5e 0e JMP $0e5e ; (main.s63 + 0)
.s31:
0bf2 : 24 5d __ BIT T6 + 0 
0bf4 : 10 03 __ BPL $0bf9 ; (main.s32 + 0)
0bf6 : 4c 74 0d JMP $0d74 ; (main.s41 + 0)
.s32:
0bf9 : 24 5e __ BIT T7 + 0 
0bfb : 30 03 __ BMI $0c00 ; (main.s39 + 0)
0bfd : 4c c0 0c JMP $0cc0 ; (main.s33 + 0)
.s39:
0c00 : ad 08 24 LDA $2408 ; (ey + 1)
0c03 : 49 80 __ EOR #$80
0c05 : 38 __ __ SEC
0c06 : e9 80 __ SBC #$80
0c08 : 85 53 __ STA T0 + 0 
0c0a : e5 53 __ SBC T0 + 0 
0c0c : 85 54 __ STA T0 + 1 
0c0e : a5 53 __ LDA T0 + 0 
0c10 : 0a __ __ ASL
0c11 : 85 1b __ STA ACCU + 0 
0c13 : a5 54 __ LDA T0 + 1 
0c15 : 2a __ __ ROL
0c16 : 06 1b __ ASL ACCU + 0 
0c18 : 2a __ __ ROL
0c19 : aa __ __ TAX
0c1a : 18 __ __ CLC
0c1b : a5 1b __ LDA ACCU + 0 
0c1d : 65 53 __ ADC T0 + 0 
0c1f : 85 53 __ STA T0 + 0 
0c21 : 8a __ __ TXA
0c22 : 65 54 __ ADC T0 + 1 
0c24 : 06 53 __ ASL T0 + 0 
0c26 : 2a __ __ ROL
0c27 : 06 53 __ ASL T0 + 0 
0c29 : 2a __ __ ROL
0c2a : 06 53 __ ASL T0 + 0 
0c2c : 2a __ __ ROL
0c2d : 85 54 __ STA T0 + 1 
0c2f : ad 06 24 LDA $2406 ; (ex + 1)
0c32 : 49 80 __ EOR #$80
0c34 : 38 __ __ SEC
0c35 : e9 80 __ SBC #$80
0c37 : 85 55 __ STA T1 + 0 
0c39 : e5 55 __ SBC T1 + 0 
0c3b : aa __ __ TAX
0c3c : 18 __ __ CLC
0c3d : a5 55 __ LDA T1 + 0 
0c3f : 65 53 __ ADC T0 + 0 
0c41 : 85 53 __ STA T0 + 0 
0c43 : 8a __ __ TXA
0c44 : 65 54 __ ADC T0 + 1 
0c46 : 18 __ __ CLC
0c47 : 69 04 __ ADC #$04
0c49 : 85 54 __ STA T0 + 1 
0c4b : a9 57 __ LDA #$57
0c4d : a0 00 __ LDY #$00
0c4f : 91 53 __ STA (T0 + 0),y 
0c51 : 18 __ __ CLC
0c52 : a5 54 __ LDA T0 + 1 
0c54 : 69 d4 __ ADC #$d4
0c56 : 85 54 __ STA T0 + 1 
0c58 : a9 02 __ LDA #$02
0c5a : 91 53 __ STA (T0 + 0),y 
0c5c : ad 01 24 LDA $2401 ; (player_alive + 0)
0c5f : 0d 02 24 ORA $2402 ; (player_alive + 1)
0c62 : f0 5c __ BEQ $0cc0 ; (main.s33 + 0)
.s40:
0c64 : ad fc 23 LDA $23fc ; (py + 1)
0c67 : 49 80 __ EOR #$80
0c69 : 38 __ __ SEC
0c6a : e9 80 __ SBC #$80
0c6c : 85 53 __ STA T0 + 0 
0c6e : e5 53 __ SBC T0 + 0 
0c70 : 85 54 __ STA T0 + 1 
0c72 : a5 53 __ LDA T0 + 0 
0c74 : 0a __ __ ASL
0c75 : 85 1b __ STA ACCU + 0 
0c77 : a5 54 __ LDA T0 + 1 
0c79 : 2a __ __ ROL
0c7a : 06 1b __ ASL ACCU + 0 
0c7c : 2a __ __ ROL
0c7d : aa __ __ TAX
0c7e : 18 __ __ CLC
0c7f : a5 1b __ LDA ACCU + 0 
0c81 : 65 53 __ ADC T0 + 0 
0c83 : 85 53 __ STA T0 + 0 
0c85 : 8a __ __ TXA
0c86 : 65 54 __ ADC T0 + 1 
0c88 : 06 53 __ ASL T0 + 0 
0c8a : 2a __ __ ROL
0c8b : 06 53 __ ASL T0 + 0 
0c8d : 2a __ __ ROL
0c8e : 06 53 __ ASL T0 + 0 
0c90 : 2a __ __ ROL
0c91 : 85 54 __ STA T0 + 1 
0c93 : ad fa 23 LDA $23fa ; (px + 1)
0c96 : 49 80 __ EOR #$80
0c98 : 38 __ __ SEC
0c99 : e9 80 __ SBC #$80
0c9b : 85 55 __ STA T1 + 0 
0c9d : e5 55 __ SBC T1 + 0 
0c9f : aa __ __ TAX
0ca0 : 18 __ __ CLC
0ca1 : a5 55 __ LDA T1 + 0 
0ca3 : 65 53 __ ADC T0 + 0 
0ca5 : 85 53 __ STA T0 + 0 
0ca7 : 8a __ __ TXA
0ca8 : 65 54 __ ADC T0 + 1 
0caa : 18 __ __ CLC
0cab : 69 04 __ ADC #$04
0cad : 85 54 __ STA T0 + 1 
0caf : a9 51 __ LDA #$51
0cb1 : a0 00 __ LDY #$00
0cb3 : 91 53 __ STA (T0 + 0),y 
0cb5 : 18 __ __ CLC
0cb6 : a5 54 __ LDA T0 + 1 
0cb8 : 69 d4 __ ADC #$d4
0cba : 85 54 __ STA T0 + 1 
0cbc : a9 07 __ LDA #$07
0cbe : d0 4f __ BNE $0d0f ; (main.s34 + 0)
.s33:
0cc0 : ad fc 23 LDA $23fc ; (py + 1)
0cc3 : 49 80 __ EOR #$80
0cc5 : 38 __ __ SEC
0cc6 : e9 80 __ SBC #$80
0cc8 : 85 53 __ STA T0 + 0 
0cca : e5 53 __ SBC T0 + 0 
0ccc : 85 54 __ STA T0 + 1 
0cce : a5 53 __ LDA T0 + 0 
0cd0 : 0a __ __ ASL
0cd1 : 85 1b __ STA ACCU + 0 
0cd3 : a5 54 __ LDA T0 + 1 
0cd5 : 2a __ __ ROL
0cd6 : 06 1b __ ASL ACCU + 0 
0cd8 : 2a __ __ ROL
0cd9 : aa __ __ TAX
0cda : 18 __ __ CLC
0cdb : a5 1b __ LDA ACCU + 0 
0cdd : 65 53 __ ADC T0 + 0 
0cdf : 85 53 __ STA T0 + 0 
0ce1 : 8a __ __ TXA
0ce2 : 65 54 __ ADC T0 + 1 
0ce4 : 06 53 __ ASL T0 + 0 
0ce6 : 2a __ __ ROL
0ce7 : 06 53 __ ASL T0 + 0 
0ce9 : 2a __ __ ROL
0cea : 06 53 __ ASL T0 + 0 
0cec : 2a __ __ ROL
0ced : 85 54 __ STA T0 + 1 
0cef : ad fa 23 LDA $23fa ; (px + 1)
0cf2 : 49 80 __ EOR #$80
0cf4 : 38 __ __ SEC
0cf5 : e9 80 __ SBC #$80
0cf7 : 85 55 __ STA T1 + 0 
0cf9 : e5 55 __ SBC T1 + 0 
0cfb : aa __ __ TAX
0cfc : 18 __ __ CLC
0cfd : a5 55 __ LDA T1 + 0 
0cff : 65 53 __ ADC T0 + 0 
0d01 : 85 53 __ STA T0 + 0 
0d03 : 8a __ __ TXA
0d04 : 65 54 __ ADC T0 + 1 
0d06 : 18 __ __ CLC
0d07 : 69 04 __ ADC #$04
0d09 : 85 54 __ STA T0 + 1 
0d0b : a9 74 __ LDA #$74
0d0d : a0 00 __ LDY #$00
.s34:
0d0f : 84 0e __ STY P1 
0d11 : 91 53 __ STA (T0 + 0),y 
0d13 : a9 02 __ LDA #$02
0d15 : 85 0d __ STA P0 
0d17 : 20 96 1e JSR $1e96 ; (wait_frames.s4 + 0)
0d1a : ad 01 24 LDA $2401 ; (player_alive + 0)
0d1d : 85 55 __ STA T1 + 0 
0d1f : 0d 02 24 ORA $2402 ; (player_alive + 1)
0d22 : f0 0b __ BEQ $0d2f ; (main.s35 + 0)
.s38:
0d24 : ad 0d 24 LDA $240d ; (enemy_alive + 0)
0d27 : 0d 0e 24 ORA $240e ; (enemy_alive + 1)
0d2a : f0 03 __ BEQ $0d2f ; (main.s35 + 0)
0d2c : 4c 33 09 JMP $0933 ; (main.l8 + 0)
.s35:
0d2f : a9 0f __ LDA #$0f
0d31 : 85 0d __ STA P0 
0d33 : a9 0c __ LDA #$0c
0d35 : 85 0e __ STA P1 
0d37 : 20 38 11 JSR $1138 ; (gotoxy.s4 + 0)
0d3a : a5 55 __ LDA T1 + 0 
0d3c : 0d 02 24 ORA $2402 ; (player_alive + 1)
0d3f : d0 0a __ BNE $0d4b ; (main.s37 + 0)
.s36:
0d41 : a9 ba __ LDA #$ba
0d43 : 8d fc 9f STA $9ffc ; (sstack + 8)
0d46 : a9 1e __ LDA #$1e
0d48 : 4c 52 0d JMP $0d52 ; (main.s142 + 0)
.s37:
0d4b : a9 c6 __ LDA #$c6
0d4d : 8d fc 9f STA $9ffc ; (sstack + 8)
0d50 : a9 1e __ LDA #$1e
.s142:
0d52 : 8d fd 9f STA $9ffd ; (sstack + 9)
0d55 : 20 41 11 JSR $1141 ; (printf.s4 + 0)
0d58 : a9 00 __ LDA #$00
0d5a : 85 0e __ STA P1 
0d5c : a9 5a __ LDA #$5a
0d5e : 85 0d __ STA P0 
0d60 : 20 96 1e JSR $1e96 ; (wait_frames.s4 + 0)
.s3:
0d63 : a9 00 __ LDA #$00
0d65 : 85 1b __ STA ACCU + 0 
0d67 : 85 1c __ STA ACCU + 1 
0d69 : a2 0b __ LDX #$0b
0d6b : bd 94 9f LDA $9f94,x ; (main@stack + 0)
0d6e : 95 53 __ STA T0 + 0,x 
0d70 : ca __ __ DEX
0d71 : 10 f8 __ BPL $0d6b ; (main.s3 + 8)
0d73 : 60 __ __ RTS
.s41:
0d74 : 24 5e __ BIT T7 + 0 
0d76 : 30 03 __ BMI $0d7b ; (main.s42 + 0)
0d78 : 4c 64 0c JMP $0c64 ; (main.s40 + 0)
.s42:
0d7b : a5 5c __ LDA T5 + 1 
0d7d : cd 06 24 CMP $2406 ; (ex + 1)
0d80 : f0 03 __ BEQ $0d85 ; (main.s43 + 0)
0d82 : 4c 00 0c JMP $0c00 ; (main.s39 + 0)
.s43:
0d85 : ad fc 23 LDA $23fc ; (py + 1)
0d88 : cd 08 24 CMP $2408 ; (ey + 1)
0d8b : d0 f5 __ BNE $0d82 ; (main.s42 + 7)
.s44:
0d8d : ad fb 23 LDA $23fb ; (py + 0)
0d90 : ed 07 24 SBC $2407 ; (ey + 0)
0d93 : 85 57 __ STA T2 + 0 
0d95 : ad fc 23 LDA $23fc ; (py + 1)
0d98 : ed 08 24 SBC $2408 ; (ey + 1)
0d9b : 10 0f __ BPL $0dac ; (main.s62 + 0)
.s60:
0d9d : 85 58 __ STA T2 + 1 
0d9f : 38 __ __ SEC
0da0 : a9 00 __ LDA #$00
0da2 : e5 57 __ SBC T2 + 0 
0da4 : 85 57 __ STA T2 + 0 
0da6 : a9 00 __ LDA #$00
0da8 : e5 58 __ SBC T2 + 1 
0daa : 30 35 __ BMI $0de1 ; (main.s52 + 0)
.s62:
0dac : d0 04 __ BNE $0db2 ; (main.s45 + 0)
.s61:
0dae : 24 57 __ BIT T2 + 0 
0db0 : 10 2f __ BPL $0de1 ; (main.s52 + 0)
.s45:
0db2 : ad fc 23 LDA $23fc ; (py + 1)
0db5 : cd 08 24 CMP $2408 ; (ey + 1)
0db8 : d0 0a __ BNE $0dc4 ; (main.s51 + 0)
.s48:
0dba : ad fb 23 LDA $23fb ; (py + 0)
0dbd : cd 07 24 CMP $2407 ; (ey + 0)
.s49:
0dc0 : 90 09 __ BCC $0dcb ; (main.s47 + 0)
0dc2 : b0 12 __ BCS $0dd6 ; (main.s46 + 0)
.s51:
0dc4 : 4d 08 24 EOR $2408 ; (ey + 1)
0dc7 : 10 f7 __ BPL $0dc0 ; (main.s49 + 0)
.s50:
0dc9 : 90 0b __ BCC $0dd6 ; (main.s46 + 0)
.s47:
0dcb : a9 00 __ LDA #$00
0dcd : 8d 0d 24 STA $240d ; (enemy_alive + 0)
0dd0 : 8d 0e 24 STA $240e ; (enemy_alive + 1)
0dd3 : 4c 64 0c JMP $0c64 ; (main.s40 + 0)
.s46:
0dd6 : a9 00 __ LDA #$00
0dd8 : 8d 01 24 STA $2401 ; (player_alive + 0)
0ddb : 8d 02 24 STA $2402 ; (player_alive + 1)
0dde : 4c 00 0c JMP $0c00 ; (main.s39 + 0)
.s52:
0de1 : 38 __ __ SEC
0de2 : a9 00 __ LDA #$00
0de4 : ed fd 23 SBC $23fd ; (vx + 0)
0de7 : 8d fd 23 STA $23fd ; (vx + 0)
0dea : a9 00 __ LDA #$00
0dec : ed fe 23 SBC $23fe ; (vx + 1)
0def : 8d fe 23 STA $23fe ; (vx + 1)
0df2 : 38 __ __ SEC
0df3 : a9 00 __ LDA #$00
0df5 : ed 09 24 SBC $2409 ; (evx + 0)
0df8 : 8d 09 24 STA $2409 ; (evx + 0)
0dfb : a9 00 __ LDA #$00
0dfd : ed 0a 24 SBC $240a ; (evx + 1)
0e00 : 8d 0a 24 STA $240a ; (evx + 1)
0e03 : a5 5c __ LDA T5 + 1 
0e05 : cd 06 24 CMP $2406 ; (ex + 1)
0e08 : d0 09 __ BNE $0e13 ; (main.s59 + 0)
.s56:
0e0a : a5 5b __ LDA T5 + 0 
0e0c : cd 05 24 CMP $2405 ; (ex + 0)
.s57:
0e0f : 90 09 __ BCC $0e1a ; (main.s55 + 0)
0e11 : b0 22 __ BCS $0e35 ; (main.s53 + 0)
.s59:
0e13 : 4d 06 24 EOR $2406 ; (ex + 1)
0e16 : 10 f7 __ BPL $0e0f ; (main.s57 + 0)
.s58:
0e18 : 90 1b __ BCC $0e35 ; (main.s53 + 0)
.s55:
0e1a : 38 __ __ SEC
0e1b : a5 5b __ LDA T5 + 0 
0e1d : e9 80 __ SBC #$80
0e1f : aa __ __ TAX
0e20 : a5 5c __ LDA T5 + 1 
0e22 : e9 00 __ SBC #$00
0e24 : a8 __ __ TAY
0e25 : ad 05 24 LDA $2405 ; (ex + 0)
0e28 : 18 __ __ CLC
0e29 : 69 80 __ ADC #$80
0e2b : 85 53 __ STA T0 + 0 
0e2d : ad 06 24 LDA $2406 ; (ex + 1)
0e30 : 69 00 __ ADC #$00
0e32 : 4c 4d 0e JMP $0e4d ; (main.s54 + 0)
.s53:
0e35 : 18 __ __ CLC
0e36 : a5 5b __ LDA T5 + 0 
0e38 : 69 80 __ ADC #$80
0e3a : aa __ __ TAX
0e3b : a4 5c __ LDY T5 + 1 
0e3d : 90 01 __ BCC $0e40 ; (main.s157 + 0)
.s156:
0e3f : c8 __ __ INY
.s157:
0e40 : ad 05 24 LDA $2405 ; (ex + 0)
0e43 : 38 __ __ SEC
0e44 : e9 80 __ SBC #$80
0e46 : 85 53 __ STA T0 + 0 
0e48 : ad 06 24 LDA $2406 ; (ex + 1)
0e4b : e9 00 __ SBC #$00
.s54:
0e4d : 8e f9 23 STX $23f9 ; (px + 0)
0e50 : 8c fa 23 STY $23fa ; (px + 1)
0e53 : 8d 06 24 STA $2406 ; (ex + 1)
0e56 : a5 53 __ LDA T0 + 0 
0e58 : 8d 05 24 STA $2405 ; (ex + 0)
0e5b : 4c 00 0c JMP $0c00 ; (main.s39 + 0)
.s63:
0e5e : ad 0b 24 LDA $240b ; (evy + 0)
0e61 : 18 __ __ CLC
0e62 : 69 08 __ ADC #$08
0e64 : 85 57 __ STA T2 + 0 
0e66 : 8d 0b 24 STA $240b ; (evy + 0)
0e69 : ad 0c 24 LDA $240c ; (evy + 1)
0e6c : 69 00 __ ADC #$00
0e6e : 85 58 __ STA T2 + 1 
0e70 : 8d 0c 24 STA $240c ; (evy + 1)
0e73 : ad 07 24 LDA $2407 ; (ey + 0)
0e76 : 85 59 __ STA T3 + 0 
0e78 : ad 08 24 LDA $2408 ; (ey + 1)
0e7b : 85 5a __ STA T3 + 1 
0e7d : ad 10 24 LDA $2410 ; (enemy_flap_cooldown + 1)
0e80 : 30 13 __ BMI $0e95 ; (main.s64 + 0)
.s110:
0e82 : 0d 0f 24 ORA $240f ; (enemy_flap_cooldown + 0)
0e85 : f0 0e __ BEQ $0e95 ; (main.s64 + 0)
.s109:
0e87 : ad 0f 24 LDA $240f ; (enemy_flap_cooldown + 0)
0e8a : 18 __ __ CLC
0e8b : 69 ff __ ADC #$ff
0e8d : 8d 0f 24 STA $240f ; (enemy_flap_cooldown + 0)
0e90 : b0 03 __ BCS $0e95 ; (main.s64 + 0)
.s152:
0e92 : ce 10 24 DEC $2410 ; (enemy_flap_cooldown + 1)
.s64:
0e95 : ad fc 23 LDA $23fc ; (py + 1)
0e98 : c5 5a __ CMP T3 + 1 
0e9a : d0 09 __ BNE $0ea5 ; (main.s108 + 0)
.s105:
0e9c : ad fb 23 LDA $23fb ; (py + 0)
0e9f : c5 59 __ CMP T3 + 0 
.s106:
0ea1 : 90 08 __ BCC $0eab ; (main.s102 + 0)
0ea3 : b0 3a __ BCS $0edf ; (main.s65 + 0)
.s108:
0ea5 : 45 5a __ EOR T3 + 1 
0ea7 : 10 f8 __ BPL $0ea1 ; (main.s106 + 0)
.s107:
0ea9 : 90 34 __ BCC $0edf ; (main.s65 + 0)
.s102:
0eab : ad 0f 24 LDA $240f ; (enemy_flap_cooldown + 0)
0eae : 0d 10 24 ORA $2410 ; (enemy_flap_cooldown + 1)
0eb1 : d0 2c __ BNE $0edf ; (main.s65 + 0)
.s103:
0eb3 : 20 6f 1e JSR $1e6f ; (rand.s4 + 0)
0eb6 : a9 64 __ LDA #$64
0eb8 : 85 03 __ STA WORK + 0 
0eba : a9 00 __ LDA #$00
0ebc : 85 04 __ STA WORK + 1 
0ebe : 20 b3 21 JSR $21b3 ; (divmod + 0)
0ec1 : a5 05 __ LDA WORK + 2 
0ec3 : c9 0f __ CMP #$0f
0ec5 : b0 18 __ BCS $0edf ; (main.s65 + 0)
.s104:
0ec7 : a9 28 __ LDA #$28
0ec9 : 8d 0f 24 STA $240f ; (enemy_flap_cooldown + 0)
0ecc : a9 00 __ LDA #$00
0ece : 8d 10 24 STA $2410 ; (enemy_flap_cooldown + 1)
0ed1 : a5 57 __ LDA T2 + 0 
0ed3 : 69 4c __ ADC #$4c
0ed5 : 8d 0b 24 STA $240b ; (evy + 0)
0ed8 : a5 58 __ LDA T2 + 1 
0eda : 69 ff __ ADC #$ff
0edc : 8d 0c 24 STA $240c ; (evy + 1)
.s65:
0edf : ad 06 24 LDA $2406 ; (ex + 1)
0ee2 : c5 0e __ CMP P1 
0ee4 : d0 09 __ BNE $0eef ; (main.s101 + 0)
.s98:
0ee6 : ad 05 24 LDA $2405 ; (ex + 0)
0ee9 : c5 0d __ CMP P0 
.s99:
0eeb : 90 08 __ BCC $0ef5 ; (main.s97 + 0)
0eed : b0 14 __ BCS $0f03 ; (main.s66 + 0)
.s101:
0eef : 45 0e __ EOR P1 
0ef1 : 10 f8 __ BPL $0eeb ; (main.s99 + 0)
.s100:
0ef3 : 90 0e __ BCC $0f03 ; (main.s66 + 0)
.s97:
0ef5 : ad 09 24 LDA $2409 ; (evx + 0)
0ef8 : 18 __ __ CLC
0ef9 : 69 0d __ ADC #$0d
0efb : 8d 09 24 STA $2409 ; (evx + 0)
0efe : 90 03 __ BCC $0f03 ; (main.s66 + 0)
.s153:
0f00 : ee 0a 24 INC $240a ; (evx + 1)
.s66:
0f03 : ad 09 24 LDA $2409 ; (evx + 0)
0f06 : 85 55 __ STA T1 + 0 
0f08 : a5 5c __ LDA T5 + 1 
0f0a : ae 0a 24 LDX $240a ; (evx + 1)
0f0d : cd 06 24 CMP $2406 ; (ex + 1)
0f10 : d0 09 __ BNE $0f1b ; (main.s96 + 0)
.s93:
0f12 : a5 5b __ LDA T5 + 0 
0f14 : cd 05 24 CMP $2405 ; (ex + 0)
.s94:
0f17 : 90 09 __ BCC $0f22 ; (main.s92 + 0)
0f19 : b0 17 __ BCS $0f32 ; (main.s67 + 0)
.s96:
0f1b : 4d 06 24 EOR $2406 ; (ex + 1)
0f1e : 10 f7 __ BPL $0f17 ; (main.s94 + 0)
.s95:
0f20 : 90 10 __ BCC $0f32 ; (main.s67 + 0)
.s92:
0f22 : 38 __ __ SEC
0f23 : a5 55 __ LDA T1 + 0 
0f25 : e9 0d __ SBC #$0d
0f27 : 85 55 __ STA T1 + 0 
0f29 : 8d 09 24 STA $2409 ; (evx + 0)
0f2c : b0 01 __ BCS $0f2f ; (main.s155 + 0)
.s154:
0f2e : ca __ __ DEX
.s155:
0f2f : 8e 0a 24 STX $240a ; (evx + 1)
.s67:
0f32 : 8a __ __ TXA
0f33 : 30 03 __ BMI $0f38 ; (main.s86 + 0)
0f35 : 4c 5a 10 JMP $105a ; (main.s91 + 0)
.s86:
0f38 : 18 __ __ CLC
0f39 : a5 55 __ LDA T1 + 0 
0f3b : 69 02 __ ADC #$02
0f3d : 8d 09 24 STA $2409 ; (evx + 0)
0f40 : 8a __ __ TXA
0f41 : 69 00 __ ADC #$00
0f43 : 8d 0a 24 STA $240a ; (evx + 1)
0f46 : 8a __ __ TXA
0f47 : 49 80 __ EOR #$80
0f49 : c9 7f __ CMP #$7f
0f4b : d0 04 __ BNE $0f51 ; (main.s89 + 0)
.s88:
0f4d : a5 55 __ LDA T1 + 0 
0f4f : c9 ff __ CMP #$ff
.s89:
0f51 : 90 0a __ BCC $0f5d ; (main.s68 + 0)
.s87:
0f53 : a9 00 __ LDA #$00
0f55 : 8d 09 24 STA $2409 ; (evx + 0)
0f58 : 8d 0a 24 STA $240a ; (evx + 1)
0f5b : f0 1b __ BEQ $0f78 ; (main.s69 + 0)
.s68:
0f5d : ad 0a 24 LDA $240a ; (evx + 1)
0f60 : 30 16 __ BMI $0f78 ; (main.s69 + 0)
.s85:
0f62 : d0 07 __ BNE $0f6b ; (main.s83 + 0)
.s84:
0f64 : ad 09 24 LDA $2409 ; (evx + 0)
0f67 : c9 29 __ CMP #$29
0f69 : 90 0d __ BCC $0f78 ; (main.s69 + 0)
.s83:
0f6b : a9 28 __ LDA #$28
0f6d : 8d 09 24 STA $2409 ; (evx + 0)
0f70 : a9 00 __ LDA #$00
.s146:
0f72 : 8d 0a 24 STA $240a ; (evx + 1)
0f75 : 4c 92 0f JMP $0f92 ; (main.s70 + 0)
.s69:
0f78 : ad 0a 24 LDA $240a ; (evx + 1)
0f7b : 49 80 __ EOR #$80
0f7d : c9 7f __ CMP #$7f
0f7f : d0 05 __ BNE $0f86 ; (main.s82 + 0)
.s81:
0f81 : ad 09 24 LDA $2409 ; (evx + 0)
0f84 : c9 d8 __ CMP #$d8
.s82:
0f86 : b0 0a __ BCS $0f92 ; (main.s70 + 0)
.s80:
0f88 : a9 d8 __ LDA #$d8
0f8a : 8d 09 24 STA $2409 ; (evx + 0)
0f8d : a9 ff __ LDA #$ff
0f8f : 8d 0a 24 STA $240a ; (evx + 1)
.s70:
0f92 : ad 09 24 LDA $2409 ; (evx + 0)
0f95 : 85 55 __ STA T1 + 0 
0f97 : 18 __ __ CLC
0f98 : 6d 05 24 ADC $2405 ; (ex + 0)
0f9b : 8d 05 24 STA $2405 ; (ex + 0)
0f9e : ad 0a 24 LDA $240a ; (evx + 1)
0fa1 : 85 56 __ STA T1 + 1 
0fa3 : 6d 06 24 ADC $2406 ; (ex + 1)
0fa6 : 8d 06 24 STA $2406 ; (ex + 1)
0fa9 : 10 0d __ BPL $0fb8 ; (main.s71 + 0)
.s79:
0fab : a9 00 __ LDA #$00
0fad : 8d 05 24 STA $2405 ; (ex + 0)
0fb0 : a9 27 __ LDA #$27
.s147:
0fb2 : 8d 06 24 STA $2406 ; (ex + 1)
0fb5 : 4c c4 0f JMP $0fc4 ; (main.s72 + 0)
.s71:
0fb8 : c9 28 __ CMP #$28
0fba : 90 08 __ BCC $0fc4 ; (main.s72 + 0)
.s78:
0fbc : a9 00 __ LDA #$00
0fbe : 8d 05 24 STA $2405 ; (ex + 0)
0fc1 : 8d 06 24 STA $2406 ; (ex + 1)
.s72:
0fc4 : a5 59 __ LDA T3 + 0 
0fc6 : 85 0f __ STA P2 
0fc8 : a5 5a __ LDA T3 + 1 
0fca : 85 10 __ STA P3 
0fcc : ad 05 24 LDA $2405 ; (ex + 0)
0fcf : 85 0d __ STA P0 
0fd1 : ad 06 24 LDA $2406 ; (ex + 1)
0fd4 : 85 0e __ STA P1 
0fd6 : 20 2e 1e JSR $1e2e ; (get_map.s4 + 0)
0fd9 : c9 20 __ CMP #$20
0fdb : f0 17 __ BEQ $0ff4 ; (main.s73 + 0)
.s77:
0fdd : a9 00 __ LDA #$00
0fdf : 8d 09 24 STA $2409 ; (evx + 0)
0fe2 : 8d 0a 24 STA $240a ; (evx + 1)
0fe5 : a5 0d __ LDA P0 
0fe7 : 38 __ __ SEC
0fe8 : e5 55 __ SBC T1 + 0 
0fea : 8d 05 24 STA $2405 ; (ex + 0)
0fed : a5 0e __ LDA P1 
0fef : e5 56 __ SBC T1 + 1 
0ff1 : 8d 06 24 STA $2406 ; (ex + 1)
.s73:
0ff4 : ad 0b 24 LDA $240b ; (evy + 0)
0ff7 : 18 __ __ CLC
0ff8 : 65 59 __ ADC T3 + 0 
0ffa : 8d 07 24 STA $2407 ; (ey + 0)
0ffd : ad 0c 24 LDA $240c ; (evy + 1)
1000 : 65 5a __ ADC T3 + 1 
1002 : 8d 08 24 STA $2408 ; (ey + 1)
1005 : ad 05 24 LDA $2405 ; (ex + 0)
1008 : 85 0d __ STA P0 
100a : ad 06 24 LDA $2406 ; (ex + 1)
100d : 85 0e __ STA P1 
100f : 2c 08 24 BIT $2408 ; (ey + 1)
1012 : 10 0e __ BPL $1022 ; (main.s74 + 0)
.s76:
1014 : a9 00 __ LDA #$00
1016 : 8d 0b 24 STA $240b ; (evy + 0)
1019 : 8d 0c 24 STA $240c ; (evy + 1)
101c : 8d 07 24 STA $2407 ; (ey + 0)
101f : 8d 08 24 STA $2408 ; (ey + 1)
.s74:
1022 : ad 07 24 LDA $2407 ; (ey + 0)
1025 : 85 0f __ STA P2 
1027 : ad 08 24 LDA $2408 ; (ey + 1)
102a : 85 10 __ STA P3 
102c : 20 2e 1e JSR $1e2e ; (get_map.s4 + 0)
102f : c9 20 __ CMP #$20
1031 : d0 03 __ BNE $1036 ; (main.s75 + 0)
1033 : 4c f2 0b JMP $0bf2 ; (main.s31 + 0)
.s75:
1036 : ad 0b 24 LDA $240b ; (evy + 0)
1039 : 85 53 __ STA T0 + 0 
103b : ad 0c 24 LDA $240c ; (evy + 1)
103e : 85 54 __ STA T0 + 1 
1040 : a9 00 __ LDA #$00
1042 : 8d 0b 24 STA $240b ; (evy + 0)
1045 : 8d 0c 24 STA $240c ; (evy + 1)
1048 : a5 0f __ LDA P2 
104a : 38 __ __ SEC
104b : e5 53 __ SBC T0 + 0 
104d : 8d 07 24 STA $2407 ; (ey + 0)
1050 : a5 10 __ LDA P3 
1052 : e5 54 __ SBC T0 + 1 
1054 : 8d 08 24 STA $2408 ; (ey + 1)
1057 : 4c f2 0b JMP $0bf2 ; (main.s31 + 0)
.s91:
105a : 05 55 __ ORA T1 + 0 
105c : d0 03 __ BNE $1061 ; (main.s90 + 0)
105e : 4c 5d 0f JMP $0f5d ; (main.s68 + 0)
.s90:
1061 : 38 __ __ SEC
1062 : a5 55 __ LDA T1 + 0 
1064 : e9 02 __ SBC #$02
1066 : 8d 09 24 STA $2409 ; (evx + 0)
1069 : 8a __ __ TXA
106a : e9 00 __ SBC #$00
106c : 8d 0a 24 STA $240a ; (evx + 1)
106f : 10 ed __ BPL $105e ; (main.s91 + 4)
1071 : 4c 53 0f JMP $0f53 ; (main.s87 + 0)
.s132:
1074 : 38 __ __ SEC
1075 : a5 55 __ LDA T1 + 0 
1077 : e9 02 __ SBC #$02
1079 : 8d fd 23 STA $23fd ; (vx + 0)
107c : a5 56 __ LDA T1 + 1 
107e : e9 00 __ SBC #$00
1080 : 8d fe 23 STA $23fe ; (vx + 1)
1083 : 30 03 __ BMI $1088 ; (main.s132 + 20)
1085 : 4c ca 0a JMP $0aca ; (main.s21 + 0)
1088 : 4c c0 0a JMP $0ac0 ; (main.s129 + 0)
--------------------------------------------------------------------
clrscr: ; clrscr()->void
;  91, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64/oscar64/include/conio.h"
.s4:
108b : a9 93 __ LDA #$93
108d : 85 43 __ STA T0 + 0 
108f : a5 43 __ LDA T0 + 0 
1091 : 20 d2 ff JSR $ffd2 
.s3:
1094 : 60 __ __ RTS
--------------------------------------------------------------------
init_map: ; init_map()->void
;  55, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64Cprograms/joust.c"
.s4:
1095 : a9 11 __ LDA #$11
1097 : 85 1b __ STA ACCU + 0 
1099 : a9 24 __ LDA #$24
109b : 85 1c __ STA ACCU + 1 
.l5:
109d : a9 20 __ LDA #$20
109f : a0 27 __ LDY #$27
.l16:
10a1 : 91 1b __ STA (ACCU + 0),y 
10a3 : 88 __ __ DEY
10a4 : 10 fb __ BPL $10a1 ; (init_map.l16 + 0)
.s15:
10a6 : 18 __ __ CLC
10a7 : a5 1b __ LDA ACCU + 0 
10a9 : 69 28 __ ADC #$28
10ab : 85 1b __ STA ACCU + 0 
10ad : 90 02 __ BCC $10b1 ; (init_map.s23 + 0)
.s22:
10af : e6 1c __ INC ACCU + 1 
.s23:
10b1 : c9 f9 __ CMP #$f9
10b3 : d0 e8 __ BNE $109d ; (init_map.l5 + 0)
.s14:
10b5 : a5 1c __ LDA ACCU + 1 
10b7 : c9 27 __ CMP #$27
10b9 : d0 e2 __ BNE $109d ; (init_map.l5 + 0)
.s6:
10bb : a9 a0 __ LDA #$a0
10bd : a2 27 __ LDX #$27
.l17:
10bf : 9d d1 27 STA $27d1,x ; (map[0][0] + 960)
10c2 : ca __ __ DEX
10c3 : 10 fa __ BPL $10bf ; (init_map.l17 + 0)
.s7:
10c5 : a2 13 __ LDX #$13
.l18:
10c7 : 9d 9b 26 STA $269b,x ; (map[0][0] + 650)
10ca : ca __ __ DEX
10cb : 10 fa __ BPL $10c7 ; (init_map.l18 + 0)
.s8:
10cd : a2 0b __ LDX #$0b
.l19:
10cf : 9d 51 25 STA $2551,x ; (map[0][0] + 320)
10d2 : ca __ __ DEX
10d3 : 10 fa __ BPL $10cf ; (init_map.l19 + 0)
.s9:
10d5 : a2 0b __ LDX #$0b
.l20:
10d7 : 9d 6d 25 STA $256d,x ; (map[0][0] + 348)
10da : ca __ __ DEX
10db : 10 fa __ BPL $10d7 ; (init_map.l20 + 0)
.s10:
10dd : a9 11 __ LDA #$11
10df : 85 43 __ STA T1 + 0 
10e1 : a9 24 __ LDA #$24
10e3 : 85 44 __ STA T1 + 1 
10e5 : a9 00 __ LDA #$00
10e7 : 85 1f __ STA ADDR + 0 
10e9 : 85 1c __ STA ACCU + 1 
10eb : aa __ __ TAX
.l11:
10ec : 86 45 __ STX T2 + 0 
10ee : 18 __ __ CLC
10ef : 69 04 __ ADC #$04
10f1 : 85 46 __ STA T2 + 1 
10f3 : a9 00 __ LDA #$00
10f5 : 85 1b __ STA ACCU + 0 
10f7 : 18 __ __ CLC
.l21:
10f8 : a5 46 __ LDA T2 + 1 
10fa : 69 d4 __ ADC #$d4
10fc : 85 20 __ STA ADDR + 1 
10fe : a9 05 __ LDA #$05
1100 : a4 45 __ LDY T2 + 0 
1102 : 91 1f __ STA (ADDR + 0),y 
1104 : a4 1b __ LDY ACCU + 0 
1106 : b1 43 __ LDA (T1 + 0),y 
1108 : a0 00 __ LDY #$00
110a : 91 45 __ STA (T2 + 0),y 
110c : e6 45 __ INC T2 + 0 
110e : d0 02 __ BNE $1112 ; (init_map.s25 + 0)
.s24:
1110 : e6 46 __ INC T2 + 1 
.s25:
1112 : e6 1b __ INC ACCU + 0 
1114 : a5 1b __ LDA ACCU + 0 
1116 : c9 28 __ CMP #$28
1118 : 90 de __ BCC $10f8 ; (init_map.l21 + 0)
.s12:
111a : a5 43 __ LDA T1 + 0 
111c : 69 27 __ ADC #$27
111e : 85 43 __ STA T1 + 0 
1120 : 90 03 __ BCC $1125 ; (init_map.s27 + 0)
.s26:
1122 : e6 44 __ INC T1 + 1 
1124 : 18 __ __ CLC
.s27:
1125 : 8a __ __ TXA
1126 : 69 28 __ ADC #$28
1128 : aa __ __ TAX
1129 : a5 1c __ LDA ACCU + 1 
112b : 69 00 __ ADC #$00
112d : 85 1c __ STA ACCU + 1 
112f : c9 03 __ CMP #$03
1131 : d0 b9 __ BNE $10ec ; (init_map.l11 + 0)
.s13:
1133 : e0 e8 __ CPX #$e8
1135 : d0 b5 __ BNE $10ec ; (init_map.l11 + 0)
.s3:
1137 : 60 __ __ RTS
--------------------------------------------------------------------
gotoxy: ; gotoxy(u8,u8)->void
;  93, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64/oscar64/include/conio.h"
.s4:
1138 : a6 0e __ LDX P1 
113a : a4 0d __ LDY P0 
113c : 18 __ __ CLC
113d : 20 f0 ff JSR $fff0 
.s3:
1140 : 60 __ __ RTS
--------------------------------------------------------------------
printf: ; printf(const u8*)->void
;  18, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64/oscar64/include/stdio.h"
.s4:
1141 : a9 01 __ LDA #$01
1143 : 8d fb 9f STA $9ffb ; (sstack + 7)
1146 : a9 a0 __ LDA #$a0
1148 : 8d f5 9f STA $9ff5 ; (sstack + 1)
114b : a9 9f __ LDA #$9f
114d : 8d f6 9f STA $9ff6 ; (sstack + 2)
1150 : ad fc 9f LDA $9ffc ; (sstack + 8)
1153 : 8d f7 9f STA $9ff7 ; (sstack + 3)
1156 : ad fd 9f LDA $9ffd ; (sstack + 9)
1159 : 8d f8 9f STA $9ff8 ; (sstack + 4)
115c : a9 fe __ LDA #$fe
115e : 8d f9 9f STA $9ff9 ; (sstack + 5)
1161 : a9 9f __ LDA #$9f
1163 : 8d fa 9f STA $9ffa ; (sstack + 6)
1166 : 4c 69 11 JMP $1169 ; (sformat.s1 + 0)
--------------------------------------------------------------------
sformat: ; sformat(u8*,const u8*,i16*,bool)->u8*
; 351, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64/oscar64/include/stdio.c"
.s1:
1169 : a2 09 __ LDX #$09
116b : b5 53 __ LDA T1 + 0,x 
116d : 9d d2 9f STA $9fd2,x ; (sformat@stack + 0)
1170 : ca __ __ DEX
1171 : 10 f8 __ BPL $116b ; (sformat.s1 + 2)
.s4:
1173 : ad f7 9f LDA $9ff7 ; (sstack + 3)
1176 : 85 55 __ STA T3 + 0 
1178 : a9 00 __ LDA #$00
117a : 85 5b __ STA T6 + 0 
117c : ad f8 9f LDA $9ff8 ; (sstack + 4)
117f : 85 56 __ STA T3 + 1 
1181 : ad f5 9f LDA $9ff5 ; (sstack + 1)
1184 : 85 57 __ STA T4 + 0 
1186 : ad f6 9f LDA $9ff6 ; (sstack + 2)
1189 : 85 58 __ STA T4 + 1 
.l5:
118b : a0 00 __ LDY #$00
118d : b1 55 __ LDA (T3 + 0),y 
118f : d0 36 __ BNE $11c7 ; (sformat.s10 + 0)
.s6:
1191 : a4 5b __ LDY T6 + 0 
1193 : 91 57 __ STA (T4 + 0),y 
1195 : 98 __ __ TYA
1196 : f0 28 __ BEQ $11c0 ; (sformat.s95 + 0)
.s7:
1198 : ad fb 9f LDA $9ffb ; (sstack + 7)
119b : d0 18 __ BNE $11b5 ; (sformat.s9 + 0)
.s8:
119d : 98 __ __ TYA
119e : 18 __ __ CLC
119f : 65 57 __ ADC T4 + 0 
11a1 : aa __ __ TAX
11a2 : a5 58 __ LDA T4 + 1 
11a4 : 69 00 __ ADC #$00
.s3:
11a6 : 86 1b __ STX ACCU + 0 ; (buff + 1)
11a8 : 85 1c __ STA ACCU + 1 ; (fmt + 0)
11aa : a2 09 __ LDX #$09
11ac : bd d2 9f LDA $9fd2,x ; (sformat@stack + 0)
11af : 95 53 __ STA T1 + 0,x 
11b1 : ca __ __ DEX
11b2 : 10 f8 __ BPL $11ac ; (sformat.s3 + 6)
11b4 : 60 __ __ RTS
.s9:
11b5 : a5 57 __ LDA T4 + 0 
11b7 : 85 0e __ STA P1 
11b9 : a5 58 __ LDA T4 + 1 
11bb : 85 0f __ STA P2 
11bd : 20 ac 15 JSR $15ac ; (puts.l4 + 0)
.s95:
11c0 : a5 58 __ LDA T4 + 1 
11c2 : a6 57 __ LDX T4 + 0 
11c4 : 4c a6 11 JMP $11a6 ; (sformat.s3 + 0)
.s10:
11c7 : c9 25 __ CMP #$25
11c9 : f0 3e __ BEQ $1209 ; (sformat.s15 + 0)
.s11:
11cb : a4 5b __ LDY T6 + 0 
11cd : 91 57 __ STA (T4 + 0),y 
11cf : e6 55 __ INC T3 + 0 
11d1 : d0 02 __ BNE $11d5 ; (sformat.s117 + 0)
.s116:
11d3 : e6 56 __ INC T3 + 1 
.s117:
11d5 : c8 __ __ INY
11d6 : 84 5b __ STY T6 + 0 
11d8 : 98 __ __ TYA
11d9 : c0 28 __ CPY #$28
11db : 90 ae __ BCC $118b ; (sformat.l5 + 0)
.s12:
11dd : 85 43 __ STA T0 + 0 
11df : a9 00 __ LDA #$00
11e1 : 85 5b __ STA T6 + 0 
11e3 : ad fb 9f LDA $9ffb ; (sstack + 7)
11e6 : f0 14 __ BEQ $11fc ; (sformat.s13 + 0)
.s14:
11e8 : a5 57 __ LDA T4 + 0 
11ea : 85 0e __ STA P1 
11ec : a5 58 __ LDA T4 + 1 
11ee : 85 0f __ STA P2 
11f0 : a9 00 __ LDA #$00
11f2 : a4 43 __ LDY T0 + 0 
11f4 : 91 0e __ STA (P1),y 
11f6 : 20 ac 15 JSR $15ac ; (puts.l4 + 0)
11f9 : 4c 8b 11 JMP $118b ; (sformat.l5 + 0)
.s13:
11fc : 18 __ __ CLC
11fd : a5 57 __ LDA T4 + 0 
11ff : 65 43 __ ADC T0 + 0 
1201 : 85 57 __ STA T4 + 0 
1203 : 90 86 __ BCC $118b ; (sformat.l5 + 0)
.s118:
1205 : e6 58 __ INC T4 + 1 
1207 : b0 82 __ BCS $118b ; (sformat.l5 + 0)
.s15:
1209 : a5 5b __ LDA T6 + 0 
120b : f0 27 __ BEQ $1234 ; (sformat.s16 + 0)
.s89:
120d : 84 5b __ STY T6 + 0 
120f : 85 43 __ STA T0 + 0 
1211 : ad fb 9f LDA $9ffb ; (sstack + 7)
1214 : f0 13 __ BEQ $1229 ; (sformat.s90 + 0)
.s91:
1216 : a5 57 __ LDA T4 + 0 
1218 : 85 0e __ STA P1 
121a : a5 58 __ LDA T4 + 1 
121c : 85 0f __ STA P2 
121e : 98 __ __ TYA
121f : a4 43 __ LDY T0 + 0 
1221 : 91 0e __ STA (P1),y 
1223 : 20 ac 15 JSR $15ac ; (puts.l4 + 0)
1226 : 4c 34 12 JMP $1234 ; (sformat.s16 + 0)
.s90:
1229 : 18 __ __ CLC
122a : a5 57 __ LDA T4 + 0 
122c : 65 43 __ ADC T0 + 0 
122e : 85 57 __ STA T4 + 0 
1230 : 90 02 __ BCC $1234 ; (sformat.s16 + 0)
.s115:
1232 : e6 58 __ INC T4 + 1 
.s16:
1234 : a9 00 __ LDA #$00
1236 : 8d e1 9f STA $9fe1 ; (si.sign + 0)
1239 : 8d e2 9f STA $9fe2 ; (si.left + 0)
123c : 8d e3 9f STA $9fe3 ; (si.prefix + 0)
123f : a0 01 __ LDY #$01
1241 : b1 55 __ LDA (T3 + 0),y 
1243 : a2 20 __ LDX #$20
1245 : 8e dc 9f STX $9fdc ; (si.fill + 0)
1248 : a2 00 __ LDX #$00
124a : 8e dd 9f STX $9fdd ; (si.width + 0)
124d : ca __ __ DEX
124e : 8e de 9f STX $9fde ; (si.precision + 0)
1251 : a2 0a __ LDX #$0a
1253 : 8e e0 9f STX $9fe0 ; (si.base + 0)
1256 : aa __ __ TAX
1257 : a9 02 __ LDA #$02
1259 : d0 07 __ BNE $1262 ; (sformat.l17 + 0)
.s85:
125b : a0 00 __ LDY #$00
125d : b1 55 __ LDA (T3 + 0),y 
125f : aa __ __ TAX
1260 : a9 01 __ LDA #$01
.l17:
1262 : 18 __ __ CLC
1263 : 65 55 __ ADC T3 + 0 
1265 : 85 55 __ STA T3 + 0 
1267 : 90 02 __ BCC $126b ; (sformat.s106 + 0)
.s105:
1269 : e6 56 __ INC T3 + 1 
.s106:
126b : 8a __ __ TXA
126c : e0 2b __ CPX #$2b
126e : d0 07 __ BNE $1277 ; (sformat.s18 + 0)
.s88:
1270 : a9 01 __ LDA #$01
1272 : 8d e1 9f STA $9fe1 ; (si.sign + 0)
1275 : d0 e4 __ BNE $125b ; (sformat.s85 + 0)
.s18:
1277 : c9 30 __ CMP #$30
1279 : d0 06 __ BNE $1281 ; (sformat.s19 + 0)
.s87:
127b : 8d dc 9f STA $9fdc ; (si.fill + 0)
127e : 4c 5b 12 JMP $125b ; (sformat.s85 + 0)
.s19:
1281 : c9 23 __ CMP #$23
1283 : d0 07 __ BNE $128c ; (sformat.s20 + 0)
.s86:
1285 : a9 01 __ LDA #$01
1287 : 8d e3 9f STA $9fe3 ; (si.prefix + 0)
128a : d0 cf __ BNE $125b ; (sformat.s85 + 0)
.s20:
128c : c9 2d __ CMP #$2d
128e : d0 07 __ BNE $1297 ; (sformat.s21 + 0)
.s84:
1290 : a9 01 __ LDA #$01
1292 : 8d e2 9f STA $9fe2 ; (si.left + 0)
1295 : d0 c4 __ BNE $125b ; (sformat.s85 + 0)
.s21:
1297 : 85 47 __ STA T2 + 0 
1299 : c9 30 __ CMP #$30
129b : 90 40 __ BCC $12dd ; (sformat.s22 + 0)
.s80:
129d : c9 3a __ CMP #$3a
129f : b0 7b __ BCS $131c ; (sformat.s23 + 0)
.s81:
12a1 : a0 00 __ LDY #$00
12a3 : 84 43 __ STY T0 + 0 
12a5 : c9 3a __ CMP #$3a
12a7 : a6 1c __ LDX ACCU + 1 ; (fmt + 0)
12a9 : b0 2b __ BCS $12d6 ; (sformat.s104 + 0)
.l83:
12ab : a5 43 __ LDA T0 + 0 
12ad : 0a __ __ ASL
12ae : 85 1b __ STA ACCU + 0 ; (buff + 1)
12b0 : 98 __ __ TYA
12b1 : 2a __ __ ROL
12b2 : 06 1b __ ASL ACCU + 0 ; (buff + 1)
12b4 : 2a __ __ ROL
12b5 : aa __ __ TAX
12b6 : 18 __ __ CLC
12b7 : a5 1b __ LDA ACCU + 0 ; (buff + 1)
12b9 : 65 43 __ ADC T0 + 0 
12bb : 0a __ __ ASL
12bc : 18 __ __ CLC
12bd : 65 47 __ ADC T2 + 0 
12bf : 38 __ __ SEC
12c0 : e9 30 __ SBC #$30
12c2 : 85 43 __ STA T0 + 0 
12c4 : b1 55 __ LDA (T3 + 0),y 
12c6 : 85 47 __ STA T2 + 0 
12c8 : e6 55 __ INC T3 + 0 
12ca : d0 02 __ BNE $12ce ; (sformat.s114 + 0)
.s113:
12cc : e6 56 __ INC T3 + 1 
.s114:
12ce : c9 30 __ CMP #$30
12d0 : 90 04 __ BCC $12d6 ; (sformat.s104 + 0)
.s82:
12d2 : c9 3a __ CMP #$3a
12d4 : 90 d5 __ BCC $12ab ; (sformat.l83 + 0)
.s104:
12d6 : 86 1c __ STX ACCU + 1 ; (fmt + 0)
12d8 : a6 43 __ LDX T0 + 0 
12da : 8e dd 9f STX $9fdd ; (si.width + 0)
.s22:
12dd : c9 2e __ CMP #$2e
12df : d0 3b __ BNE $131c ; (sformat.s23 + 0)
.s76:
12e1 : a9 00 __ LDA #$00
12e3 : a6 1c __ LDX ACCU + 1 ; (fmt + 0)
12e5 : 4c ff 12 JMP $12ff ; (sformat.l77 + 0)
.s79:
12e8 : a5 43 __ LDA T0 + 0 
12ea : 0a __ __ ASL
12eb : 85 1b __ STA ACCU + 0 ; (buff + 1)
12ed : 98 __ __ TYA
12ee : 2a __ __ ROL
12ef : 06 1b __ ASL ACCU + 0 ; (buff + 1)
12f1 : 2a __ __ ROL
12f2 : aa __ __ TAX
12f3 : 18 __ __ CLC
12f4 : a5 1b __ LDA ACCU + 0 ; (buff + 1)
12f6 : 65 43 __ ADC T0 + 0 
12f8 : 0a __ __ ASL
12f9 : 18 __ __ CLC
12fa : 65 47 __ ADC T2 + 0 
12fc : 38 __ __ SEC
12fd : e9 30 __ SBC #$30
.l77:
12ff : 85 43 __ STA T0 + 0 
1301 : a0 00 __ LDY #$00
1303 : b1 55 __ LDA (T3 + 0),y 
1305 : 85 47 __ STA T2 + 0 
1307 : e6 55 __ INC T3 + 0 
1309 : d0 02 __ BNE $130d ; (sformat.s108 + 0)
.s107:
130b : e6 56 __ INC T3 + 1 
.s108:
130d : c9 30 __ CMP #$30
130f : 90 04 __ BCC $1315 ; (sformat.s103 + 0)
.s78:
1311 : c9 3a __ CMP #$3a
1313 : 90 d3 __ BCC $12e8 ; (sformat.s79 + 0)
.s103:
1315 : 86 1c __ STX ACCU + 1 ; (fmt + 0)
1317 : a6 43 __ LDX T0 + 0 
1319 : 8e de 9f STX $9fde ; (si.precision + 0)
.s23:
131c : c9 64 __ CMP #$64
131e : f0 0c __ BEQ $132c ; (sformat.s75 + 0)
.s24:
1320 : c9 44 __ CMP #$44
1322 : f0 08 __ BEQ $132c ; (sformat.s75 + 0)
.s25:
1324 : c9 69 __ CMP #$69
1326 : f0 04 __ BEQ $132c ; (sformat.s75 + 0)
.s26:
1328 : c9 49 __ CMP #$49
132a : d0 07 __ BNE $1333 ; (sformat.s27 + 0)
.s75:
132c : a9 01 __ LDA #$01
.s93:
132e : 85 13 __ STA P6 
1330 : 4c 72 15 JMP $1572 ; (sformat.s73 + 0)
.s27:
1333 : c9 75 __ CMP #$75
1335 : f0 04 __ BEQ $133b ; (sformat.s74 + 0)
.s28:
1337 : c9 55 __ CMP #$55
1339 : d0 04 __ BNE $133f ; (sformat.s29 + 0)
.s74:
133b : a9 00 __ LDA #$00
133d : f0 ef __ BEQ $132e ; (sformat.s93 + 0)
.s29:
133f : c9 78 __ CMP #$78
1341 : f0 04 __ BEQ $1347 ; (sformat.s72 + 0)
.s30:
1343 : c9 58 __ CMP #$58
1345 : d0 13 __ BNE $135a ; (sformat.s31 + 0)
.s72:
1347 : 29 e0 __ AND #$e0
1349 : 09 01 __ ORA #$01
134b : 8d df 9f STA $9fdf ; (si.cha + 0)
134e : a9 00 __ LDA #$00
1350 : 85 13 __ STA P6 
1352 : a9 10 __ LDA #$10
1354 : 8d e0 9f STA $9fe0 ; (si.base + 0)
1357 : 4c 72 15 JMP $1572 ; (sformat.s73 + 0)
.s31:
135a : c9 6c __ CMP #$6c
135c : d0 03 __ BNE $1361 ; (sformat.s32 + 0)
135e : 4c e3 14 JMP $14e3 ; (sformat.s60 + 0)
.s32:
1361 : c9 4c __ CMP #$4c
1363 : f0 f9 __ BEQ $135e ; (sformat.s31 + 4)
.s33:
1365 : c9 66 __ CMP #$66
1367 : f0 14 __ BEQ $137d ; (sformat.s59 + 0)
.s34:
1369 : c9 67 __ CMP #$67
136b : f0 10 __ BEQ $137d ; (sformat.s59 + 0)
.s35:
136d : c9 65 __ CMP #$65
136f : f0 0c __ BEQ $137d ; (sformat.s59 + 0)
.s36:
1371 : c9 46 __ CMP #$46
1373 : f0 08 __ BEQ $137d ; (sformat.s59 + 0)
.s37:
1375 : c9 47 __ CMP #$47
1377 : f0 04 __ BEQ $137d ; (sformat.s59 + 0)
.s38:
1379 : c9 45 __ CMP #$45
137b : d0 5c __ BNE $13d9 ; (sformat.s39 + 0)
.s59:
137d : a5 57 __ LDA T4 + 0 
137f : 85 13 __ STA P6 
1381 : a5 58 __ LDA T4 + 1 
1383 : 85 14 __ STA P7 
1385 : a5 47 __ LDA T2 + 0 
1387 : 29 e0 __ AND #$e0
1389 : 09 01 __ ORA #$01
138b : 8d df 9f STA $9fdf ; (si.cha + 0)
138e : ad f9 9f LDA $9ff9 ; (sstack + 5)
1391 : 85 59 __ STA T5 + 0 
1393 : a9 dc __ LDA #$dc
1395 : 85 11 __ STA P4 
1397 : a9 9f __ LDA #$9f
1399 : 85 12 __ STA P5 
139b : ad fa 9f LDA $9ffa ; (sstack + 6)
139e : 85 5a __ STA T5 + 1 
13a0 : a0 00 __ LDY #$00
13a2 : b1 59 __ LDA (T5 + 0),y 
13a4 : 85 15 __ STA P8 
13a6 : c8 __ __ INY
13a7 : b1 59 __ LDA (T5 + 0),y 
13a9 : 85 16 __ STA P9 
13ab : c8 __ __ INY
13ac : b1 59 __ LDA (T5 + 0),y 
13ae : 85 17 __ STA P10 
13b0 : c8 __ __ INY
13b1 : b1 59 __ LDA (T5 + 0),y 
13b3 : 85 18 __ STA P11 
13b5 : a5 47 __ LDA T2 + 0 
13b7 : ed df 9f SBC $9fdf ; (si.cha + 0)
13ba : 18 __ __ CLC
13bb : 69 61 __ ADC #$61
13bd : 8d f4 9f STA $9ff4 ; (sstack + 0)
13c0 : 20 87 18 JSR $1887 ; (nformf.s1 + 0)
13c3 : a5 1b __ LDA ACCU + 0 ; (buff + 1)
13c5 : 85 5b __ STA T6 + 0 
13c7 : 18 __ __ CLC
13c8 : a5 59 __ LDA T5 + 0 
13ca : 69 04 __ ADC #$04
13cc : 8d f9 9f STA $9ff9 ; (sstack + 5)
13cf : a5 5a __ LDA T5 + 1 
13d1 : 69 00 __ ADC #$00
13d3 : 8d fa 9f STA $9ffa ; (sstack + 6)
13d6 : 4c 8b 11 JMP $118b ; (sformat.l5 + 0)
.s39:
13d9 : c9 73 __ CMP #$73
13db : f0 3b __ BEQ $1418 ; (sformat.s47 + 0)
.s40:
13dd : c9 53 __ CMP #$53
13df : f0 37 __ BEQ $1418 ; (sformat.s47 + 0)
.s41:
13e1 : c9 63 __ CMP #$63
13e3 : f0 12 __ BEQ $13f7 ; (sformat.s46 + 0)
.s42:
13e5 : c9 43 __ CMP #$43
13e7 : f0 0e __ BEQ $13f7 ; (sformat.s46 + 0)
.s43:
13e9 : aa __ __ TAX
13ea : f0 ea __ BEQ $13d6 ; (sformat.s59 + 89)
.s44:
13ec : a0 00 __ LDY #$00
13ee : 91 57 __ STA (T4 + 0),y 
.s45:
13f0 : a9 01 __ LDA #$01
.s96:
13f2 : 85 5b __ STA T6 + 0 
13f4 : 4c 8b 11 JMP $118b ; (sformat.l5 + 0)
.s46:
13f7 : ad f9 9f LDA $9ff9 ; (sstack + 5)
13fa : 85 43 __ STA T0 + 0 
13fc : ad fa 9f LDA $9ffa ; (sstack + 6)
13ff : 85 44 __ STA T0 + 1 
1401 : a0 00 __ LDY #$00
1403 : b1 43 __ LDA (T0 + 0),y 
1405 : 91 57 __ STA (T4 + 0),y 
1407 : a5 43 __ LDA T0 + 0 
1409 : 69 01 __ ADC #$01
140b : 8d f9 9f STA $9ff9 ; (sstack + 5)
140e : a5 44 __ LDA T0 + 1 
1410 : 69 00 __ ADC #$00
1412 : 8d fa 9f STA $9ffa ; (sstack + 6)
1415 : 4c f0 13 JMP $13f0 ; (sformat.s45 + 0)
.s47:
1418 : ad f9 9f LDA $9ff9 ; (sstack + 5)
141b : 85 43 __ STA T0 + 0 
141d : 69 01 __ ADC #$01
141f : 8d f9 9f STA $9ff9 ; (sstack + 5)
1422 : ad fa 9f LDA $9ffa ; (sstack + 6)
1425 : 85 44 __ STA T0 + 1 
1427 : 69 00 __ ADC #$00
1429 : 8d fa 9f STA $9ffa ; (sstack + 6)
142c : a0 00 __ LDY #$00
142e : 84 5c __ STY T7 + 0 
1430 : b1 43 __ LDA (T0 + 0),y 
1432 : 85 1b __ STA ACCU + 0 ; (buff + 1)
1434 : 85 53 __ STA T1 + 0 
1436 : c8 __ __ INY
1437 : b1 43 __ LDA (T0 + 0),y 
1439 : 85 1c __ STA ACCU + 1 ; (fmt + 0)
143b : 85 54 __ STA T1 + 1 
143d : ad dd 9f LDA $9fdd ; (si.width + 0)
1440 : f0 0c __ BEQ $144e ; (sformat.s48 + 0)
.s100:
1442 : 88 __ __ DEY
1443 : b1 1b __ LDA (ACCU + 0),y ; (buff + 1)
1445 : f0 05 __ BEQ $144c ; (sformat.s101 + 0)
.l58:
1447 : c8 __ __ INY
1448 : b1 1b __ LDA (ACCU + 0),y ; (buff + 1)
144a : d0 fb __ BNE $1447 ; (sformat.l58 + 0)
.s101:
144c : 84 5c __ STY T7 + 0 
.s48:
144e : ad e2 9f LDA $9fe2 ; (si.left + 0)
1451 : 85 59 __ STA T5 + 0 
1453 : d0 19 __ BNE $146e ; (sformat.s49 + 0)
.s98:
1455 : a6 5c __ LDX T7 + 0 
1457 : ec dd 9f CPX $9fdd ; (si.width + 0)
145a : a0 00 __ LDY #$00
145c : b0 0c __ BCS $146a ; (sformat.s99 + 0)
.l57:
145e : ad dc 9f LDA $9fdc ; (si.fill + 0)
1461 : 91 57 __ STA (T4 + 0),y 
1463 : c8 __ __ INY
1464 : e8 __ __ INX
1465 : ec dd 9f CPX $9fdd ; (si.width + 0)
1468 : 90 f4 __ BCC $145e ; (sformat.l57 + 0)
.s99:
146a : 86 5c __ STX T7 + 0 
146c : 84 5b __ STY T6 + 0 
.s49:
146e : ac fb 9f LDY $9ffb ; (sstack + 7)
1471 : d0 48 __ BNE $14bb ; (sformat.s54 + 0)
.s50:
1473 : b1 1b __ LDA (ACCU + 0),y ; (buff + 1)
1475 : f0 23 __ BEQ $149a ; (sformat.s51 + 0)
.s53:
1477 : 18 __ __ CLC
1478 : a5 1b __ LDA ACCU + 0 ; (buff + 1)
147a : 69 01 __ ADC #$01
147c : 85 43 __ STA T0 + 0 
147e : a5 1c __ LDA ACCU + 1 ; (fmt + 0)
1480 : 69 00 __ ADC #$00
1482 : 85 44 __ STA T0 + 1 
1484 : b1 1b __ LDA (ACCU + 0),y ; (buff + 1)
.l92:
1486 : a4 5b __ LDY T6 + 0 
1488 : 91 57 __ STA (T4 + 0),y 
148a : e6 5b __ INC T6 + 0 
148c : a0 00 __ LDY #$00
148e : b1 43 __ LDA (T0 + 0),y 
1490 : a8 __ __ TAY
1491 : e6 43 __ INC T0 + 0 
1493 : d0 02 __ BNE $1497 ; (sformat.s112 + 0)
.s111:
1495 : e6 44 __ INC T0 + 1 
.s112:
1497 : 98 __ __ TYA
1498 : d0 ec __ BNE $1486 ; (sformat.l92 + 0)
.s51:
149a : a5 59 __ LDA T5 + 0 
149c : d0 03 __ BNE $14a1 ; (sformat.s97 + 0)
149e : 4c 8b 11 JMP $118b ; (sformat.l5 + 0)
.s97:
14a1 : a6 5c __ LDX T7 + 0 
14a3 : ec dd 9f CPX $9fdd ; (si.width + 0)
14a6 : a4 5b __ LDY T6 + 0 
14a8 : b0 0c __ BCS $14b6 ; (sformat.s102 + 0)
.l52:
14aa : ad dc 9f LDA $9fdc ; (si.fill + 0)
14ad : 91 57 __ STA (T4 + 0),y 
14af : c8 __ __ INY
14b0 : e8 __ __ INX
14b1 : ec dd 9f CPX $9fdd ; (si.width + 0)
14b4 : 90 f4 __ BCC $14aa ; (sformat.l52 + 0)
.s102:
14b6 : 84 5b __ STY T6 + 0 
14b8 : 4c 8b 11 JMP $118b ; (sformat.l5 + 0)
.s54:
14bb : a4 5b __ LDY T6 + 0 
14bd : f0 11 __ BEQ $14d0 ; (sformat.s55 + 0)
.s56:
14bf : a5 57 __ LDA T4 + 0 
14c1 : 85 0e __ STA P1 
14c3 : a5 58 __ LDA T4 + 1 
14c5 : 85 0f __ STA P2 
14c7 : a9 00 __ LDA #$00
14c9 : 85 5b __ STA T6 + 0 
14cb : 91 0e __ STA (P1),y 
14cd : 20 ac 15 JSR $15ac ; (puts.l4 + 0)
.s55:
14d0 : a5 53 __ LDA T1 + 0 
14d2 : 85 0e __ STA P1 
14d4 : a5 54 __ LDA T1 + 1 
14d6 : 85 0f __ STA P2 
14d8 : 20 ac 15 JSR $15ac ; (puts.l4 + 0)
14db : ad e2 9f LDA $9fe2 ; (si.left + 0)
14de : d0 c1 __ BNE $14a1 ; (sformat.s97 + 0)
14e0 : 4c 8b 11 JMP $118b ; (sformat.l5 + 0)
.s60:
14e3 : ad f9 9f LDA $9ff9 ; (sstack + 5)
14e6 : 85 43 __ STA T0 + 0 
14e8 : 69 03 __ ADC #$03
14ea : 8d f9 9f STA $9ff9 ; (sstack + 5)
14ed : ad fa 9f LDA $9ffa ; (sstack + 6)
14f0 : 85 44 __ STA T0 + 1 
14f2 : 69 00 __ ADC #$00
14f4 : 8d fa 9f STA $9ffa ; (sstack + 6)
14f7 : a0 00 __ LDY #$00
14f9 : b1 55 __ LDA (T3 + 0),y 
14fb : aa __ __ TAX
14fc : e6 55 __ INC T3 + 0 
14fe : d0 02 __ BNE $1502 ; (sformat.s110 + 0)
.s109:
1500 : e6 56 __ INC T3 + 1 
.s110:
1502 : b1 43 __ LDA (T0 + 0),y 
1504 : 85 1b __ STA ACCU + 0 ; (buff + 1)
1506 : 85 11 __ STA P4 
1508 : a0 01 __ LDY #$01
150a : b1 43 __ LDA (T0 + 0),y 
150c : 85 1c __ STA ACCU + 1 ; (fmt + 0)
150e : 85 12 __ STA P5 
1510 : c8 __ __ INY
1511 : b1 43 __ LDA (T0 + 0),y 
1513 : 85 1d __ STA ACCU + 2 ; (fmt + 1)
1515 : 85 13 __ STA P6 
1517 : c8 __ __ INY
1518 : b1 43 __ LDA (T0 + 0),y 
151a : 85 14 __ STA P7 
151c : e0 64 __ CPX #$64
151e : f0 0c __ BEQ $152c ; (sformat.s71 + 0)
.s61:
1520 : e0 44 __ CPX #$44
1522 : f0 08 __ BEQ $152c ; (sformat.s71 + 0)
.s62:
1524 : e0 69 __ CPX #$69
1526 : f0 04 __ BEQ $152c ; (sformat.s71 + 0)
.s63:
1528 : e0 49 __ CPX #$49
152a : d0 1c __ BNE $1548 ; (sformat.s64 + 0)
.s71:
152c : a9 01 __ LDA #$01
.s94:
152e : 85 15 __ STA P8 
.s69:
1530 : a5 57 __ LDA T4 + 0 
1532 : 85 0f __ STA P2 
1534 : a5 58 __ LDA T4 + 1 
1536 : 85 10 __ STA P3 
1538 : a9 dc __ LDA #$dc
153a : 85 0d __ STA P0 
153c : a9 9f __ LDA #$9f
153e : 85 0e __ STA P1 
1540 : 20 3d 17 JSR $173d ; (nforml.s4 + 0)
1543 : a5 1b __ LDA ACCU + 0 ; (buff + 1)
1545 : 4c f2 13 JMP $13f2 ; (sformat.s96 + 0)
.s64:
1548 : e0 75 __ CPX #$75
154a : f0 04 __ BEQ $1550 ; (sformat.s70 + 0)
.s65:
154c : e0 55 __ CPX #$55
154e : d0 04 __ BNE $1554 ; (sformat.s66 + 0)
.s70:
1550 : a9 00 __ LDA #$00
1552 : f0 da __ BEQ $152e ; (sformat.s94 + 0)
.s66:
1554 : e0 78 __ CPX #$78
1556 : f0 06 __ BEQ $155e ; (sformat.s68 + 0)
.s67:
1558 : 85 1e __ STA ACCU + 3 ; (fps + 0)
155a : e0 58 __ CPX #$58
155c : d0 82 __ BNE $14e0 ; (sformat.s55 + 16)
.s68:
155e : a9 00 __ LDA #$00
1560 : 85 15 __ STA P8 
1562 : a9 10 __ LDA #$10
1564 : 8d e0 9f STA $9fe0 ; (si.base + 0)
1567 : 8a __ __ TXA
1568 : 29 e0 __ AND #$e0
156a : 09 01 __ ORA #$01
156c : 8d df 9f STA $9fdf ; (si.cha + 0)
156f : 4c 30 15 JMP $1530 ; (sformat.s69 + 0)
.s73:
1572 : a5 57 __ LDA T4 + 0 
1574 : 85 0f __ STA P2 
1576 : a5 58 __ LDA T4 + 1 
1578 : 85 10 __ STA P3 
157a : ad f9 9f LDA $9ff9 ; (sstack + 5)
157d : 85 43 __ STA T0 + 0 
157f : ad fa 9f LDA $9ffa ; (sstack + 6)
1582 : 85 44 __ STA T0 + 1 
1584 : a0 00 __ LDY #$00
1586 : b1 43 __ LDA (T0 + 0),y 
1588 : 85 11 __ STA P4 
158a : c8 __ __ INY
158b : b1 43 __ LDA (T0 + 0),y 
158d : 85 12 __ STA P5 
158f : 18 __ __ CLC
1590 : a5 43 __ LDA T0 + 0 
1592 : 69 02 __ ADC #$02
1594 : 8d f9 9f STA $9ff9 ; (sstack + 5)
1597 : a5 44 __ LDA T0 + 1 
1599 : 69 00 __ ADC #$00
159b : 8d fa 9f STA $9ffa ; (sstack + 6)
159e : a9 dc __ LDA #$dc
15a0 : 85 0d __ STA P0 
15a2 : a9 9f __ LDA #$9f
15a4 : 85 0e __ STA P1 
15a6 : 20 22 16 JSR $1622 ; (nformi.s4 + 0)
15a9 : 4c f2 13 JMP $13f2 ; (sformat.s96 + 0)
--------------------------------------------------------------------
puts: ; puts(const u8*)->void
;  12, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64/oscar64/include/stdio.h"
.l4:
15ac : a0 00 __ LDY #$00
15ae : b1 0e __ LDA (P1),y ; (str + 0)
15b0 : d0 01 __ BNE $15b3 ; (puts.s5 + 0)
.s3:
15b2 : 60 __ __ RTS
.s5:
15b3 : e6 0e __ INC P1 ; (str + 0)
15b5 : d0 02 __ BNE $15b9 ; (puts.s7 + 0)
.s6:
15b7 : e6 0f __ INC P2 ; (str + 1)
.s7:
15b9 : 20 bf 15 JSR $15bf ; (putpch.s4 + 0)
15bc : 4c ac 15 JMP $15ac ; (puts.l4 + 0)
--------------------------------------------------------------------
putpch: ; putpch(u8)->void
;  69, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64/oscar64/include/conio.h"
.s4:
15bf : 85 0d __ STA P0 ; (c + 0)
15c1 : ad fe 1d LDA $1dfe ; (giocharmap + 0)
15c4 : f0 32 __ BEQ $15f8 ; (putpch.s5 + 0)
.s6:
15c6 : a5 0d __ LDA P0 ; (c + 0)
15c8 : c9 0a __ CMP #$0a
15ca : d0 04 __ BNE $15d0 ; (putpch.s7 + 0)
.s18:
15cc : a9 0d __ LDA #$0d
15ce : d0 32 __ BNE $1602 ; (putpch.s15 + 0)
.s7:
15d0 : c9 09 __ CMP #$09
15d2 : f0 36 __ BEQ $160a ; (putpch.s16 + 0)
.s8:
15d4 : ad fe 1d LDA $1dfe ; (giocharmap + 0)
15d7 : c9 02 __ CMP #$02
15d9 : 90 1d __ BCC $15f8 ; (putpch.s5 + 0)
.s9:
15db : a5 0d __ LDA P0 ; (c + 0)
15dd : c9 41 __ CMP #$41
15df : 90 17 __ BCC $15f8 ; (putpch.s5 + 0)
.s10:
15e1 : c9 7b __ CMP #$7b
15e3 : b0 13 __ BCS $15f8 ; (putpch.s5 + 0)
.s11:
15e5 : c9 61 __ CMP #$61
15e7 : b0 04 __ BCS $15ed ; (putpch.s13 + 0)
.s12:
15e9 : c9 5b __ CMP #$5b
15eb : b0 0b __ BCS $15f8 ; (putpch.s5 + 0)
.s13:
15ed : 49 20 __ EOR #$20
15ef : 85 0d __ STA P0 ; (c + 0)
15f1 : ad fe 1d LDA $1dfe ; (giocharmap + 0)
15f4 : c9 02 __ CMP #$02
15f6 : f0 06 __ BEQ $15fe ; (putpch.s14 + 0)
.s5:
15f8 : a5 0d __ LDA P0 ; (c + 0)
15fa : 20 d2 ff JSR $ffd2 
.s3:
15fd : 60 __ __ RTS
.s14:
15fe : a5 0d __ LDA P0 ; (c + 0)
1600 : 29 5f __ AND #$5f
.s15:
1602 : 85 43 __ STA T0 + 0 
1604 : a5 43 __ LDA T0 + 0 
1606 : 20 d2 ff JSR $ffd2 
1609 : 60 __ __ RTS
.s16:
160a : a5 d3 __ LDA $d3 
160c : 29 03 __ AND #$03
160e : 85 43 __ STA T0 + 0 
1610 : a9 20 __ LDA #$20
1612 : 85 44 __ STA T1 + 0 
.l17:
1614 : a5 44 __ LDA T1 + 0 
1616 : 20 d2 ff JSR $ffd2 
1619 : e6 43 __ INC T0 + 0 
161b : a5 43 __ LDA T0 + 0 
161d : c9 04 __ CMP #$04
161f : 90 f3 __ BCC $1614 ; (putpch.l17 + 0)
1621 : 60 __ __ RTS
--------------------------------------------------------------------
nformi: ; nformi(const struct sinfo*,u8*,i16,bool)->u8
;  79, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64/oscar64/include/stdio.c"
.s4:
1622 : a9 00 __ LDA #$00
1624 : 85 43 __ STA T5 + 0 
1626 : a0 04 __ LDY #$04
1628 : b1 0d __ LDA (P0),y ; (si + 0)
162a : 85 44 __ STA T6 + 0 
162c : a5 13 __ LDA P6 ; (s + 0)
162e : f0 13 __ BEQ $1643 ; (nformi.s5 + 0)
.s33:
1630 : 24 12 __ BIT P5 ; (v + 1)
1632 : 10 0f __ BPL $1643 ; (nformi.s5 + 0)
.s34:
1634 : 38 __ __ SEC
1635 : a9 00 __ LDA #$00
1637 : e5 11 __ SBC P4 ; (v + 0)
1639 : 85 11 __ STA P4 ; (v + 0)
163b : a9 00 __ LDA #$00
163d : e5 12 __ SBC P5 ; (v + 1)
163f : 85 12 __ STA P5 ; (v + 1)
1641 : e6 43 __ INC T5 + 0 
.s5:
1643 : a9 10 __ LDA #$10
1645 : 85 45 __ STA T7 + 0 
1647 : a5 11 __ LDA P4 ; (v + 0)
1649 : 05 12 __ ORA P5 ; (v + 1)
164b : f0 33 __ BEQ $1680 ; (nformi.s6 + 0)
.s28:
164d : a5 11 __ LDA P4 ; (v + 0)
164f : 85 1b __ STA ACCU + 0 
1651 : a5 12 __ LDA P5 ; (v + 1)
1653 : 85 1c __ STA ACCU + 1 
.l29:
1655 : a5 44 __ LDA T6 + 0 
1657 : 85 03 __ STA WORK + 0 
1659 : a9 00 __ LDA #$00
165b : 85 04 __ STA WORK + 1 
165d : 20 b3 21 JSR $21b3 ; (divmod + 0)
1660 : a5 05 __ LDA WORK + 2 
1662 : c9 0a __ CMP #$0a
1664 : b0 04 __ BCS $166a ; (nformi.s32 + 0)
.s30:
1666 : a9 30 __ LDA #$30
1668 : 90 06 __ BCC $1670 ; (nformi.s31 + 0)
.s32:
166a : a0 03 __ LDY #$03
166c : b1 0d __ LDA (P0),y ; (si + 0)
166e : e9 0a __ SBC #$0a
.s31:
1670 : 18 __ __ CLC
1671 : 65 05 __ ADC WORK + 2 
1673 : a6 45 __ LDX T7 + 0 
1675 : 9d e3 9f STA $9fe3,x ; (si.prefix + 0)
1678 : c6 45 __ DEC T7 + 0 
167a : a5 1b __ LDA ACCU + 0 
167c : 05 1c __ ORA ACCU + 1 
167e : d0 d5 __ BNE $1655 ; (nformi.l29 + 0)
.s6:
1680 : a0 02 __ LDY #$02
1682 : b1 0d __ LDA (P0),y ; (si + 0)
1684 : c9 ff __ CMP #$ff
1686 : d0 04 __ BNE $168c ; (nformi.s27 + 0)
.s7:
1688 : a9 0f __ LDA #$0f
168a : d0 05 __ BNE $1691 ; (nformi.s39 + 0)
.s27:
168c : 38 __ __ SEC
168d : a9 10 __ LDA #$10
168f : f1 0d __ SBC (P0),y ; (si + 0)
.s39:
1691 : c5 45 __ CMP T7 + 0 
1693 : b0 0e __ BCS $16a3 ; (nformi.s8 + 0)
.s26:
1695 : a8 __ __ TAY
1696 : a9 30 __ LDA #$30
.l40:
1698 : a6 45 __ LDX T7 + 0 
169a : 9d e3 9f STA $9fe3,x ; (si.prefix + 0)
169d : c6 45 __ DEC T7 + 0 
169f : c4 45 __ CPY T7 + 0 
16a1 : 90 f5 __ BCC $1698 ; (nformi.l40 + 0)
.s8:
16a3 : a0 07 __ LDY #$07
16a5 : b1 0d __ LDA (P0),y ; (si + 0)
16a7 : f0 1c __ BEQ $16c5 ; (nformi.s9 + 0)
.s24:
16a9 : a5 44 __ LDA T6 + 0 
16ab : c9 10 __ CMP #$10
16ad : d0 16 __ BNE $16c5 ; (nformi.s9 + 0)
.s25:
16af : a0 03 __ LDY #$03
16b1 : b1 0d __ LDA (P0),y ; (si + 0)
16b3 : a8 __ __ TAY
16b4 : a9 30 __ LDA #$30
16b6 : a6 45 __ LDX T7 + 0 
16b8 : 9d e2 9f STA $9fe2,x ; (si.left + 0)
16bb : 98 __ __ TYA
16bc : 69 16 __ ADC #$16
16be : 9d e3 9f STA $9fe3,x ; (si.prefix + 0)
16c1 : ca __ __ DEX
16c2 : ca __ __ DEX
16c3 : 86 45 __ STX T7 + 0 
.s9:
16c5 : a9 00 __ LDA #$00
16c7 : 85 1b __ STA ACCU + 0 
16c9 : a5 43 __ LDA T5 + 0 
16cb : f0 0c __ BEQ $16d9 ; (nformi.s10 + 0)
.s23:
16cd : a9 2d __ LDA #$2d
.s22:
16cf : a6 45 __ LDX T7 + 0 
16d1 : 9d e3 9f STA $9fe3,x ; (si.prefix + 0)
16d4 : c6 45 __ DEC T7 + 0 
16d6 : 4c e3 16 JMP $16e3 ; (nformi.s11 + 0)
.s10:
16d9 : a0 05 __ LDY #$05
16db : b1 0d __ LDA (P0),y ; (si + 0)
16dd : f0 04 __ BEQ $16e3 ; (nformi.s11 + 0)
.s21:
16df : a9 2b __ LDA #$2b
16e1 : d0 ec __ BNE $16cf ; (nformi.s22 + 0)
.s11:
16e3 : a0 06 __ LDY #$06
16e5 : a6 45 __ LDX T7 + 0 
16e7 : b1 0d __ LDA (P0),y ; (si + 0)
16e9 : d0 2b __ BNE $1716 ; (nformi.s17 + 0)
.l12:
16eb : 8a __ __ TXA
16ec : 18 __ __ CLC
16ed : a0 01 __ LDY #$01
16ef : 71 0d __ ADC (P0),y ; (si + 0)
16f1 : b0 04 __ BCS $16f7 ; (nformi.s15 + 0)
.s16:
16f3 : c9 11 __ CMP #$11
16f5 : 90 0a __ BCC $1701 ; (nformi.s13 + 0)
.s15:
16f7 : a0 00 __ LDY #$00
16f9 : b1 0d __ LDA (P0),y ; (si + 0)
16fb : 9d e3 9f STA $9fe3,x ; (si.prefix + 0)
16fe : ca __ __ DEX
16ff : b0 ea __ BCS $16eb ; (nformi.l12 + 0)
.s13:
1701 : e0 10 __ CPX #$10
1703 : b0 0e __ BCS $1713 ; (nformi.s41 + 0)
.s14:
1705 : 88 __ __ DEY
.l37:
1706 : bd e4 9f LDA $9fe4,x ; (buffer[0] + 0)
1709 : 91 0f __ STA (P2),y ; (str + 0)
170b : c8 __ __ INY
170c : e8 __ __ INX
170d : e0 10 __ CPX #$10
170f : 90 f5 __ BCC $1706 ; (nformi.l37 + 0)
.s38:
1711 : 84 1b __ STY ACCU + 0 
.s41:
1713 : a5 1b __ LDA ACCU + 0 
.s3:
1715 : 60 __ __ RTS
.s17:
1716 : e0 10 __ CPX #$10
1718 : b0 1a __ BCS $1734 ; (nformi.l18 + 0)
.s20:
171a : a0 00 __ LDY #$00
.l35:
171c : bd e4 9f LDA $9fe4,x ; (buffer[0] + 0)
171f : 91 0f __ STA (P2),y ; (str + 0)
1721 : c8 __ __ INY
1722 : e8 __ __ INX
1723 : e0 10 __ CPX #$10
1725 : 90 f5 __ BCC $171c ; (nformi.l35 + 0)
.s36:
1727 : 84 1b __ STY ACCU + 0 
1729 : b0 09 __ BCS $1734 ; (nformi.l18 + 0)
.s19:
172b : 88 __ __ DEY
172c : b1 0d __ LDA (P0),y ; (si + 0)
172e : a4 1b __ LDY ACCU + 0 
1730 : 91 0f __ STA (P2),y ; (str + 0)
1732 : e6 1b __ INC ACCU + 0 
.l18:
1734 : a5 1b __ LDA ACCU + 0 
1736 : a0 01 __ LDY #$01
1738 : d1 0d __ CMP (P0),y ; (si + 0)
173a : 90 ef __ BCC $172b ; (nformi.s19 + 0)
173c : 60 __ __ RTS
--------------------------------------------------------------------
nforml: ; nforml(const struct sinfo*,u8*,i32,bool)->u8
; 137, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64/oscar64/include/stdio.c"
.s4:
173d : a9 00 __ LDA #$00
173f : 85 43 __ STA T4 + 0 
1741 : a5 15 __ LDA P8 ; (s + 0)
1743 : f0 1f __ BEQ $1764 ; (nforml.s5 + 0)
.s35:
1745 : 24 14 __ BIT P7 ; (v + 3)
1747 : 10 1b __ BPL $1764 ; (nforml.s5 + 0)
.s36:
1749 : 38 __ __ SEC
174a : a9 00 __ LDA #$00
174c : e5 11 __ SBC P4 ; (v + 0)
174e : 85 11 __ STA P4 ; (v + 0)
1750 : a9 00 __ LDA #$00
1752 : e5 12 __ SBC P5 ; (v + 1)
1754 : 85 12 __ STA P5 ; (v + 1)
1756 : a9 00 __ LDA #$00
1758 : e5 13 __ SBC P6 ; (v + 2)
175a : 85 13 __ STA P6 ; (v + 2)
175c : a9 00 __ LDA #$00
175e : e5 14 __ SBC P7 ; (v + 3)
1760 : 85 14 __ STA P7 ; (v + 3)
1762 : e6 43 __ INC T4 + 0 
.s5:
1764 : a9 10 __ LDA #$10
1766 : 85 44 __ STA T5 + 0 
1768 : a5 14 __ LDA P7 ; (v + 3)
176a : f0 03 __ BEQ $176f ; (nforml.s31 + 0)
176c : 4c 37 18 JMP $1837 ; (nforml.l28 + 0)
.s31:
176f : a5 13 __ LDA P6 ; (v + 2)
1771 : d0 f9 __ BNE $176c ; (nforml.s5 + 8)
.s32:
1773 : a5 12 __ LDA P5 ; (v + 1)
1775 : d0 f5 __ BNE $176c ; (nforml.s5 + 8)
.s33:
1777 : c5 11 __ CMP P4 ; (v + 0)
1779 : 90 f1 __ BCC $176c ; (nforml.s5 + 8)
.s6:
177b : a0 02 __ LDY #$02
177d : b1 0d __ LDA (P0),y ; (si + 0)
177f : c9 ff __ CMP #$ff
1781 : d0 04 __ BNE $1787 ; (nforml.s27 + 0)
.s7:
1783 : a9 0f __ LDA #$0f
1785 : d0 05 __ BNE $178c ; (nforml.s41 + 0)
.s27:
1787 : 38 __ __ SEC
1788 : a9 10 __ LDA #$10
178a : f1 0d __ SBC (P0),y ; (si + 0)
.s41:
178c : c5 44 __ CMP T5 + 0 
178e : b0 0e __ BCS $179e ; (nforml.s8 + 0)
.s26:
1790 : a8 __ __ TAY
1791 : a9 30 __ LDA #$30
.l42:
1793 : a6 44 __ LDX T5 + 0 
1795 : 9d e3 9f STA $9fe3,x ; (si.prefix + 0)
1798 : c6 44 __ DEC T5 + 0 
179a : c4 44 __ CPY T5 + 0 
179c : 90 f5 __ BCC $1793 ; (nforml.l42 + 0)
.s8:
179e : a0 07 __ LDY #$07
17a0 : b1 0d __ LDA (P0),y ; (si + 0)
17a2 : f0 1d __ BEQ $17c1 ; (nforml.s9 + 0)
.s24:
17a4 : a0 04 __ LDY #$04
17a6 : b1 0d __ LDA (P0),y ; (si + 0)
17a8 : c9 10 __ CMP #$10
17aa : d0 15 __ BNE $17c1 ; (nforml.s9 + 0)
.s25:
17ac : 88 __ __ DEY
17ad : b1 0d __ LDA (P0),y ; (si + 0)
17af : a8 __ __ TAY
17b0 : a9 30 __ LDA #$30
17b2 : a6 44 __ LDX T5 + 0 
17b4 : 9d e2 9f STA $9fe2,x ; (si.left + 0)
17b7 : 98 __ __ TYA
17b8 : 69 16 __ ADC #$16
17ba : 9d e3 9f STA $9fe3,x ; (si.prefix + 0)
17bd : ca __ __ DEX
17be : ca __ __ DEX
17bf : 86 44 __ STX T5 + 0 
.s9:
17c1 : a9 00 __ LDA #$00
17c3 : 85 1b __ STA ACCU + 0 
17c5 : a5 43 __ LDA T4 + 0 
17c7 : f0 0c __ BEQ $17d5 ; (nforml.s10 + 0)
.s23:
17c9 : a9 2d __ LDA #$2d
.s22:
17cb : a6 44 __ LDX T5 + 0 
17cd : 9d e3 9f STA $9fe3,x ; (si.prefix + 0)
17d0 : c6 44 __ DEC T5 + 0 
17d2 : 4c df 17 JMP $17df ; (nforml.s11 + 0)
.s10:
17d5 : a0 05 __ LDY #$05
17d7 : b1 0d __ LDA (P0),y ; (si + 0)
17d9 : f0 04 __ BEQ $17df ; (nforml.s11 + 0)
.s21:
17db : a9 2b __ LDA #$2b
17dd : d0 ec __ BNE $17cb ; (nforml.s22 + 0)
.s11:
17df : a6 44 __ LDX T5 + 0 
17e1 : a0 06 __ LDY #$06
17e3 : b1 0d __ LDA (P0),y ; (si + 0)
17e5 : d0 29 __ BNE $1810 ; (nforml.s17 + 0)
.l12:
17e7 : 8a __ __ TXA
17e8 : 18 __ __ CLC
17e9 : a0 01 __ LDY #$01
17eb : 71 0d __ ADC (P0),y ; (si + 0)
17ed : b0 04 __ BCS $17f3 ; (nforml.s15 + 0)
.s16:
17ef : c9 11 __ CMP #$11
17f1 : 90 0a __ BCC $17fd ; (nforml.s13 + 0)
.s15:
17f3 : a0 00 __ LDY #$00
17f5 : b1 0d __ LDA (P0),y ; (si + 0)
17f7 : 9d e3 9f STA $9fe3,x ; (si.prefix + 0)
17fa : ca __ __ DEX
17fb : b0 ea __ BCS $17e7 ; (nforml.l12 + 0)
.s13:
17fd : e0 10 __ CPX #$10
17ff : b0 0e __ BCS $180f ; (nforml.s3 + 0)
.s14:
1801 : 88 __ __ DEY
.l39:
1802 : bd e4 9f LDA $9fe4,x ; (buffer[0] + 0)
1805 : 91 0f __ STA (P2),y ; (str + 0)
1807 : c8 __ __ INY
1808 : e8 __ __ INX
1809 : e0 10 __ CPX #$10
180b : 90 f5 __ BCC $1802 ; (nforml.l39 + 0)
.s40:
180d : 84 1b __ STY ACCU + 0 
.s3:
180f : 60 __ __ RTS
.s17:
1810 : e0 10 __ CPX #$10
1812 : b0 1a __ BCS $182e ; (nforml.l18 + 0)
.s20:
1814 : a0 00 __ LDY #$00
.l37:
1816 : bd e4 9f LDA $9fe4,x ; (buffer[0] + 0)
1819 : 91 0f __ STA (P2),y ; (str + 0)
181b : c8 __ __ INY
181c : e8 __ __ INX
181d : e0 10 __ CPX #$10
181f : 90 f5 __ BCC $1816 ; (nforml.l37 + 0)
.s38:
1821 : 84 1b __ STY ACCU + 0 
1823 : b0 09 __ BCS $182e ; (nforml.l18 + 0)
.s19:
1825 : 88 __ __ DEY
1826 : b1 0d __ LDA (P0),y ; (si + 0)
1828 : a4 1b __ LDY ACCU + 0 
182a : 91 0f __ STA (P2),y ; (str + 0)
182c : e6 1b __ INC ACCU + 0 
.l18:
182e : a5 1b __ LDA ACCU + 0 
1830 : a0 01 __ LDY #$01
1832 : d1 0d __ CMP (P0),y ; (si + 0)
1834 : 90 ef __ BCC $1825 ; (nforml.s19 + 0)
1836 : 60 __ __ RTS
.l28:
1837 : a0 04 __ LDY #$04
1839 : b1 0d __ LDA (P0),y ; (si + 0)
183b : 85 03 __ STA WORK + 0 
183d : a5 11 __ LDA P4 ; (v + 0)
183f : 85 1b __ STA ACCU + 0 
1841 : a5 12 __ LDA P5 ; (v + 1)
1843 : 85 1c __ STA ACCU + 1 
1845 : a5 13 __ LDA P6 ; (v + 2)
1847 : 85 1d __ STA ACCU + 2 
1849 : a5 14 __ LDA P7 ; (v + 3)
184b : 85 1e __ STA ACCU + 3 
184d : a9 00 __ LDA #$00
184f : 85 04 __ STA WORK + 1 
1851 : 85 05 __ STA WORK + 2 
1853 : 85 06 __ STA WORK + 3 
1855 : 20 f4 22 JSR $22f4 ; (divmod32 + 0)
1858 : a5 07 __ LDA WORK + 4 
185a : c9 0a __ CMP #$0a
185c : b0 04 __ BCS $1862 ; (nforml.s34 + 0)
.s29:
185e : a9 30 __ LDA #$30
1860 : 90 06 __ BCC $1868 ; (nforml.s30 + 0)
.s34:
1862 : a0 03 __ LDY #$03
1864 : b1 0d __ LDA (P0),y ; (si + 0)
1866 : e9 0a __ SBC #$0a
.s30:
1868 : 18 __ __ CLC
1869 : 65 07 __ ADC WORK + 4 
186b : a6 44 __ LDX T5 + 0 
186d : 9d e3 9f STA $9fe3,x ; (si.prefix + 0)
1870 : c6 44 __ DEC T5 + 0 
1872 : a5 1b __ LDA ACCU + 0 
1874 : 85 11 __ STA P4 ; (v + 0)
1876 : a5 1c __ LDA ACCU + 1 
1878 : 85 12 __ STA P5 ; (v + 1)
187a : a5 1d __ LDA ACCU + 2 
187c : 85 13 __ STA P6 ; (v + 2)
187e : a5 1e __ LDA ACCU + 3 
1880 : 85 14 __ STA P7 ; (v + 3)
1882 : d0 b3 __ BNE $1837 ; (nforml.l28 + 0)
1884 : 4c 6f 17 JMP $176f ; (nforml.s31 + 0)
--------------------------------------------------------------------
nformf: ; nformf(const struct sinfo*,u8*,float,u8)->u8
; 199, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64/oscar64/include/stdio.c"
.s1:
1887 : a2 03 __ LDX #$03
1889 : b5 53 __ LDA T7 + 0,x 
188b : 9d eb 9f STA $9feb,x ; (nformf@stack + 0)
188e : ca __ __ DEX
188f : 10 f8 __ BPL $1889 ; (nformf.s1 + 2)
.s4:
1891 : a5 16 __ LDA P9 ; (f + 1)
1893 : 85 44 __ STA T0 + 1 
1895 : a5 17 __ LDA P10 ; (f + 2)
1897 : 85 45 __ STA T0 + 2 
1899 : a5 18 __ LDA P11 ; (f + 3)
189b : 29 7f __ AND #$7f
189d : 05 17 __ ORA P10 ; (f + 2)
189f : 05 16 __ ORA P9 ; (f + 1)
18a1 : 05 15 __ ORA P8 ; (f + 0)
18a3 : f0 21 __ BEQ $18c6 ; (nformf.s5 + 0)
.s107:
18a5 : 24 18 __ BIT P11 ; (f + 3)
18a7 : 10 1d __ BPL $18c6 ; (nformf.s5 + 0)
.s106:
18a9 : a9 2d __ LDA #$2d
18ab : a0 00 __ LDY #$00
18ad : 91 13 __ STA (P6),y ; (str + 0)
18af : a5 18 __ LDA P11 ; (f + 3)
18b1 : 49 80 __ EOR #$80
18b3 : 85 10 __ STA P3 
18b5 : 85 18 __ STA P11 ; (f + 3)
18b7 : a5 15 __ LDA P8 ; (f + 0)
18b9 : 85 0d __ STA P0 
18bb : a5 16 __ LDA P9 ; (f + 1)
18bd : 85 0e __ STA P1 
18bf : a5 17 __ LDA P10 ; (f + 2)
18c1 : 85 0f __ STA P2 
18c3 : 4c dd 1d JMP $1ddd ; (nformf.s104 + 0)
.s5:
18c6 : a5 15 __ LDA P8 ; (f + 0)
18c8 : 85 0d __ STA P0 
18ca : a5 16 __ LDA P9 ; (f + 1)
18cc : 85 0e __ STA P1 
18ce : a5 17 __ LDA P10 ; (f + 2)
18d0 : 85 0f __ STA P2 
18d2 : a5 18 __ LDA P11 ; (f + 3)
18d4 : 85 10 __ STA P3 
18d6 : a0 05 __ LDY #$05
18d8 : b1 11 __ LDA (P4),y ; (si + 0)
18da : f0 09 __ BEQ $18e5 ; (nformf.s6 + 0)
.s103:
18dc : a9 2b __ LDA #$2b
18de : a0 00 __ LDY #$00
18e0 : 91 13 __ STA (P6),y ; (str + 0)
18e2 : 4c dd 1d JMP $1ddd ; (nformf.s104 + 0)
.s6:
18e5 : 20 ee 1d JSR $1dee ; (isinf.s4 + 0)
18e8 : a2 00 __ LDX #$00
18ea : 86 54 __ STX T9 + 0 
18ec : a8 __ __ TAY
18ed : f0 05 __ BEQ $18f4 ; (nformf.s7 + 0)
.s101:
18ef : a9 02 __ LDA #$02
18f1 : 4c a4 1d JMP $1da4 ; (nformf.s102 + 0)
.s7:
18f4 : a5 11 __ LDA P4 ; (si + 0)
18f6 : 85 4b __ STA T2 + 0 
18f8 : a5 12 __ LDA P5 ; (si + 1)
18fa : 85 4c __ STA T2 + 1 
18fc : a0 02 __ LDY #$02
18fe : b1 11 __ LDA (P4),y ; (si + 0)
1900 : c9 ff __ CMP #$ff
1902 : d0 02 __ BNE $1906 ; (nformf.s100 + 0)
.s8:
1904 : a9 06 __ LDA #$06
.s100:
1906 : 85 4d __ STA T3 + 0 
1908 : 85 52 __ STA T6 + 0 
190a : a9 00 __ LDA #$00
190c : 85 4f __ STA T4 + 0 
190e : 85 50 __ STA T4 + 1 
1910 : a5 18 __ LDA P11 ; (f + 3)
1912 : 85 46 __ STA T0 + 3 
1914 : 29 7f __ AND #$7f
1916 : 05 17 __ ORA P10 ; (f + 2)
1918 : 05 16 __ ORA P9 ; (f + 1)
191a : a6 15 __ LDX P8 ; (f + 0)
191c : 86 43 __ STX T0 + 0 
191e : 05 15 __ ORA P8 ; (f + 0)
1920 : d0 03 __ BNE $1925 ; (nformf.s67 + 0)
1922 : 4c 59 1a JMP $1a59 ; (nformf.s9 + 0)
.s67:
1925 : a5 18 __ LDA P11 ; (f + 3)
1927 : 10 03 __ BPL $192c ; (nformf.s95 + 0)
1929 : 4c ab 19 JMP $19ab ; (nformf.l80 + 0)
.s95:
192c : c9 44 __ CMP #$44
192e : d0 0d __ BNE $193d ; (nformf.l99 + 0)
.s96:
1930 : a5 17 __ LDA P10 ; (f + 2)
1932 : c9 7a __ CMP #$7a
1934 : d0 07 __ BNE $193d ; (nformf.l99 + 0)
.s97:
1936 : a5 16 __ LDA P9 ; (f + 1)
1938 : d0 03 __ BNE $193d ; (nformf.l99 + 0)
.s98:
193a : 8a __ __ TXA
193b : f0 02 __ BEQ $193f ; (nformf.l90 + 0)
.l99:
193d : 90 54 __ BCC $1993 ; (nformf.s68 + 0)
.l90:
193f : 18 __ __ CLC
1940 : a5 4f __ LDA T4 + 0 
1942 : 69 03 __ ADC #$03
1944 : 85 4f __ STA T4 + 0 
1946 : 90 02 __ BCC $194a ; (nformf.s121 + 0)
.s120:
1948 : e6 50 __ INC T4 + 1 
.s121:
194a : a5 43 __ LDA T0 + 0 
194c : 85 1b __ STA ACCU + 0 
194e : a5 44 __ LDA T0 + 1 
1950 : 85 1c __ STA ACCU + 1 
1952 : a5 45 __ LDA T0 + 2 
1954 : 85 1d __ STA ACCU + 2 
1956 : a5 46 __ LDA T0 + 3 
1958 : 85 1e __ STA ACCU + 3 
195a : a9 00 __ LDA #$00
195c : 85 03 __ STA WORK + 0 
195e : 85 04 __ STA WORK + 1 
1960 : a9 7a __ LDA #$7a
1962 : 85 05 __ STA WORK + 2 
1964 : a9 44 __ LDA #$44
1966 : 85 06 __ STA WORK + 3 
1968 : 20 e5 1e JSR $1ee5 ; (freg + 20)
196b : 20 cb 20 JSR $20cb ; (crt_fdiv + 0)
196e : a5 1b __ LDA ACCU + 0 
1970 : 85 43 __ STA T0 + 0 
1972 : a5 1c __ LDA ACCU + 1 
1974 : 85 44 __ STA T0 + 1 
1976 : a6 1d __ LDX ACCU + 2 
1978 : 86 45 __ STX T0 + 2 
197a : a5 1e __ LDA ACCU + 3 
197c : 85 46 __ STA T0 + 3 
197e : 30 13 __ BMI $1993 ; (nformf.s68 + 0)
.s91:
1980 : c9 44 __ CMP #$44
1982 : d0 b9 __ BNE $193d ; (nformf.l99 + 0)
.s92:
1984 : e0 7a __ CPX #$7a
1986 : d0 b5 __ BNE $193d ; (nformf.l99 + 0)
.s93:
1988 : a5 1c __ LDA ACCU + 1 
198a : 38 __ __ SEC
198b : d0 b0 __ BNE $193d ; (nformf.l99 + 0)
.s94:
198d : a5 1b __ LDA ACCU + 0 
198f : f0 ae __ BEQ $193f ; (nformf.l90 + 0)
1991 : d0 aa __ BNE $193d ; (nformf.l99 + 0)
.s68:
1993 : a5 46 __ LDA T0 + 3 
1995 : 30 14 __ BMI $19ab ; (nformf.l80 + 0)
.s86:
1997 : c9 3f __ CMP #$3f
1999 : d0 0e __ BNE $19a9 ; (nformf.s85 + 0)
.s87:
199b : a5 45 __ LDA T0 + 2 
199d : c9 80 __ CMP #$80
199f : d0 08 __ BNE $19a9 ; (nformf.s85 + 0)
.s88:
19a1 : a5 44 __ LDA T0 + 1 
19a3 : d0 04 __ BNE $19a9 ; (nformf.s85 + 0)
.s89:
19a5 : a5 43 __ LDA T0 + 0 
19a7 : f0 49 __ BEQ $19f2 ; (nformf.s69 + 0)
.s85:
19a9 : b0 47 __ BCS $19f2 ; (nformf.s69 + 0)
.l80:
19ab : 38 __ __ SEC
19ac : a5 4f __ LDA T4 + 0 
19ae : e9 03 __ SBC #$03
19b0 : 85 4f __ STA T4 + 0 
19b2 : b0 02 __ BCS $19b6 ; (nformf.s116 + 0)
.s115:
19b4 : c6 50 __ DEC T4 + 1 
.s116:
19b6 : a9 00 __ LDA #$00
19b8 : 85 1b __ STA ACCU + 0 
19ba : 85 1c __ STA ACCU + 1 
19bc : a9 7a __ LDA #$7a
19be : 85 1d __ STA ACCU + 2 
19c0 : a9 44 __ LDA #$44
19c2 : 85 1e __ STA ACCU + 3 
19c4 : a2 43 __ LDX #$43
19c6 : 20 d5 1e JSR $1ed5 ; (freg + 4)
19c9 : 20 03 20 JSR $2003 ; (crt_fmul + 0)
19cc : a5 1b __ LDA ACCU + 0 
19ce : 85 43 __ STA T0 + 0 
19d0 : a5 1c __ LDA ACCU + 1 
19d2 : 85 44 __ STA T0 + 1 
19d4 : a6 1d __ LDX ACCU + 2 
19d6 : 86 45 __ STX T0 + 2 
19d8 : a5 1e __ LDA ACCU + 3 
19da : 85 46 __ STA T0 + 3 
19dc : 30 cd __ BMI $19ab ; (nformf.l80 + 0)
.s81:
19de : c9 3f __ CMP #$3f
19e0 : 90 c9 __ BCC $19ab ; (nformf.l80 + 0)
.s122:
19e2 : d0 0e __ BNE $19f2 ; (nformf.s69 + 0)
.s82:
19e4 : e0 80 __ CPX #$80
19e6 : 90 c3 __ BCC $19ab ; (nformf.l80 + 0)
.s123:
19e8 : d0 08 __ BNE $19f2 ; (nformf.s69 + 0)
.s83:
19ea : a5 1c __ LDA ACCU + 1 
19ec : d0 bb __ BNE $19a9 ; (nformf.s85 + 0)
.s84:
19ee : a5 1b __ LDA ACCU + 0 
19f0 : d0 b7 __ BNE $19a9 ; (nformf.s85 + 0)
.s69:
19f2 : a5 46 __ LDA T0 + 3 
19f4 : 30 63 __ BMI $1a59 ; (nformf.s9 + 0)
.s75:
19f6 : c9 41 __ CMP #$41
19f8 : d0 0e __ BNE $1a08 ; (nformf.l79 + 0)
.s76:
19fa : a5 45 __ LDA T0 + 2 
19fc : c9 20 __ CMP #$20
19fe : d0 08 __ BNE $1a08 ; (nformf.l79 + 0)
.s77:
1a00 : a5 44 __ LDA T0 + 1 
1a02 : d0 04 __ BNE $1a08 ; (nformf.l79 + 0)
.s78:
1a04 : a5 43 __ LDA T0 + 0 
1a06 : f0 02 __ BEQ $1a0a ; (nformf.l70 + 0)
.l79:
1a08 : 90 4f __ BCC $1a59 ; (nformf.s9 + 0)
.l70:
1a0a : e6 4f __ INC T4 + 0 
1a0c : d0 02 __ BNE $1a10 ; (nformf.s119 + 0)
.s118:
1a0e : e6 50 __ INC T4 + 1 
.s119:
1a10 : a5 43 __ LDA T0 + 0 
1a12 : 85 1b __ STA ACCU + 0 
1a14 : a5 44 __ LDA T0 + 1 
1a16 : 85 1c __ STA ACCU + 1 
1a18 : a5 45 __ LDA T0 + 2 
1a1a : 85 1d __ STA ACCU + 2 
1a1c : a5 46 __ LDA T0 + 3 
1a1e : 85 1e __ STA ACCU + 3 
1a20 : a9 00 __ LDA #$00
1a22 : 85 03 __ STA WORK + 0 
1a24 : 85 04 __ STA WORK + 1 
1a26 : a9 20 __ LDA #$20
1a28 : 85 05 __ STA WORK + 2 
1a2a : a9 41 __ LDA #$41
1a2c : 85 06 __ STA WORK + 3 
1a2e : 20 e5 1e JSR $1ee5 ; (freg + 20)
1a31 : 20 cb 20 JSR $20cb ; (crt_fdiv + 0)
1a34 : a5 1b __ LDA ACCU + 0 
1a36 : 85 43 __ STA T0 + 0 
1a38 : a5 1c __ LDA ACCU + 1 
1a3a : 85 44 __ STA T0 + 1 
1a3c : a6 1d __ LDX ACCU + 2 
1a3e : 86 45 __ STX T0 + 2 
1a40 : a5 1e __ LDA ACCU + 3 
1a42 : 85 46 __ STA T0 + 3 
1a44 : 30 13 __ BMI $1a59 ; (nformf.s9 + 0)
.s71:
1a46 : c9 41 __ CMP #$41
1a48 : d0 be __ BNE $1a08 ; (nformf.l79 + 0)
.s72:
1a4a : e0 20 __ CPX #$20
1a4c : d0 ba __ BNE $1a08 ; (nformf.l79 + 0)
.s73:
1a4e : a5 1c __ LDA ACCU + 1 
1a50 : 38 __ __ SEC
1a51 : d0 b5 __ BNE $1a08 ; (nformf.l79 + 0)
.s74:
1a53 : a5 1b __ LDA ACCU + 0 
1a55 : f0 b3 __ BEQ $1a0a ; (nformf.l70 + 0)
1a57 : d0 af __ BNE $1a08 ; (nformf.l79 + 0)
.s9:
1a59 : ad f4 9f LDA $9ff4 ; (sstack + 0)
1a5c : c9 65 __ CMP #$65
1a5e : d0 04 __ BNE $1a64 ; (nformf.s11 + 0)
.s10:
1a60 : a9 01 __ LDA #$01
1a62 : d0 02 __ BNE $1a66 ; (nformf.s12 + 0)
.s11:
1a64 : a9 00 __ LDA #$00
.s12:
1a66 : 85 55 __ STA T10 + 0 
1a68 : a6 4d __ LDX T3 + 0 
1a6a : e8 __ __ INX
1a6b : 86 51 __ STX T5 + 0 
1a6d : ad f4 9f LDA $9ff4 ; (sstack + 0)
1a70 : c9 67 __ CMP #$67
1a72 : d0 13 __ BNE $1a87 ; (nformf.s13 + 0)
.s63:
1a74 : a5 50 __ LDA T4 + 1 
1a76 : 30 08 __ BMI $1a80 ; (nformf.s64 + 0)
.s66:
1a78 : d0 06 __ BNE $1a80 ; (nformf.s64 + 0)
.s65:
1a7a : a5 4f __ LDA T4 + 0 
1a7c : c9 04 __ CMP #$04
1a7e : 90 07 __ BCC $1a87 ; (nformf.s13 + 0)
.s64:
1a80 : a9 01 __ LDA #$01
1a82 : 85 55 __ STA T10 + 0 
1a84 : 4c 0a 1d JMP $1d0a ; (nformf.s53 + 0)
.s13:
1a87 : a5 55 __ LDA T10 + 0 
1a89 : d0 f9 __ BNE $1a84 ; (nformf.s64 + 4)
.s14:
1a8b : 24 50 __ BIT T4 + 1 
1a8d : 10 43 __ BPL $1ad2 ; (nformf.s15 + 0)
.s52:
1a8f : a5 43 __ LDA T0 + 0 
1a91 : 85 1b __ STA ACCU + 0 
1a93 : a5 44 __ LDA T0 + 1 
1a95 : 85 1c __ STA ACCU + 1 
1a97 : a5 45 __ LDA T0 + 2 
1a99 : 85 1d __ STA ACCU + 2 
1a9b : a5 46 __ LDA T0 + 3 
1a9d : 85 1e __ STA ACCU + 3 
.l108:
1a9f : a9 00 __ LDA #$00
1aa1 : 85 03 __ STA WORK + 0 
1aa3 : 85 04 __ STA WORK + 1 
1aa5 : a9 20 __ LDA #$20
1aa7 : 85 05 __ STA WORK + 2 
1aa9 : a9 41 __ LDA #$41
1aab : 85 06 __ STA WORK + 3 
1aad : 20 e5 1e JSR $1ee5 ; (freg + 20)
1ab0 : 20 cb 20 JSR $20cb ; (crt_fdiv + 0)
1ab3 : 18 __ __ CLC
1ab4 : a5 4f __ LDA T4 + 0 
1ab6 : 69 01 __ ADC #$01
1ab8 : 85 4f __ STA T4 + 0 
1aba : a5 50 __ LDA T4 + 1 
1abc : 69 00 __ ADC #$00
1abe : 85 50 __ STA T4 + 1 
1ac0 : 30 dd __ BMI $1a9f ; (nformf.l108 + 0)
.s109:
1ac2 : a5 1e __ LDA ACCU + 3 
1ac4 : 85 46 __ STA T0 + 3 
1ac6 : a5 1d __ LDA ACCU + 2 
1ac8 : 85 45 __ STA T0 + 2 
1aca : a5 1c __ LDA ACCU + 1 
1acc : 85 44 __ STA T0 + 1 
1ace : a5 1b __ LDA ACCU + 0 
1ad0 : 85 43 __ STA T0 + 0 
.s15:
1ad2 : 18 __ __ CLC
1ad3 : a5 4d __ LDA T3 + 0 
1ad5 : 65 4f __ ADC T4 + 0 
1ad7 : 18 __ __ CLC
1ad8 : 69 01 __ ADC #$01
1ada : 85 51 __ STA T5 + 0 
1adc : c9 07 __ CMP #$07
1ade : 90 14 __ BCC $1af4 ; (nformf.s51 + 0)
.s16:
1ae0 : ad f3 23 LDA $23f3 ; (fround5[0] + 24)
1ae3 : 85 47 __ STA T1 + 0 
1ae5 : ad f4 23 LDA $23f4 ; (fround5[0] + 25)
1ae8 : 85 48 __ STA T1 + 1 
1aea : ad f5 23 LDA $23f5 ; (fround5[0] + 26)
1aed : 85 49 __ STA T1 + 2 
1aef : ad f6 23 LDA $23f6 ; (fround5[0] + 27)
1af2 : b0 15 __ BCS $1b09 ; (nformf.s17 + 0)
.s51:
1af4 : 0a __ __ ASL
1af5 : 0a __ __ ASL
1af6 : aa __ __ TAX
1af7 : bd d7 23 LDA $23d7,x ; (divmod32 + 227)
1afa : 85 47 __ STA T1 + 0 
1afc : bd d8 23 LDA $23d8,x ; (divmod32 + 228)
1aff : 85 48 __ STA T1 + 1 
1b01 : bd d9 23 LDA $23d9,x ; (divmod32 + 229)
1b04 : 85 49 __ STA T1 + 2 
1b06 : bd da 23 LDA $23da,x ; (divmod32 + 230)
.s17:
1b09 : 85 4a __ STA T1 + 3 
1b0b : a5 43 __ LDA T0 + 0 
1b0d : 85 1b __ STA ACCU + 0 
1b0f : a5 44 __ LDA T0 + 1 
1b11 : 85 1c __ STA ACCU + 1 
1b13 : a5 45 __ LDA T0 + 2 
1b15 : 85 1d __ STA ACCU + 2 
1b17 : a5 46 __ LDA T0 + 3 
1b19 : 85 1e __ STA ACCU + 3 
1b1b : a2 47 __ LDX #$47
1b1d : 20 d5 1e JSR $1ed5 ; (freg + 4)
1b20 : 20 1c 1f JSR $1f1c ; (faddsub + 6)
1b23 : a5 1c __ LDA ACCU + 1 
1b25 : 85 16 __ STA P9 ; (f + 1)
1b27 : a5 1d __ LDA ACCU + 2 
1b29 : 85 17 __ STA P10 ; (f + 2)
1b2b : a6 1b __ LDX ACCU + 0 
1b2d : a5 1e __ LDA ACCU + 3 
1b2f : 85 18 __ STA P11 ; (f + 3)
1b31 : 30 3a __ BMI $1b6d ; (nformf.s18 + 0)
.s46:
1b33 : c9 41 __ CMP #$41
1b35 : d0 0d __ BNE $1b44 ; (nformf.s50 + 0)
.s47:
1b37 : a5 17 __ LDA P10 ; (f + 2)
1b39 : c9 20 __ CMP #$20
1b3b : d0 07 __ BNE $1b44 ; (nformf.s50 + 0)
.s48:
1b3d : a5 16 __ LDA P9 ; (f + 1)
1b3f : d0 03 __ BNE $1b44 ; (nformf.s50 + 0)
.s49:
1b41 : 8a __ __ TXA
1b42 : f0 02 __ BEQ $1b46 ; (nformf.s45 + 0)
.s50:
1b44 : 90 27 __ BCC $1b6d ; (nformf.s18 + 0)
.s45:
1b46 : a9 00 __ LDA #$00
1b48 : 85 03 __ STA WORK + 0 
1b4a : 85 04 __ STA WORK + 1 
1b4c : a9 20 __ LDA #$20
1b4e : 85 05 __ STA WORK + 2 
1b50 : a9 41 __ LDA #$41
1b52 : 85 06 __ STA WORK + 3 
1b54 : 20 e5 1e JSR $1ee5 ; (freg + 20)
1b57 : 20 cb 20 JSR $20cb ; (crt_fdiv + 0)
1b5a : a5 1c __ LDA ACCU + 1 
1b5c : 85 16 __ STA P9 ; (f + 1)
1b5e : a5 1d __ LDA ACCU + 2 
1b60 : 85 17 __ STA P10 ; (f + 2)
1b62 : a5 1e __ LDA ACCU + 3 
1b64 : 85 18 __ STA P11 ; (f + 3)
1b66 : a6 4d __ LDX T3 + 0 
1b68 : ca __ __ DEX
1b69 : 86 52 __ STX T6 + 0 
1b6b : a6 1b __ LDX ACCU + 0 
.s18:
1b6d : 38 __ __ SEC
1b6e : a5 51 __ LDA T5 + 0 
1b70 : e5 52 __ SBC T6 + 0 
1b72 : 85 4d __ STA T3 + 0 
1b74 : a5 51 __ LDA T5 + 0 
1b76 : c9 15 __ CMP #$15
1b78 : 90 04 __ BCC $1b7e ; (nformf.s19 + 0)
.s44:
1b7a : a9 14 __ LDA #$14
1b7c : 85 51 __ STA T5 + 0 
.s19:
1b7e : a5 4d __ LDA T3 + 0 
1b80 : d0 08 __ BNE $1b8a ; (nformf.s21 + 0)
.s20:
1b82 : a9 30 __ LDA #$30
1b84 : a4 54 __ LDY T9 + 0 
1b86 : 91 13 __ STA (P6),y ; (str + 0)
1b88 : e6 54 __ INC T9 + 0 
.s21:
1b8a : a9 00 __ LDA #$00
1b8c : 85 56 __ STA T11 + 0 
1b8e : c5 4d __ CMP T3 + 0 
1b90 : f0 6f __ BEQ $1c01 ; (nformf.l43 + 0)
.s23:
1b92 : c9 07 __ CMP #$07
1b94 : 90 04 __ BCC $1b9a ; (nformf.s24 + 0)
.l42:
1b96 : a9 30 __ LDA #$30
1b98 : b0 55 __ BCS $1bef ; (nformf.l25 + 0)
.s24:
1b9a : 86 1b __ STX ACCU + 0 
1b9c : 86 43 __ STX T0 + 0 
1b9e : a5 16 __ LDA P9 ; (f + 1)
1ba0 : 85 1c __ STA ACCU + 1 
1ba2 : 85 44 __ STA T0 + 1 
1ba4 : a5 17 __ LDA P10 ; (f + 2)
1ba6 : 85 1d __ STA ACCU + 2 
1ba8 : 85 45 __ STA T0 + 2 
1baa : a5 18 __ LDA P11 ; (f + 3)
1bac : 85 1e __ STA ACCU + 3 
1bae : 85 46 __ STA T0 + 3 
1bb0 : 20 61 22 JSR $2261 ; (f32_to_i16 + 0)
1bb3 : a5 1b __ LDA ACCU + 0 
1bb5 : 85 53 __ STA T7 + 0 
1bb7 : 20 ad 22 JSR $22ad ; (sint16_to_float + 0)
1bba : a2 43 __ LDX #$43
1bbc : 20 d5 1e JSR $1ed5 ; (freg + 4)
1bbf : a5 1e __ LDA ACCU + 3 
1bc1 : 49 80 __ EOR #$80
1bc3 : 85 1e __ STA ACCU + 3 
1bc5 : 20 1c 1f JSR $1f1c ; (faddsub + 6)
1bc8 : a9 00 __ LDA #$00
1bca : 85 03 __ STA WORK + 0 
1bcc : 85 04 __ STA WORK + 1 
1bce : a9 20 __ LDA #$20
1bd0 : 85 05 __ STA WORK + 2 
1bd2 : a9 41 __ LDA #$41
1bd4 : 85 06 __ STA WORK + 3 
1bd6 : 20 e5 1e JSR $1ee5 ; (freg + 20)
1bd9 : 20 03 20 JSR $2003 ; (crt_fmul + 0)
1bdc : a5 1c __ LDA ACCU + 1 
1bde : 85 16 __ STA P9 ; (f + 1)
1be0 : a5 1d __ LDA ACCU + 2 
1be2 : 85 17 __ STA P10 ; (f + 2)
1be4 : a5 1e __ LDA ACCU + 3 
1be6 : 85 18 __ STA P11 ; (f + 3)
1be8 : 18 __ __ CLC
1be9 : a5 53 __ LDA T7 + 0 
1beb : 69 30 __ ADC #$30
1bed : a6 1b __ LDX ACCU + 0 
.l25:
1bef : a4 54 __ LDY T9 + 0 
1bf1 : 91 13 __ STA (P6),y ; (str + 0)
1bf3 : e6 54 __ INC T9 + 0 
1bf5 : e6 56 __ INC T11 + 0 
1bf7 : a5 56 __ LDA T11 + 0 
1bf9 : c5 51 __ CMP T5 + 0 
1bfb : b0 14 __ BCS $1c11 ; (nformf.s26 + 0)
.s22:
1bfd : c5 4d __ CMP T3 + 0 
1bff : d0 91 __ BNE $1b92 ; (nformf.s23 + 0)
.l43:
1c01 : a9 2e __ LDA #$2e
1c03 : a4 54 __ LDY T9 + 0 
1c05 : 91 13 __ STA (P6),y ; (str + 0)
1c07 : e6 54 __ INC T9 + 0 
1c09 : a5 56 __ LDA T11 + 0 
1c0b : c9 07 __ CMP #$07
1c0d : 90 8b __ BCC $1b9a ; (nformf.s24 + 0)
1c0f : b0 85 __ BCS $1b96 ; (nformf.l42 + 0)
.s26:
1c11 : a5 55 __ LDA T10 + 0 
1c13 : f0 66 __ BEQ $1c7b ; (nformf.s124 + 0)
.s38:
1c15 : a0 03 __ LDY #$03
1c17 : b1 4b __ LDA (T2 + 0),y 
1c19 : 69 03 __ ADC #$03
1c1b : a4 54 __ LDY T9 + 0 
1c1d : 91 13 __ STA (P6),y ; (str + 0)
1c1f : c8 __ __ INY
1c20 : 84 54 __ STY T9 + 0 
1c22 : 24 50 __ BIT T4 + 1 
1c24 : 30 06 __ BMI $1c2c ; (nformf.s41 + 0)
.s39:
1c26 : a9 2b __ LDA #$2b
1c28 : 91 13 __ STA (P6),y ; (str + 0)
1c2a : d0 11 __ BNE $1c3d ; (nformf.s40 + 0)
.s41:
1c2c : a9 2d __ LDA #$2d
1c2e : 91 13 __ STA (P6),y ; (str + 0)
1c30 : 38 __ __ SEC
1c31 : a9 00 __ LDA #$00
1c33 : e5 4f __ SBC T4 + 0 
1c35 : 85 4f __ STA T4 + 0 
1c37 : a9 00 __ LDA #$00
1c39 : e5 50 __ SBC T4 + 1 
1c3b : 85 50 __ STA T4 + 1 
.s40:
1c3d : e6 54 __ INC T9 + 0 
1c3f : a5 4f __ LDA T4 + 0 
1c41 : 85 1b __ STA ACCU + 0 
1c43 : a5 50 __ LDA T4 + 1 
1c45 : 85 1c __ STA ACCU + 1 
1c47 : a9 0a __ LDA #$0a
1c49 : 85 03 __ STA WORK + 0 
1c4b : a9 00 __ LDA #$00
1c4d : 85 04 __ STA WORK + 1 
1c4f : 20 79 21 JSR $2179 ; (divs16 + 0)
1c52 : 18 __ __ CLC
1c53 : a5 1b __ LDA ACCU + 0 
1c55 : 69 30 __ ADC #$30
1c57 : a4 54 __ LDY T9 + 0 
1c59 : 91 13 __ STA (P6),y ; (str + 0)
1c5b : e6 54 __ INC T9 + 0 
1c5d : a5 4f __ LDA T4 + 0 
1c5f : 85 1b __ STA ACCU + 0 
1c61 : a5 50 __ LDA T4 + 1 
1c63 : 85 1c __ STA ACCU + 1 
1c65 : a9 0a __ LDA #$0a
1c67 : 85 03 __ STA WORK + 0 
1c69 : a9 00 __ LDA #$00
1c6b : 85 04 __ STA WORK + 1 
1c6d : 20 34 22 JSR $2234 ; (mods16 + 0)
1c70 : 18 __ __ CLC
1c71 : a5 05 __ LDA WORK + 2 
1c73 : 69 30 __ ADC #$30
1c75 : a4 54 __ LDY T9 + 0 
1c77 : 91 13 __ STA (P6),y ; (str + 0)
1c79 : e6 54 __ INC T9 + 0 
.s124:
1c7b : a5 54 __ LDA T9 + 0 
.s27:
1c7d : a0 01 __ LDY #$01
1c7f : d1 11 __ CMP (P4),y ; (si + 0)
1c81 : b0 6b __ BCS $1cee ; (nformf.s3 + 0)
.s28:
1c83 : a0 06 __ LDY #$06
1c85 : b1 11 __ LDA (P4),y ; (si + 0)
1c87 : f0 04 __ BEQ $1c8d ; (nformf.s29 + 0)
.s110:
1c89 : a6 54 __ LDX T9 + 0 
1c8b : 90 6e __ BCC $1cfb ; (nformf.l36 + 0)
.s29:
1c8d : a5 54 __ LDA T9 + 0 
1c8f : f0 3e __ BEQ $1ccf ; (nformf.s30 + 0)
.s35:
1c91 : e9 00 __ SBC #$00
1c93 : a8 __ __ TAY
1c94 : a9 00 __ LDA #$00
1c96 : e9 00 __ SBC #$00
1c98 : aa __ __ TAX
1c99 : 98 __ __ TYA
1c9a : 18 __ __ CLC
1c9b : 65 13 __ ADC P6 ; (str + 0)
1c9d : 85 47 __ STA T1 + 0 
1c9f : 8a __ __ TXA
1ca0 : 65 14 __ ADC P7 ; (str + 1)
1ca2 : 85 48 __ STA T1 + 1 
1ca4 : a9 01 __ LDA #$01
1ca6 : 85 4b __ STA T2 + 0 
1ca8 : a6 14 __ LDX P7 ; (str + 1)
1caa : 38 __ __ SEC
.l111:
1cab : a0 01 __ LDY #$01
1cad : b1 11 __ LDA (P4),y ; (si + 0)
1caf : e5 4b __ SBC T2 + 0 
1cb1 : 85 4d __ STA T3 + 0 
1cb3 : 8a __ __ TXA
1cb4 : 69 ff __ ADC #$ff
1cb6 : 85 4e __ STA T3 + 1 
1cb8 : 88 __ __ DEY
1cb9 : b1 47 __ LDA (T1 + 0),y 
1cbb : a4 13 __ LDY P6 ; (str + 0)
1cbd : 91 4d __ STA (T3 + 0),y 
1cbf : a5 47 __ LDA T1 + 0 
1cc1 : d0 02 __ BNE $1cc5 ; (nformf.s114 + 0)
.s113:
1cc3 : c6 48 __ DEC T1 + 1 
.s114:
1cc5 : c6 47 __ DEC T1 + 0 
1cc7 : e6 4b __ INC T2 + 0 
1cc9 : a5 54 __ LDA T9 + 0 
1ccb : c5 4b __ CMP T2 + 0 
1ccd : b0 dc __ BCS $1cab ; (nformf.l111 + 0)
.s30:
1ccf : a9 00 __ LDA #$00
1cd1 : 85 4d __ STA T3 + 0 
1cd3 : 90 08 __ BCC $1cdd ; (nformf.l31 + 0)
.s33:
1cd5 : a9 20 __ LDA #$20
1cd7 : a4 4d __ LDY T3 + 0 
1cd9 : 91 13 __ STA (P6),y ; (str + 0)
1cdb : e6 4d __ INC T3 + 0 
.l31:
1cdd : a0 01 __ LDY #$01
1cdf : b1 11 __ LDA (P4),y ; (si + 0)
1ce1 : 38 __ __ SEC
1ce2 : e5 54 __ SBC T9 + 0 
1ce4 : 90 ef __ BCC $1cd5 ; (nformf.s33 + 0)
.s34:
1ce6 : c5 4d __ CMP T3 + 0 
1ce8 : 90 02 __ BCC $1cec ; (nformf.s32 + 0)
.s112:
1cea : d0 e9 __ BNE $1cd5 ; (nformf.s33 + 0)
.s32:
1cec : b1 11 __ LDA (P4),y ; (si + 0)
.s3:
1cee : 85 1b __ STA ACCU + 0 
1cf0 : a2 03 __ LDX #$03
1cf2 : bd eb 9f LDA $9feb,x ; (nformf@stack + 0)
1cf5 : 95 53 __ STA T7 + 0,x 
1cf7 : ca __ __ DEX
1cf8 : 10 f8 __ BPL $1cf2 ; (nformf.s3 + 4)
1cfa : 60 __ __ RTS
.l36:
1cfb : 8a __ __ TXA
1cfc : a0 01 __ LDY #$01
1cfe : d1 11 __ CMP (P4),y ; (si + 0)
1d00 : b0 ea __ BCS $1cec ; (nformf.s32 + 0)
.s37:
1d02 : a8 __ __ TAY
1d03 : a9 20 __ LDA #$20
1d05 : 91 13 __ STA (P6),y ; (str + 0)
1d07 : e8 __ __ INX
1d08 : 90 f1 __ BCC $1cfb ; (nformf.l36 + 0)
.s53:
1d0a : a5 51 __ LDA T5 + 0 
1d0c : c9 07 __ CMP #$07
1d0e : 90 14 __ BCC $1d24 ; (nformf.s62 + 0)
.s54:
1d10 : ad f3 23 LDA $23f3 ; (fround5[0] + 24)
1d13 : 85 47 __ STA T1 + 0 
1d15 : ad f4 23 LDA $23f4 ; (fround5[0] + 25)
1d18 : 85 48 __ STA T1 + 1 
1d1a : ad f5 23 LDA $23f5 ; (fround5[0] + 26)
1d1d : 85 49 __ STA T1 + 2 
1d1f : ad f6 23 LDA $23f6 ; (fround5[0] + 27)
1d22 : b0 15 __ BCS $1d39 ; (nformf.s55 + 0)
.s62:
1d24 : 0a __ __ ASL
1d25 : 0a __ __ ASL
1d26 : aa __ __ TAX
1d27 : bd d7 23 LDA $23d7,x ; (divmod32 + 227)
1d2a : 85 47 __ STA T1 + 0 
1d2c : bd d8 23 LDA $23d8,x ; (divmod32 + 228)
1d2f : 85 48 __ STA T1 + 1 
1d31 : bd d9 23 LDA $23d9,x ; (divmod32 + 229)
1d34 : 85 49 __ STA T1 + 2 
1d36 : bd da 23 LDA $23da,x ; (divmod32 + 230)
.s55:
1d39 : 85 4a __ STA T1 + 3 
1d3b : a5 43 __ LDA T0 + 0 
1d3d : 85 1b __ STA ACCU + 0 
1d3f : a5 44 __ LDA T0 + 1 
1d41 : 85 1c __ STA ACCU + 1 
1d43 : a5 45 __ LDA T0 + 2 
1d45 : 85 1d __ STA ACCU + 2 
1d47 : a5 46 __ LDA T0 + 3 
1d49 : 85 1e __ STA ACCU + 3 
1d4b : a2 47 __ LDX #$47
1d4d : 20 d5 1e JSR $1ed5 ; (freg + 4)
1d50 : 20 1c 1f JSR $1f1c ; (faddsub + 6)
1d53 : a5 1c __ LDA ACCU + 1 
1d55 : 85 16 __ STA P9 ; (f + 1)
1d57 : a5 1d __ LDA ACCU + 2 
1d59 : 85 17 __ STA P10 ; (f + 2)
1d5b : a6 1b __ LDX ACCU + 0 
1d5d : a5 1e __ LDA ACCU + 3 
1d5f : 85 18 __ STA P11 ; (f + 3)
1d61 : 10 03 __ BPL $1d66 ; (nformf.s57 + 0)
1d63 : 4c 6d 1b JMP $1b6d ; (nformf.s18 + 0)
.s57:
1d66 : c9 41 __ CMP #$41
1d68 : d0 0d __ BNE $1d77 ; (nformf.s61 + 0)
.s58:
1d6a : a5 17 __ LDA P10 ; (f + 2)
1d6c : c9 20 __ CMP #$20
1d6e : d0 07 __ BNE $1d77 ; (nformf.s61 + 0)
.s59:
1d70 : a5 16 __ LDA P9 ; (f + 1)
1d72 : d0 03 __ BNE $1d77 ; (nformf.s61 + 0)
.s60:
1d74 : 8a __ __ TXA
1d75 : f0 02 __ BEQ $1d79 ; (nformf.s56 + 0)
.s61:
1d77 : 90 ea __ BCC $1d63 ; (nformf.s55 + 42)
.s56:
1d79 : a9 00 __ LDA #$00
1d7b : 85 03 __ STA WORK + 0 
1d7d : 85 04 __ STA WORK + 1 
1d7f : a9 20 __ LDA #$20
1d81 : 85 05 __ STA WORK + 2 
1d83 : a9 41 __ LDA #$41
1d85 : 85 06 __ STA WORK + 3 
1d87 : 20 e5 1e JSR $1ee5 ; (freg + 20)
1d8a : 20 cb 20 JSR $20cb ; (crt_fdiv + 0)
1d8d : a5 1c __ LDA ACCU + 1 
1d8f : 85 16 __ STA P9 ; (f + 1)
1d91 : a5 1d __ LDA ACCU + 2 
1d93 : 85 17 __ STA P10 ; (f + 2)
1d95 : a5 1e __ LDA ACCU + 3 
1d97 : 85 18 __ STA P11 ; (f + 3)
1d99 : a6 1b __ LDX ACCU + 0 
1d9b : e6 4f __ INC T4 + 0 
1d9d : d0 c4 __ BNE $1d63 ; (nformf.s55 + 42)
.s117:
1d9f : e6 50 __ INC T4 + 1 
1da1 : 4c 6d 1b JMP $1b6d ; (nformf.s18 + 0)
.s102:
1da4 : 85 47 __ STA T1 + 0 
1da6 : 8a __ __ TXA
1da7 : 18 __ __ CLC
1da8 : 65 13 __ ADC P6 ; (str + 0)
1daa : 85 43 __ STA T0 + 0 
1dac : a5 14 __ LDA P7 ; (str + 1)
1dae : 69 00 __ ADC #$00
1db0 : 85 44 __ STA T0 + 1 
1db2 : a0 03 __ LDY #$03
1db4 : b1 11 __ LDA (P4),y ; (si + 0)
1db6 : 18 __ __ CLC
1db7 : 69 08 __ ADC #$08
1db9 : a0 00 __ LDY #$00
1dbb : 91 43 __ STA (T0 + 0),y 
1dbd : 18 __ __ CLC
1dbe : a0 03 __ LDY #$03
1dc0 : b1 11 __ LDA (P4),y ; (si + 0)
1dc2 : 69 0d __ ADC #$0d
1dc4 : a0 01 __ LDY #$01
1dc6 : 91 43 __ STA (T0 + 0),y 
1dc8 : a0 03 __ LDY #$03
1dca : b1 11 __ LDA (P4),y ; (si + 0)
1dcc : 18 __ __ CLC
1dcd : 69 05 __ ADC #$05
1dcf : a4 47 __ LDY T1 + 0 
1dd1 : 91 13 __ STA (P6),y ; (str + 0)
1dd3 : 18 __ __ CLC
1dd4 : a5 54 __ LDA T9 + 0 
1dd6 : 69 03 __ ADC #$03
1dd8 : 85 54 __ STA T9 + 0 
1dda : 4c 7d 1c JMP $1c7d ; (nformf.s27 + 0)
.s104:
1ddd : 20 ee 1d JSR $1dee ; (isinf.s4 + 0)
1de0 : a2 01 __ LDX #$01
1de2 : 86 54 __ STX T9 + 0 
1de4 : a8 __ __ TAY
1de5 : d0 03 __ BNE $1dea ; (nformf.s105 + 0)
1de7 : 4c f4 18 JMP $18f4 ; (nformf.s7 + 0)
.s105:
1dea : a9 03 __ LDA #$03
1dec : d0 b6 __ BNE $1da4 ; (nformf.s102 + 0)
--------------------------------------------------------------------
isinf: ; isinf(float)->bool
;  26, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64/oscar64/include/math.h"
.s4:
1dee : 06 0f __ ASL P2 ; (f + 2)
1df0 : a5 10 __ LDA P3 ; (f + 3)
1df2 : 2a __ __ ROL
1df3 : c9 ff __ CMP #$ff
1df5 : d0 03 __ BNE $1dfa ; (isinf.s6 + 0)
.s5:
1df7 : a9 01 __ LDA #$01
1df9 : 60 __ __ RTS
.s6:
1dfa : a9 00 __ LDA #$00
.s3:
1dfc : 60 __ __ RTS
--------------------------------------------------------------------
spentry:
1dfd : __ __ __ BYT 00                                              : .
--------------------------------------------------------------------
giocharmap:
1dfe : __ __ __ BYT 01                                              : .
--------------------------------------------------------------------
1e00 : __ __ __ BYT 20 50 52 45 53 53 20 53 50 41 43 45 20 54 4f 20 :  PRESS SPACE TO 
1e10 : __ __ __ BYT 4a 4f 55 53 54 20 00                            : JOUST .
--------------------------------------------------------------------
1e17 : __ __ __ BYT 20 20 20 20 20 20 20 20 20 20 20 20 20 20 20 20 :                 
1e27 : __ __ __ BYT 20 20 20 20 20 20 00                            :       .
--------------------------------------------------------------------
get_map: ; get_map(i16,i16)->u8
;  87, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64Cprograms/joust.c"
.s4:
1e2e : a4 0e __ LDY P1 ; (f_x + 1)
1e30 : a6 10 __ LDX P3 ; (f_y + 1)
1e32 : 86 1b __ STX ACCU + 0 
1e34 : 98 __ __ TYA
1e35 : 10 07 __ BPL $1e3e ; (get_map.s5 + 0)
.s12:
1e37 : a0 00 __ LDY #$00
.s6:
1e39 : 8a __ __ TXA
1e3a : 30 0a __ BMI $1e46 ; (get_map.s10 + 0)
1e3c : 10 29 __ BPL $1e67 ; (get_map.s7 + 0)
.s5:
1e3e : c0 28 __ CPY #$28
1e40 : 90 f7 __ BCC $1e39 ; (get_map.s6 + 0)
.s11:
1e42 : a0 27 __ LDY #$27
1e44 : b0 f3 __ BCS $1e39 ; (get_map.s6 + 0)
.s10:
1e46 : a9 00 __ LDA #$00
.s13:
1e48 : 85 1b __ STA ACCU + 0 
.s8:
1e4a : 0a __ __ ASL
1e4b : 0a __ __ ASL
1e4c : 65 1b __ ADC ACCU + 0 
1e4e : 0a __ __ ASL
1e4f : 0a __ __ ASL
1e50 : 85 1b __ STA ACCU + 0 
1e52 : a9 00 __ LDA #$00
1e54 : 2a __ __ ROL
1e55 : 06 1b __ ASL ACCU + 0 
1e57 : 2a __ __ ROL
1e58 : aa __ __ TAX
1e59 : a9 11 __ LDA #$11
1e5b : 65 1b __ ADC ACCU + 0 
1e5d : 85 1b __ STA ACCU + 0 
1e5f : 8a __ __ TXA
1e60 : 69 24 __ ADC #$24
1e62 : 85 1c __ STA ACCU + 1 
1e64 : b1 1b __ LDA (ACCU + 0),y 
.s3:
1e66 : 60 __ __ RTS
.s7:
1e67 : c9 19 __ CMP #$19
1e69 : 90 df __ BCC $1e4a ; (get_map.s8 + 0)
.s9:
1e6b : a9 18 __ LDA #$18
1e6d : b0 d9 __ BCS $1e48 ; (get_map.s13 + 0)
--------------------------------------------------------------------
rand: ; rand()->u16
;  68, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64/oscar64/include/stdlib.h"
.s4:
1e6f : ad f8 23 LDA $23f8 ; (seed + 1)
1e72 : 4a __ __ LSR
1e73 : ad f7 23 LDA $23f7 ; (seed + 0)
1e76 : 6a __ __ ROR
1e77 : aa __ __ TAX
1e78 : a9 00 __ LDA #$00
1e7a : 6a __ __ ROR
1e7b : 4d f7 23 EOR $23f7 ; (seed + 0)
1e7e : 85 1b __ STA ACCU + 0 
1e80 : 8a __ __ TXA
1e81 : 4d f8 23 EOR $23f8 ; (seed + 1)
1e84 : 85 1c __ STA ACCU + 1 
1e86 : 4a __ __ LSR
1e87 : 45 1b __ EOR ACCU + 0 
1e89 : 8d f7 23 STA $23f7 ; (seed + 0)
1e8c : 85 1b __ STA ACCU + 0 
1e8e : 45 1c __ EOR ACCU + 1 
1e90 : 8d f8 23 STA $23f8 ; (seed + 1)
1e93 : 85 1c __ STA ACCU + 1 
.s3:
1e95 : 60 __ __ RTS
--------------------------------------------------------------------
wait_frames: ; wait_frames(i16)->void
;  78, "/home/amigojapan/Documents/GitHub/BASIC/BASICPROGRAMS/oscar64Cprograms/joust.c"
.s4:
1e96 : a5 0e __ LDA P1 ; (frames + 1)
1e98 : 30 04 __ BMI $1e9e ; (wait_frames.s3 + 0)
.s7:
1e9a : 05 0d __ ORA P0 ; (frames + 0)
1e9c : d0 01 __ BNE $1e9f ; (wait_frames.s10 + 0)
.s3:
1e9e : 60 __ __ RTS
.s10:
1e9f : a4 0e __ LDY P1 ; (frames + 1)
.l5:
1ea1 : a9 fa __ LDA #$fa
.l8:
1ea3 : cd 12 d0 CMP $d012 
1ea6 : d0 fb __ BNE $1ea3 ; (wait_frames.l8 + 0)
.l9:
1ea8 : cd 12 d0 CMP $d012 
1eab : f0 fb __ BEQ $1ea8 ; (wait_frames.l9 + 0)
.s6:
1ead : a5 0d __ LDA P0 ; (frames + 0)
1eaf : d0 01 __ BNE $1eb2 ; (wait_frames.s12 + 0)
.s11:
1eb1 : 88 __ __ DEY
.s12:
1eb2 : c6 0d __ DEC P0 ; (frames + 0)
1eb4 : d0 eb __ BNE $1ea1 ; (wait_frames.l5 + 0)
.s13:
1eb6 : 98 __ __ TYA
1eb7 : d0 e8 __ BNE $1ea1 ; (wait_frames.l5 + 0)
1eb9 : 60 __ __ RTS
--------------------------------------------------------------------
1eba : __ __ __ BYT 20 47 41 4d 45 20 4f 56 45 52 20 00             :  GAME OVER .
--------------------------------------------------------------------
1ec6 : __ __ __ BYT 20 59 4f 55 20 57 49 4e 21 20 00                :  YOU WIN! .
--------------------------------------------------------------------
freg: ; freg
1ed1 : b1 19 __ LDA (IP + 0),y 
1ed3 : c8 __ __ INY
1ed4 : aa __ __ TAX
1ed5 : b5 00 __ LDA $00,x 
1ed7 : 85 03 __ STA WORK + 0 
1ed9 : b5 01 __ LDA $01,x 
1edb : 85 04 __ STA WORK + 1 
1edd : b5 02 __ LDA $02,x 
1edf : 85 05 __ STA WORK + 2 
1ee1 : b5 03 __ LDA WORK + 0,x 
1ee3 : 85 06 __ STA WORK + 3 
1ee5 : a5 05 __ LDA WORK + 2 
1ee7 : 0a __ __ ASL
1ee8 : a5 06 __ LDA WORK + 3 
1eea : 2a __ __ ROL
1eeb : 85 08 __ STA WORK + 5 
1eed : f0 06 __ BEQ $1ef5 ; (freg + 36)
1eef : a5 05 __ LDA WORK + 2 
1ef1 : 09 80 __ ORA #$80
1ef3 : 85 05 __ STA WORK + 2 
1ef5 : a5 1d __ LDA ACCU + 2 
1ef7 : 0a __ __ ASL
1ef8 : a5 1e __ LDA ACCU + 3 
1efa : 2a __ __ ROL
1efb : 85 07 __ STA WORK + 4 
1efd : f0 06 __ BEQ $1f05 ; (freg + 52)
1eff : a5 1d __ LDA ACCU + 2 
1f01 : 09 80 __ ORA #$80
1f03 : 85 1d __ STA ACCU + 2 
1f05 : 60 __ __ RTS
1f06 : 06 1e __ ASL ACCU + 3 
1f08 : a5 07 __ LDA WORK + 4 
1f0a : 6a __ __ ROR
1f0b : 85 1e __ STA ACCU + 3 
1f0d : b0 06 __ BCS $1f15 ; (freg + 68)
1f0f : a5 1d __ LDA ACCU + 2 
1f11 : 29 7f __ AND #$7f
1f13 : 85 1d __ STA ACCU + 2 
1f15 : 60 __ __ RTS
--------------------------------------------------------------------
faddsub: ; faddsub
1f16 : a5 06 __ LDA WORK + 3 
1f18 : 49 80 __ EOR #$80
1f1a : 85 06 __ STA WORK + 3 
1f1c : a9 ff __ LDA #$ff
1f1e : c5 07 __ CMP WORK + 4 
1f20 : f0 04 __ BEQ $1f26 ; (faddsub + 16)
1f22 : c5 08 __ CMP WORK + 5 
1f24 : d0 11 __ BNE $1f37 ; (faddsub + 33)
1f26 : a5 1e __ LDA ACCU + 3 
1f28 : 09 7f __ ORA #$7f
1f2a : 85 1e __ STA ACCU + 3 
1f2c : a9 80 __ LDA #$80
1f2e : 85 1d __ STA ACCU + 2 
1f30 : a9 00 __ LDA #$00
1f32 : 85 1b __ STA ACCU + 0 
1f34 : 85 1c __ STA ACCU + 1 
1f36 : 60 __ __ RTS
1f37 : 38 __ __ SEC
1f38 : a5 07 __ LDA WORK + 4 
1f3a : e5 08 __ SBC WORK + 5 
1f3c : f0 38 __ BEQ $1f76 ; (faddsub + 96)
1f3e : aa __ __ TAX
1f3f : b0 25 __ BCS $1f66 ; (faddsub + 80)
1f41 : e0 e9 __ CPX #$e9
1f43 : b0 0e __ BCS $1f53 ; (faddsub + 61)
1f45 : a5 08 __ LDA WORK + 5 
1f47 : 85 07 __ STA WORK + 4 
1f49 : a9 00 __ LDA #$00
1f4b : 85 1b __ STA ACCU + 0 
1f4d : 85 1c __ STA ACCU + 1 
1f4f : 85 1d __ STA ACCU + 2 
1f51 : f0 23 __ BEQ $1f76 ; (faddsub + 96)
1f53 : a5 1d __ LDA ACCU + 2 
1f55 : 4a __ __ LSR
1f56 : 66 1c __ ROR ACCU + 1 
1f58 : 66 1b __ ROR ACCU + 0 
1f5a : e8 __ __ INX
1f5b : d0 f8 __ BNE $1f55 ; (faddsub + 63)
1f5d : 85 1d __ STA ACCU + 2 
1f5f : a5 08 __ LDA WORK + 5 
1f61 : 85 07 __ STA WORK + 4 
1f63 : 4c 76 1f JMP $1f76 ; (faddsub + 96)
1f66 : e0 18 __ CPX #$18
1f68 : b0 33 __ BCS $1f9d ; (faddsub + 135)
1f6a : a5 05 __ LDA WORK + 2 
1f6c : 4a __ __ LSR
1f6d : 66 04 __ ROR WORK + 1 
1f6f : 66 03 __ ROR WORK + 0 
1f71 : ca __ __ DEX
1f72 : d0 f8 __ BNE $1f6c ; (faddsub + 86)
1f74 : 85 05 __ STA WORK + 2 
1f76 : a5 1e __ LDA ACCU + 3 
1f78 : 29 80 __ AND #$80
1f7a : 85 1e __ STA ACCU + 3 
1f7c : 45 06 __ EOR WORK + 3 
1f7e : 30 31 __ BMI $1fb1 ; (faddsub + 155)
1f80 : 18 __ __ CLC
1f81 : a5 1b __ LDA ACCU + 0 
1f83 : 65 03 __ ADC WORK + 0 
1f85 : 85 1b __ STA ACCU + 0 
1f87 : a5 1c __ LDA ACCU + 1 
1f89 : 65 04 __ ADC WORK + 1 
1f8b : 85 1c __ STA ACCU + 1 
1f8d : a5 1d __ LDA ACCU + 2 
1f8f : 65 05 __ ADC WORK + 2 
1f91 : 85 1d __ STA ACCU + 2 
1f93 : 90 08 __ BCC $1f9d ; (faddsub + 135)
1f95 : 66 1d __ ROR ACCU + 2 
1f97 : 66 1c __ ROR ACCU + 1 
1f99 : 66 1b __ ROR ACCU + 0 
1f9b : e6 07 __ INC WORK + 4 
1f9d : a5 07 __ LDA WORK + 4 
1f9f : c9 ff __ CMP #$ff
1fa1 : f0 83 __ BEQ $1f26 ; (faddsub + 16)
1fa3 : 4a __ __ LSR
1fa4 : 05 1e __ ORA ACCU + 3 
1fa6 : 85 1e __ STA ACCU + 3 
1fa8 : b0 06 __ BCS $1fb0 ; (faddsub + 154)
1faa : a5 1d __ LDA ACCU + 2 
1fac : 29 7f __ AND #$7f
1fae : 85 1d __ STA ACCU + 2 
1fb0 : 60 __ __ RTS
1fb1 : 38 __ __ SEC
1fb2 : a5 1b __ LDA ACCU + 0 
1fb4 : e5 03 __ SBC WORK + 0 
1fb6 : 85 1b __ STA ACCU + 0 
1fb8 : a5 1c __ LDA ACCU + 1 
1fba : e5 04 __ SBC WORK + 1 
1fbc : 85 1c __ STA ACCU + 1 
1fbe : a5 1d __ LDA ACCU + 2 
1fc0 : e5 05 __ SBC WORK + 2 
1fc2 : 85 1d __ STA ACCU + 2 
1fc4 : b0 19 __ BCS $1fdf ; (faddsub + 201)
1fc6 : 38 __ __ SEC
1fc7 : a9 00 __ LDA #$00
1fc9 : e5 1b __ SBC ACCU + 0 
1fcb : 85 1b __ STA ACCU + 0 
1fcd : a9 00 __ LDA #$00
1fcf : e5 1c __ SBC ACCU + 1 
1fd1 : 85 1c __ STA ACCU + 1 
1fd3 : a9 00 __ LDA #$00
1fd5 : e5 1d __ SBC ACCU + 2 
1fd7 : 85 1d __ STA ACCU + 2 
1fd9 : a5 1e __ LDA ACCU + 3 
1fdb : 49 80 __ EOR #$80
1fdd : 85 1e __ STA ACCU + 3 
1fdf : a5 1d __ LDA ACCU + 2 
1fe1 : 30 ba __ BMI $1f9d ; (faddsub + 135)
1fe3 : 05 1c __ ORA ACCU + 1 
1fe5 : 05 1b __ ORA ACCU + 0 
1fe7 : f0 0f __ BEQ $1ff8 ; (faddsub + 226)
1fe9 : c6 07 __ DEC WORK + 4 
1feb : f0 0b __ BEQ $1ff8 ; (faddsub + 226)
1fed : 06 1b __ ASL ACCU + 0 
1fef : 26 1c __ ROL ACCU + 1 
1ff1 : 26 1d __ ROL ACCU + 2 
1ff3 : 10 f4 __ BPL $1fe9 ; (faddsub + 211)
1ff5 : 4c 9d 1f JMP $1f9d ; (faddsub + 135)
1ff8 : a9 00 __ LDA #$00
1ffa : 85 1b __ STA ACCU + 0 
1ffc : 85 1c __ STA ACCU + 1 
1ffe : 85 1d __ STA ACCU + 2 
2000 : 85 1e __ STA ACCU + 3 
2002 : 60 __ __ RTS
--------------------------------------------------------------------
crt_fmul: ; crt_fmul
2003 : a5 1b __ LDA ACCU + 0 
2005 : 05 1c __ ORA ACCU + 1 
2007 : 05 1d __ ORA ACCU + 2 
2009 : f0 0e __ BEQ $2019 ; (crt_fmul + 22)
200b : a5 03 __ LDA WORK + 0 
200d : 05 04 __ ORA WORK + 1 
200f : 05 05 __ ORA WORK + 2 
2011 : d0 09 __ BNE $201c ; (crt_fmul + 25)
2013 : 85 1b __ STA ACCU + 0 
2015 : 85 1c __ STA ACCU + 1 
2017 : 85 1d __ STA ACCU + 2 
2019 : 85 1e __ STA ACCU + 3 
201b : 60 __ __ RTS
201c : a5 1e __ LDA ACCU + 3 
201e : 45 06 __ EOR WORK + 3 
2020 : 29 80 __ AND #$80
2022 : 85 1e __ STA ACCU + 3 
2024 : a9 ff __ LDA #$ff
2026 : c5 07 __ CMP WORK + 4 
2028 : f0 42 __ BEQ $206c ; (crt_fmul + 105)
202a : c5 08 __ CMP WORK + 5 
202c : f0 3e __ BEQ $206c ; (crt_fmul + 105)
202e : a9 00 __ LDA #$00
2030 : 85 09 __ STA WORK + 6 
2032 : 85 0a __ STA WORK + 7 
2034 : 85 0b __ STA WORK + 8 
2036 : a4 1b __ LDY ACCU + 0 
2038 : a5 03 __ LDA WORK + 0 
203a : d0 06 __ BNE $2042 ; (crt_fmul + 63)
203c : a5 04 __ LDA WORK + 1 
203e : f0 0a __ BEQ $204a ; (crt_fmul + 71)
2040 : d0 05 __ BNE $2047 ; (crt_fmul + 68)
2042 : 20 9d 20 JSR $209d ; (crt_fmul8 + 0)
2045 : a5 04 __ LDA WORK + 1 
2047 : 20 9d 20 JSR $209d ; (crt_fmul8 + 0)
204a : a5 05 __ LDA WORK + 2 
204c : 20 9d 20 JSR $209d ; (crt_fmul8 + 0)
204f : 38 __ __ SEC
2050 : a5 0b __ LDA WORK + 8 
2052 : 30 06 __ BMI $205a ; (crt_fmul + 87)
2054 : 06 09 __ ASL WORK + 6 
2056 : 26 0a __ ROL WORK + 7 
2058 : 2a __ __ ROL
2059 : 18 __ __ CLC
205a : 29 7f __ AND #$7f
205c : 85 0b __ STA WORK + 8 
205e : a5 07 __ LDA WORK + 4 
2060 : 65 08 __ ADC WORK + 5 
2062 : 90 19 __ BCC $207d ; (crt_fmul + 122)
2064 : e9 7f __ SBC #$7f
2066 : b0 04 __ BCS $206c ; (crt_fmul + 105)
2068 : c9 ff __ CMP #$ff
206a : d0 15 __ BNE $2081 ; (crt_fmul + 126)
206c : a5 1e __ LDA ACCU + 3 
206e : 09 7f __ ORA #$7f
2070 : 85 1e __ STA ACCU + 3 
2072 : a9 80 __ LDA #$80
2074 : 85 1d __ STA ACCU + 2 
2076 : a9 00 __ LDA #$00
2078 : 85 1b __ STA ACCU + 0 
207a : 85 1c __ STA ACCU + 1 
207c : 60 __ __ RTS
207d : e9 7e __ SBC #$7e
207f : 90 15 __ BCC $2096 ; (crt_fmul + 147)
2081 : 4a __ __ LSR
2082 : 05 1e __ ORA ACCU + 3 
2084 : 85 1e __ STA ACCU + 3 
2086 : a9 00 __ LDA #$00
2088 : 6a __ __ ROR
2089 : 05 0b __ ORA WORK + 8 
208b : 85 1d __ STA ACCU + 2 
208d : a5 0a __ LDA WORK + 7 
208f : 85 1c __ STA ACCU + 1 
2091 : a5 09 __ LDA WORK + 6 
2093 : 85 1b __ STA ACCU + 0 
2095 : 60 __ __ RTS
2096 : a9 00 __ LDA #$00
2098 : 85 1e __ STA ACCU + 3 
209a : f0 d8 __ BEQ $2074 ; (crt_fmul + 113)
209c : 60 __ __ RTS
--------------------------------------------------------------------
crt_fmul8: ; crt_fmul8
209d : 38 __ __ SEC
209e : 6a __ __ ROR
209f : 90 1e __ BCC $20bf ; (crt_fmul8 + 34)
20a1 : aa __ __ TAX
20a2 : 18 __ __ CLC
20a3 : 98 __ __ TYA
20a4 : 65 09 __ ADC WORK + 6 
20a6 : 85 09 __ STA WORK + 6 
20a8 : a5 0a __ LDA WORK + 7 
20aa : 65 1c __ ADC ACCU + 1 
20ac : 85 0a __ STA WORK + 7 
20ae : a5 0b __ LDA WORK + 8 
20b0 : 65 1d __ ADC ACCU + 2 
20b2 : 6a __ __ ROR
20b3 : 85 0b __ STA WORK + 8 
20b5 : 8a __ __ TXA
20b6 : 66 0a __ ROR WORK + 7 
20b8 : 66 09 __ ROR WORK + 6 
20ba : 4a __ __ LSR
20bb : f0 0d __ BEQ $20ca ; (crt_fmul8 + 45)
20bd : b0 e2 __ BCS $20a1 ; (crt_fmul8 + 4)
20bf : 66 0b __ ROR WORK + 8 
20c1 : 66 0a __ ROR WORK + 7 
20c3 : 66 09 __ ROR WORK + 6 
20c5 : 4a __ __ LSR
20c6 : 90 f7 __ BCC $20bf ; (crt_fmul8 + 34)
20c8 : d0 d7 __ BNE $20a1 ; (crt_fmul8 + 4)
20ca : 60 __ __ RTS
--------------------------------------------------------------------
crt_fdiv: ; crt_fdiv
20cb : a5 1b __ LDA ACCU + 0 
20cd : 05 1c __ ORA ACCU + 1 
20cf : 05 1d __ ORA ACCU + 2 
20d1 : d0 03 __ BNE $20d6 ; (crt_fdiv + 11)
20d3 : 85 1e __ STA ACCU + 3 
20d5 : 60 __ __ RTS
20d6 : a5 1e __ LDA ACCU + 3 
20d8 : 45 06 __ EOR WORK + 3 
20da : 29 80 __ AND #$80
20dc : 85 1e __ STA ACCU + 3 
20de : a5 08 __ LDA WORK + 5 
20e0 : f0 62 __ BEQ $2144 ; (crt_fdiv + 121)
20e2 : a5 07 __ LDA WORK + 4 
20e4 : c9 ff __ CMP #$ff
20e6 : f0 5c __ BEQ $2144 ; (crt_fdiv + 121)
20e8 : a9 00 __ LDA #$00
20ea : 85 09 __ STA WORK + 6 
20ec : 85 0a __ STA WORK + 7 
20ee : 85 0b __ STA WORK + 8 
20f0 : a2 18 __ LDX #$18
20f2 : a5 1b __ LDA ACCU + 0 
20f4 : c5 03 __ CMP WORK + 0 
20f6 : a5 1c __ LDA ACCU + 1 
20f8 : e5 04 __ SBC WORK + 1 
20fa : a5 1d __ LDA ACCU + 2 
20fc : e5 05 __ SBC WORK + 2 
20fe : 90 13 __ BCC $2113 ; (crt_fdiv + 72)
2100 : a5 1b __ LDA ACCU + 0 
2102 : e5 03 __ SBC WORK + 0 
2104 : 85 1b __ STA ACCU + 0 
2106 : a5 1c __ LDA ACCU + 1 
2108 : e5 04 __ SBC WORK + 1 
210a : 85 1c __ STA ACCU + 1 
210c : a5 1d __ LDA ACCU + 2 
210e : e5 05 __ SBC WORK + 2 
2110 : 85 1d __ STA ACCU + 2 
2112 : 38 __ __ SEC
2113 : 26 09 __ ROL WORK + 6 
2115 : 26 0a __ ROL WORK + 7 
2117 : 26 0b __ ROL WORK + 8 
2119 : ca __ __ DEX
211a : f0 0a __ BEQ $2126 ; (crt_fdiv + 91)
211c : 06 1b __ ASL ACCU + 0 
211e : 26 1c __ ROL ACCU + 1 
2120 : 26 1d __ ROL ACCU + 2 
2122 : b0 dc __ BCS $2100 ; (crt_fdiv + 53)
2124 : 90 cc __ BCC $20f2 ; (crt_fdiv + 39)
2126 : 38 __ __ SEC
2127 : a5 0b __ LDA WORK + 8 
2129 : 30 06 __ BMI $2131 ; (crt_fdiv + 102)
212b : 06 09 __ ASL WORK + 6 
212d : 26 0a __ ROL WORK + 7 
212f : 2a __ __ ROL
2130 : 18 __ __ CLC
2131 : 29 7f __ AND #$7f
2133 : 85 0b __ STA WORK + 8 
2135 : a5 07 __ LDA WORK + 4 
2137 : e5 08 __ SBC WORK + 5 
2139 : 90 1a __ BCC $2155 ; (crt_fdiv + 138)
213b : 18 __ __ CLC
213c : 69 7f __ ADC #$7f
213e : b0 04 __ BCS $2144 ; (crt_fdiv + 121)
2140 : c9 ff __ CMP #$ff
2142 : d0 15 __ BNE $2159 ; (crt_fdiv + 142)
2144 : a5 1e __ LDA ACCU + 3 
2146 : 09 7f __ ORA #$7f
2148 : 85 1e __ STA ACCU + 3 
214a : a9 80 __ LDA #$80
214c : 85 1d __ STA ACCU + 2 
214e : a9 00 __ LDA #$00
2150 : 85 1c __ STA ACCU + 1 
2152 : 85 1b __ STA ACCU + 0 
2154 : 60 __ __ RTS
2155 : 69 7f __ ADC #$7f
2157 : 90 15 __ BCC $216e ; (crt_fdiv + 163)
2159 : 4a __ __ LSR
215a : 05 1e __ ORA ACCU + 3 
215c : 85 1e __ STA ACCU + 3 
215e : a9 00 __ LDA #$00
2160 : 6a __ __ ROR
2161 : 05 0b __ ORA WORK + 8 
2163 : 85 1d __ STA ACCU + 2 
2165 : a5 0a __ LDA WORK + 7 
2167 : 85 1c __ STA ACCU + 1 
2169 : a5 09 __ LDA WORK + 6 
216b : 85 1b __ STA ACCU + 0 
216d : 60 __ __ RTS
216e : a9 00 __ LDA #$00
2170 : 85 1e __ STA ACCU + 3 
2172 : 85 1d __ STA ACCU + 2 
2174 : 85 1c __ STA ACCU + 1 
2176 : 85 1b __ STA ACCU + 0 
2178 : 60 __ __ RTS
--------------------------------------------------------------------
divs16: ; divs16
2179 : 24 1c __ BIT ACCU + 1 
217b : 10 0d __ BPL $218a ; (divs16 + 17)
217d : 20 97 21 JSR $2197 ; (negaccu + 0)
2180 : 24 04 __ BIT WORK + 1 
2182 : 10 0d __ BPL $2191 ; (divs16 + 24)
2184 : 20 a5 21 JSR $21a5 ; (negtmp + 0)
2187 : 4c b3 21 JMP $21b3 ; (divmod + 0)
218a : 24 04 __ BIT WORK + 1 
218c : 10 f9 __ BPL $2187 ; (divs16 + 14)
218e : 20 a5 21 JSR $21a5 ; (negtmp + 0)
2191 : 20 b3 21 JSR $21b3 ; (divmod + 0)
2194 : 4c 97 21 JMP $2197 ; (negaccu + 0)
--------------------------------------------------------------------
negaccu: ; negaccu
2197 : 38 __ __ SEC
2198 : a9 00 __ LDA #$00
219a : e5 1b __ SBC ACCU + 0 
219c : 85 1b __ STA ACCU + 0 
219e : a9 00 __ LDA #$00
21a0 : e5 1c __ SBC ACCU + 1 
21a2 : 85 1c __ STA ACCU + 1 
21a4 : 60 __ __ RTS
--------------------------------------------------------------------
negtmp: ; negtmp
21a5 : 38 __ __ SEC
21a6 : a9 00 __ LDA #$00
21a8 : e5 03 __ SBC WORK + 0 
21aa : 85 03 __ STA WORK + 0 
21ac : a9 00 __ LDA #$00
21ae : e5 04 __ SBC WORK + 1 
21b0 : 85 04 __ STA WORK + 1 
21b2 : 60 __ __ RTS
--------------------------------------------------------------------
divmod: ; divmod
21b3 : a5 1c __ LDA ACCU + 1 
21b5 : d0 31 __ BNE $21e8 ; (divmod + 53)
21b7 : a5 04 __ LDA WORK + 1 
21b9 : d0 1e __ BNE $21d9 ; (divmod + 38)
21bb : 85 06 __ STA WORK + 3 
21bd : a2 04 __ LDX #$04
21bf : 06 1b __ ASL ACCU + 0 
21c1 : 2a __ __ ROL
21c2 : c5 03 __ CMP WORK + 0 
21c4 : 90 02 __ BCC $21c8 ; (divmod + 21)
21c6 : e5 03 __ SBC WORK + 0 
21c8 : 26 1b __ ROL ACCU + 0 
21ca : 2a __ __ ROL
21cb : c5 03 __ CMP WORK + 0 
21cd : 90 02 __ BCC $21d1 ; (divmod + 30)
21cf : e5 03 __ SBC WORK + 0 
21d1 : 26 1b __ ROL ACCU + 0 
21d3 : ca __ __ DEX
21d4 : d0 eb __ BNE $21c1 ; (divmod + 14)
21d6 : 85 05 __ STA WORK + 2 
21d8 : 60 __ __ RTS
21d9 : a5 1b __ LDA ACCU + 0 
21db : 85 05 __ STA WORK + 2 
21dd : a5 1c __ LDA ACCU + 1 
21df : 85 06 __ STA WORK + 3 
21e1 : a9 00 __ LDA #$00
21e3 : 85 1b __ STA ACCU + 0 
21e5 : 85 1c __ STA ACCU + 1 
21e7 : 60 __ __ RTS
21e8 : a5 04 __ LDA WORK + 1 
21ea : d0 1f __ BNE $220b ; (divmod + 88)
21ec : a5 03 __ LDA WORK + 0 
21ee : 30 1b __ BMI $220b ; (divmod + 88)
21f0 : a9 00 __ LDA #$00
21f2 : 85 06 __ STA WORK + 3 
21f4 : a2 10 __ LDX #$10
21f6 : 06 1b __ ASL ACCU + 0 
21f8 : 26 1c __ ROL ACCU + 1 
21fa : 2a __ __ ROL
21fb : c5 03 __ CMP WORK + 0 
21fd : 90 02 __ BCC $2201 ; (divmod + 78)
21ff : e5 03 __ SBC WORK + 0 
2201 : 26 1b __ ROL ACCU + 0 
2203 : 26 1c __ ROL ACCU + 1 
2205 : ca __ __ DEX
2206 : d0 f2 __ BNE $21fa ; (divmod + 71)
2208 : 85 05 __ STA WORK + 2 
220a : 60 __ __ RTS
220b : a9 00 __ LDA #$00
220d : 85 05 __ STA WORK + 2 
220f : 85 06 __ STA WORK + 3 
2211 : a0 10 __ LDY #$10
2213 : 18 __ __ CLC
2214 : 26 1b __ ROL ACCU + 0 
2216 : 26 1c __ ROL ACCU + 1 
2218 : 26 05 __ ROL WORK + 2 
221a : 26 06 __ ROL WORK + 3 
221c : 38 __ __ SEC
221d : a5 05 __ LDA WORK + 2 
221f : e5 03 __ SBC WORK + 0 
2221 : aa __ __ TAX
2222 : a5 06 __ LDA WORK + 3 
2224 : e5 04 __ SBC WORK + 1 
2226 : 90 04 __ BCC $222c ; (divmod + 121)
2228 : 86 05 __ STX WORK + 2 
222a : 85 06 __ STA WORK + 3 
222c : 88 __ __ DEY
222d : d0 e5 __ BNE $2214 ; (divmod + 97)
222f : 26 1b __ ROL ACCU + 0 
2231 : 26 1c __ ROL ACCU + 1 
2233 : 60 __ __ RTS
--------------------------------------------------------------------
mods16: ; mods16
2234 : 24 1c __ BIT ACCU + 1 
2236 : 10 10 __ BPL $2248 ; (mods16 + 20)
2238 : 20 97 21 JSR $2197 ; (negaccu + 0)
223b : 24 04 __ BIT WORK + 1 
223d : 10 03 __ BPL $2242 ; (mods16 + 14)
223f : 20 a5 21 JSR $21a5 ; (negtmp + 0)
2242 : 20 b3 21 JSR $21b3 ; (divmod + 0)
2245 : 4c 53 22 JMP $2253 ; (negtmpb + 0)
2248 : 24 04 __ BIT WORK + 1 
224a : 10 03 __ BPL $224f ; (mods16 + 27)
224c : 20 a5 21 JSR $21a5 ; (negtmp + 0)
224f : 4c b3 21 JMP $21b3 ; (divmod + 0)
2252 : 60 __ __ RTS
--------------------------------------------------------------------
negtmpb: ; negtmpb
2253 : 38 __ __ SEC
2254 : a9 00 __ LDA #$00
2256 : e5 05 __ SBC WORK + 2 
2258 : 85 05 __ STA WORK + 2 
225a : a9 00 __ LDA #$00
225c : e5 06 __ SBC WORK + 3 
225e : 85 06 __ STA WORK + 3 
2260 : 60 __ __ RTS
--------------------------------------------------------------------
f32_to_i16: ; f32_to_i16
2261 : 20 f5 1e JSR $1ef5 ; (freg + 36)
2264 : a5 07 __ LDA WORK + 4 
2266 : c9 7f __ CMP #$7f
2268 : b0 07 __ BCS $2271 ; (f32_to_i16 + 16)
226a : a9 00 __ LDA #$00
226c : 85 1b __ STA ACCU + 0 
226e : 85 1c __ STA ACCU + 1 
2270 : 60 __ __ RTS
2271 : e9 8e __ SBC #$8e
2273 : 90 16 __ BCC $228b ; (f32_to_i16 + 42)
2275 : 24 1e __ BIT ACCU + 3 
2277 : 30 09 __ BMI $2282 ; (f32_to_i16 + 33)
2279 : a9 ff __ LDA #$ff
227b : 85 1b __ STA ACCU + 0 
227d : a9 7f __ LDA #$7f
227f : 85 1c __ STA ACCU + 1 
2281 : 60 __ __ RTS
2282 : a9 00 __ LDA #$00
2284 : 85 1b __ STA ACCU + 0 
2286 : a9 80 __ LDA #$80
2288 : 85 1c __ STA ACCU + 1 
228a : 60 __ __ RTS
228b : aa __ __ TAX
228c : a5 1c __ LDA ACCU + 1 
228e : 46 1d __ LSR ACCU + 2 
2290 : 6a __ __ ROR
2291 : e8 __ __ INX
2292 : d0 fa __ BNE $228e ; (f32_to_i16 + 45)
2294 : 24 1e __ BIT ACCU + 3 
2296 : 10 0e __ BPL $22a6 ; (f32_to_i16 + 69)
2298 : 38 __ __ SEC
2299 : 49 ff __ EOR #$ff
229b : 69 00 __ ADC #$00
229d : 85 1b __ STA ACCU + 0 
229f : a9 00 __ LDA #$00
22a1 : e5 1d __ SBC ACCU + 2 
22a3 : 85 1c __ STA ACCU + 1 
22a5 : 60 __ __ RTS
22a6 : 85 1b __ STA ACCU + 0 
22a8 : a5 1d __ LDA ACCU + 2 
22aa : 85 1c __ STA ACCU + 1 
22ac : 60 __ __ RTS
--------------------------------------------------------------------
sint16_to_float: ; sint16_to_float
22ad : 24 1c __ BIT ACCU + 1 
22af : 30 03 __ BMI $22b4 ; (sint16_to_float + 7)
22b1 : 4c cb 22 JMP $22cb ; (uint16_to_float + 0)
22b4 : 38 __ __ SEC
22b5 : a9 00 __ LDA #$00
22b7 : e5 1b __ SBC ACCU + 0 
22b9 : 85 1b __ STA ACCU + 0 
22bb : a9 00 __ LDA #$00
22bd : e5 1c __ SBC ACCU + 1 
22bf : 85 1c __ STA ACCU + 1 
22c1 : 20 cb 22 JSR $22cb ; (uint16_to_float + 0)
22c4 : a5 1e __ LDA ACCU + 3 
22c6 : 09 80 __ ORA #$80
22c8 : 85 1e __ STA ACCU + 3 
22ca : 60 __ __ RTS
--------------------------------------------------------------------
uint16_to_float: ; uint16_to_float
22cb : a5 1b __ LDA ACCU + 0 
22cd : 05 1c __ ORA ACCU + 1 
22cf : d0 05 __ BNE $22d6 ; (uint16_to_float + 11)
22d1 : 85 1d __ STA ACCU + 2 
22d3 : 85 1e __ STA ACCU + 3 
22d5 : 60 __ __ RTS
22d6 : a2 8e __ LDX #$8e
22d8 : a5 1c __ LDA ACCU + 1 
22da : 30 06 __ BMI $22e2 ; (uint16_to_float + 23)
22dc : ca __ __ DEX
22dd : 06 1b __ ASL ACCU + 0 
22df : 2a __ __ ROL
22e0 : 10 fa __ BPL $22dc ; (uint16_to_float + 17)
22e2 : 0a __ __ ASL
22e3 : 85 1d __ STA ACCU + 2 
22e5 : a5 1b __ LDA ACCU + 0 
22e7 : 85 1c __ STA ACCU + 1 
22e9 : 8a __ __ TXA
22ea : 4a __ __ LSR
22eb : 85 1e __ STA ACCU + 3 
22ed : a9 00 __ LDA #$00
22ef : 85 1b __ STA ACCU + 0 
22f1 : 66 1d __ ROR ACCU + 2 
22f3 : 60 __ __ RTS
--------------------------------------------------------------------
divmod32: ; divmod32
22f4 : a9 00 __ LDA #$00
22f6 : 85 07 __ STA WORK + 4 
22f8 : 85 08 __ STA WORK + 5 
22fa : 85 09 __ STA WORK + 6 
22fc : 85 0a __ STA WORK + 7 
22fe : a5 05 __ LDA WORK + 2 
2300 : 05 06 __ ORA WORK + 3 
2302 : f0 4b __ BEQ $234f ; (divmod32 + 91)
2304 : a0 10 __ LDY #$10
2306 : a5 1e __ LDA ACCU + 3 
2308 : 85 08 __ STA WORK + 5 
230a : a5 1d __ LDA ACCU + 2 
230c : 85 07 __ STA WORK + 4 
230e : a9 00 __ LDA #$00
2310 : 85 1d __ STA ACCU + 2 
2312 : 85 1e __ STA ACCU + 3 
2314 : 18 __ __ CLC
2315 : 26 1b __ ROL ACCU + 0 
2317 : 26 1c __ ROL ACCU + 1 
2319 : 26 07 __ ROL WORK + 4 
231b : 26 08 __ ROL WORK + 5 
231d : 26 09 __ ROL WORK + 6 
231f : 26 0a __ ROL WORK + 7 
2321 : a5 07 __ LDA WORK + 4 
2323 : c5 03 __ CMP WORK + 0 
2325 : a5 08 __ LDA WORK + 5 
2327 : e5 04 __ SBC WORK + 1 
2329 : a5 09 __ LDA WORK + 6 
232b : e5 05 __ SBC WORK + 2 
232d : aa __ __ TAX
232e : a5 0a __ LDA WORK + 7 
2330 : e5 06 __ SBC WORK + 3 
2332 : 90 11 __ BCC $2345 ; (divmod32 + 81)
2334 : 86 09 __ STX WORK + 6 
2336 : 85 0a __ STA WORK + 7 
2338 : a5 07 __ LDA WORK + 4 
233a : e5 03 __ SBC WORK + 0 
233c : 85 07 __ STA WORK + 4 
233e : a5 08 __ LDA WORK + 5 
2340 : e5 04 __ SBC WORK + 1 
2342 : 85 08 __ STA WORK + 5 
2344 : 38 __ __ SEC
2345 : 88 __ __ DEY
2346 : d0 cd __ BNE $2315 ; (divmod32 + 33)
2348 : 26 1b __ ROL ACCU + 0 
234a : 26 1c __ ROL ACCU + 1 
234c : a4 02 __ LDY $02 
234e : 60 __ __ RTS
234f : a5 1d __ LDA ACCU + 2 
2351 : 05 1e __ ORA ACCU + 3 
2353 : d0 0c __ BNE $2361 ; (divmod32 + 109)
2355 : 20 b3 21 JSR $21b3 ; (divmod + 0)
2358 : a5 05 __ LDA WORK + 2 
235a : 85 07 __ STA WORK + 4 
235c : a5 06 __ LDA WORK + 3 
235e : 85 08 __ STA WORK + 5 
2360 : 60 __ __ RTS
2361 : a0 20 __ LDY #$20
2363 : a5 04 __ LDA WORK + 1 
2365 : d0 27 __ BNE $238e ; (divmod32 + 154)
2367 : 18 __ __ CLC
2368 : 26 1b __ ROL ACCU + 0 
236a : 26 1c __ ROL ACCU + 1 
236c : 26 1d __ ROL ACCU + 2 
236e : 26 1e __ ROL ACCU + 3 
2370 : 2a __ __ ROL
2371 : 90 05 __ BCC $2378 ; (divmod32 + 132)
2373 : e5 03 __ SBC WORK + 0 
2375 : 38 __ __ SEC
2376 : b0 06 __ BCS $237e ; (divmod32 + 138)
2378 : c5 03 __ CMP WORK + 0 
237a : 90 02 __ BCC $237e ; (divmod32 + 138)
237c : e5 03 __ SBC WORK + 0 
237e : 88 __ __ DEY
237f : d0 e7 __ BNE $2368 ; (divmod32 + 116)
2381 : 85 07 __ STA WORK + 4 
2383 : 26 1b __ ROL ACCU + 0 
2385 : 26 1c __ ROL ACCU + 1 
2387 : 26 1d __ ROL ACCU + 2 
2389 : 26 1e __ ROL ACCU + 3 
238b : a4 02 __ LDY $02 
238d : 60 __ __ RTS
238e : a5 1e __ LDA ACCU + 3 
2390 : d0 10 __ BNE $23a2 ; (divmod32 + 174)
2392 : a6 1d __ LDX ACCU + 2 
2394 : 86 1e __ STX ACCU + 3 
2396 : a6 1c __ LDX ACCU + 1 
2398 : 86 1d __ STX ACCU + 2 
239a : a6 1b __ LDX ACCU + 0 
239c : 86 1c __ STX ACCU + 1 
239e : 85 1b __ STA ACCU + 0 
23a0 : a0 18 __ LDY #$18
23a2 : 18 __ __ CLC
23a3 : 26 1b __ ROL ACCU + 0 
23a5 : 26 1c __ ROL ACCU + 1 
23a7 : 26 1d __ ROL ACCU + 2 
23a9 : 26 1e __ ROL ACCU + 3 
23ab : 26 07 __ ROL WORK + 4 
23ad : 26 08 __ ROL WORK + 5 
23af : 90 0c __ BCC $23bd ; (divmod32 + 201)
23b1 : a5 07 __ LDA WORK + 4 
23b3 : e5 03 __ SBC WORK + 0 
23b5 : aa __ __ TAX
23b6 : a5 08 __ LDA WORK + 5 
23b8 : e5 04 __ SBC WORK + 1 
23ba : 38 __ __ SEC
23bb : b0 0c __ BCS $23c9 ; (divmod32 + 213)
23bd : 38 __ __ SEC
23be : a5 07 __ LDA WORK + 4 
23c0 : e5 03 __ SBC WORK + 0 
23c2 : aa __ __ TAX
23c3 : a5 08 __ LDA WORK + 5 
23c5 : e5 04 __ SBC WORK + 1 
23c7 : 90 04 __ BCC $23cd ; (divmod32 + 217)
23c9 : 86 07 __ STX WORK + 4 
23cb : 85 08 __ STA WORK + 5 
23cd : 88 __ __ DEY
23ce : d0 d3 __ BNE $23a3 ; (divmod32 + 175)
23d0 : 26 1b __ ROL ACCU + 0 
23d2 : 26 1c __ ROL ACCU + 1 
23d4 : 26 1d __ ROL ACCU + 2 
23d6 : 26 1e __ ROL ACCU + 3 
23d8 : a4 02 __ LDY $02 
23da : 60 __ __ RTS
--------------------------------------------------------------------
fround5:
23db : __ __ __ BYT 00 00 00 3f cd cc 4c 3d 0a d7 a3 3b 6f 12 03 3a : ...?..L=...;o..:
23eb : __ __ __ BYT 17 b7 51 38 ac c5 a7 36 bd 37 06 35             : ..Q8...6.7.5
--------------------------------------------------------------------
seed:
23f7 : __ __ __ BYT 00 7a                                           : .z
--------------------------------------------------------------------
px:
23f9 : __ __ __ BSS	2
--------------------------------------------------------------------
py:
23fb : __ __ __ BSS	2
--------------------------------------------------------------------
vx:
23fd : __ __ __ BSS	2
--------------------------------------------------------------------
vy:
23ff : __ __ __ BSS	2
--------------------------------------------------------------------
player_alive:
2401 : __ __ __ BSS	2
--------------------------------------------------------------------
flap_cooldown:
2403 : __ __ __ BSS	2
--------------------------------------------------------------------
ex:
2405 : __ __ __ BSS	2
--------------------------------------------------------------------
ey:
2407 : __ __ __ BSS	2
--------------------------------------------------------------------
evx:
2409 : __ __ __ BSS	2
--------------------------------------------------------------------
evy:
240b : __ __ __ BSS	2
--------------------------------------------------------------------
enemy_alive:
240d : __ __ __ BSS	2
--------------------------------------------------------------------
enemy_flap_cooldown:
240f : __ __ __ BSS	2
--------------------------------------------------------------------
map:
2411 : __ __ __ BSS	1000
