.model small
.data
    
    ;================DECODE===============
    input_decode db 50 dup (?)          
    input_checker db 10 dup (?)        
    count_decode_perchar db 00         
    count_decode db 00                 
    index_decode db 00                  
    codes db 00                        
    lengths_decode db 00                
    ;===============ENCODE================
    stor dw 0                           
    letter db 0                        
    index db 0                         
    count db 0                          
    lengths db 0                     
    input  db  50 dup(?)             
    ;===============STRINGS===============
    press_any_key db 13,10,13,10,"PRESS ANY KEY TO CONTINUE!$"
    str_input db 13,"========================================="
        db 13,10,10,"INPUT : ",13,10,"$"
    str_input_decode db 13,"========================================="
        db 13,10,"========================================="
        db 13,10,"Input the Morse Code to translate!"
        db 13,10,10,"INPUT : ",13,10,"$"
    str_output db 13,10,"OUTPUT: ",13,10,"$"                           
    morse_lists db 13,"========================================="
        db 13,10,"MORSE CODE TABLE" 
        db 13,10,"========================================="
        db 13,10,"A = .-"
        db "    B = -..."
        db "  C = -.-."
        db "  D = -.."
        db "   E = ."
        db 13,10,"F = ..-."
        db "  G = --."
        db "   H = ...."
        db "  I = .."
        db "    J = .---"
        db 13,10,"K = -.-"
        db "   L = .-.."
        db "  M = --"
        db "    N = -."
        db "    0 = ---"
        db 13,10,"P = .--."
        db "  Q = --.-"
        db "  R = .-."
        db "   S = ..."
        db "   T = -"
        db 13,10,"U = ..-"
        db "   V = ...-"
        db "  W = .--"
        db "   X = -..-"
        db "  Y = -.--"
        db 13,10,"Z = --..$"

   header db           "======================================================="
           db 13,10,    "||                                                   ||"
           db 13,10,    "||               MORSE CODE TRANSLATOR               ||"  
           db 13,10,    "||                                                   ||"
           db 13,10,    "=======================================================$"
    select db 13,10,10, "                WELCOME TO THE PROGRAM!       "
           db 13,10,10, "--------------------------- "
           db 13,10,    "|MAIN MENU:               | "
           db 13,10,    "|1.Encode                 | "
           db 13,10,    "|2.Decode                 | "
           db 13,10,    "|3.Show Morse code lists  | "
           db 13,10,    "|4.Exit                   | "
           db 13,10,    "--------------------------- "
           db 13,10,    "Select your choice: $"
    
   
.code
.startup

;====                       MAIN MENU                          ====  

    main_menu:     
    
    call clear_screen
    
    mov ah, 9h
    mov dx, offset header
    int 21h  
    
    mov ah, 9h
    mov dx, offset select
    int 21h  
    
    mov ah, 1h
    int 21h
    
    cmp al, 31h
    jne not_encode
    jmp _encode
    not_encode:
    
    cmp al, 32h
    jne not_decode
    jmp _decode
    not_decode:
              
    cmp al, 33h             
    jne not_morsecode
    jmp _morsecode
    not_morsecode:
    
    cmp al, 34h
    jne not_real_exit
    jmp real_exit
    not_real_exit:
    jmp main_menu
;==================================================================
;====                          ENCODE                          ====  
;==================================================================
    _encode:

mov ax, @data                           ; Load the data segment address into AX
    mov ds, ax                              ; Set DS to the data segment
    call getinput                           ; Call the getinput function to get user input
    mov ah, 9h
    mov dx, offset str_output               ; Load the offset of str_output into DX
    int 21h

check_input:
    mov si, offset input                    ; Load the offset of the input buffer into SI
    mov count, 0
    dec lengths

lp:                                         ; Load the character from the input buffer into DL
    mov dl, [si]
    mov al, dl
    mov letter, al
    call check_letter                       ; Call the 'check_letter' function to process the character
    inc index
    inc count
    inc si

    mov bl, lengths[0]
    cmp count, bl
    jne not_exit1                           ; If not equal, continue looping
    jmp exit1
not_exit1:
    jmp lp

getinput:
    mov ah, 9h
    mov dx, offset str_input
    int 21h

    mov si, offset input                    ; Load the offset of the input buffer into SI
    mov lengths, 0

lo:
    mov ah, 1h
    int 21h
    mov [si], al                            ; Store the character in the input buffer
    inc si
    inc lengths                             ; Increment the 'lengths' variable
    cmp al, 13
    je done                                 ; If equal, jump to 'done'
    cmp al, 8h                              
    jmp lo                                  ; If not equal, continue reading characters

done:
    ret

check_letter:
    cmp letter, "a"                        ; Check if the letter is 'a'
    jne not_play_a                         ; If not 'a', jump to not_play_a
    jmp play_a                             ; If 'a', jump to play_a
not_play_a:
    cmp letter, "b"
    jne not_play_b
    jmp play_b
not_play_b:
    cmp letter, "c"
    jne not_play_c
    jmp play_c
not_play_c:
    cmp letter, "d"
    jne not_play_d
    jmp play_d
not_play_d:
    cmp letter, "e"
    jne not_play_e
    jmp play_e
not_play_e:
    cmp letter, "f"
    jne not_play_f
    jmp play_f
not_play_f:
    cmp letter, "g"
    jne not_play_g
    jmp play_g
not_play_g:
    cmp letter, "h"
    jne not_play_h
    jmp play_h
not_play_h:
    cmp letter, "i"
    jne not_play_i
    jmp play_i
not_play_i:
    cmp letter, "j"
    jne not_play_j
    jmp play_j
not_play_j:
    cmp letter, "k"
    jne not_play_k
    jmp play_k
not_play_k:
    cmp letter, "l"
    jne not_play_l
    jmp play_l
not_play_l:
    cmp letter, "m"
    jne not_play_m
    jmp play_m
not_play_m:
    cmp letter, "n"
    jne not_play_n
    jmp play_n
not_play_n:
    cmp letter, "o"
    jne not_play_o
    jmp play_o
not_play_o:
    cmp letter, "p"
    jne not_play_p
    jmp play_p
not_play_p:
    cmp letter, "q"
    jne not_play_q
    jmp play_q
not_play_q:
    cmp letter, "r"
    jne not_play_r
    jmp play_r
not_play_r:
    cmp letter, "s"
    jne not_play_s
    jmp play_s
not_play_s:
    cmp letter, "t"
    jne not_play_t
    jmp play_t
not_play_t:
    cmp letter, "u"
    jne not_play_u
    jmp play_u
not_play_u:
    cmp letter, "v"
    jne not_play_v
    jmp play_v
not_play_v:
    cmp letter, "w"
    jne not_play_w
    jmp play_w
not_play_w:
    cmp letter, "x"
    jne not_play_x
    jmp play_x
not_play_x:
    cmp letter, "y"
    jne not_play_y
    jmp play_y
not_play_y:
    cmp letter, "z"
    jne not_play_z
    jmp play_z
not_play_z:
    ret

play_a:
    mov ax, 3043                           ; Morse code for 'a'
    mov stor, ax                           ; Store the Morse code value
    call beeps                             ;gap
    call delays                            ;delay
    call beepl                             ;gap
    call beepspace                         ;gap
    call delays                            ;delay
    ret                                    ;return

play_b:
    mov ax, 3043                           ;morse code for b
    mov stor, ax                           ; Store the Morse code value
    call beepl                             ;gap
    call delays                            ;delay
    call beeps                             ;gap
    call delays                            ;delay
    call beeps                             ;gap
    call delays                            ;delay
    call beeps                             ;gap
    call beepspace                         ;gap
    call delays                            ;delay
    ret                                    ;return

play_c:
    mov ax, 3043
    mov stor, ax
    call beepl
    call delays
    call beeps
    call delays
    call beepl
    call delays
    call beeps
    call beepspace
    call delays
    ret

play_d:
    mov ax, 3043
    mov stor, ax
    call beepl
    call delays
    call beeps
    call delays
    call beeps
    call beepspace
    call delays
    ret

play_e:
    mov ax, 3043
    mov stor, ax
    call beeps
    call beepspace
    call delays
    ret

play_f:
    mov ax, 3043
    mov stor, ax
    call beeps
    call delays
    call beeps
    call delays
    call beepl
    call delays
    call beeps
    call delays
    call beepspace
    call delays
    ret

play_g:
    mov ax, 3043
    mov stor, ax
    call beepl
    call delays
    call beepl
    call delays
    call beeps
    call beepspace
    call delays
    ret

play_h:
    mov ax, 3043
    mov stor, ax
    call beeps
    call delays
    call beeps
    call delays
    call beeps
    call delays
    call beeps
    call beepspace
    call delays
    ret

play_i:
    mov ax, 3043
    mov stor, ax
    call beeps
    call delays
    call beeps
    call beepspace
    call delays
    ret

play_j:
    mov ax, 3043
    mov stor, ax
    call beeps
    call delays
    call beepl
    call delays
    call beepl
    call delays
    call beepl
    call beeps
    call beepspace
    call delays
    ret

play_k:
    mov ax, 3043
    mov stor, ax
    call beepl
    call delays
    call beeps
    call delays
    call beepl
    call beepspace
    call delays
    ret

play_l:
    mov ax, 3043
    mov stor, ax
    call beeps
    call delays
    call beepl
    call delays
    call beeps
    call delays
    call beeps
    call beepspace
    call delays
    ret

play_m:
    mov ax, 3043
    mov stor, ax
    call beepl
    call delays
    call beepl
    call beepspace
    call delays
    ret

play_n:
    mov ax, 3043
    mov stor, ax
    call beepl
    call delays
    call beeps
    call beepspace
    call delays
    ret

play_o:
    mov ax, 3043
    mov stor, ax
    call beepl
    call delays
    call beepl
    call delays
    call beepl
    call beepspace
    call delays
    ret

play_p:
    mov ax, 3043
    mov stor, ax
    call beeps
    call delays
    call beepl
    call delays
    call beepl
    call delays
    call beeps
    call beepspace
    call delays
    ret

play_q:
    mov ax, 3043
    mov stor, ax
    call beepl
    call delays
    call beepl
    call delays
    call beeps
    call delays
    call beepl
    call beepspace
    call delays
    ret

play_r:
    mov ax, 3043
    mov stor, ax
    call beeps
    call delays
    call beepl
    call delays
    call beeps
    call beepspace
    call delays
    ret

play_s:
    mov ax, 3043
    mov stor, ax
    call beeps
    call delays
    call beeps
    call delays
    call beeps
    call beepspace
    call delays
    ret

play_t:
    mov ax, 3043
    mov stor, ax
    call beepl
    call beepspace
    call delays
    ret

play_u:
    mov ax, 3043
    mov stor, ax
    call beeps
    call delays
    call beeps
    call delays
    call beepl
    call delays
    call beepl
    call beepspace
    call delays
    ret

play_v:
    mov ax, 3043
    mov stor, ax
    call beeps
    call delays
    call beeps
    call delays
    call beeps
    call delays
    call beepl
    call beepspace
    call delays
    ret

play_w:
    mov ax, 3043
    mov stor, ax
    call beeps
    call delays
    call beepl
    call delays
    call beepl
    call beepspace
    call delays
    ret

play_x:
    mov ax, 3043
    mov stor, ax
    call beepl
    call delays
    call beeps
    call delays
    call beeps
    call delays
    call beepl
    call beepspace
    call delays
    ret

play_y:
    mov ax, 3043
    mov stor, ax
    call beepl
    call delays
    call beeps
    call delays
    call beepl
    call delays
    call beepl
    call beepspace
    call delays
    ret

play_z:
    mov ax, 3043
    mov stor, ax
    call beepl
    call delays
    call beepl
    call delays
    call beeps
    call delays
    call beeps
    call beepspace
    call delays
    ret

play_space:
    mov ah, 2h                             ; Function code for "Display Character"
    mov dl, " "                            ;display space
    int 21h
    ret

exit1:
    jmp ext                                ;exit program

beeps:
    mov al, ah
    mov ah, 2h
    mov dl, "."                         ;display dot
    int 21h
    ret

beepl:
    mov al, ah 
    mov ah, 2h
    mov dl, "-"                           ;display dash
    int 21h
    ret

beepspace:
    mov ah, 2h
    mov dl, " "                           ;display gap
    int 21h
    ret

delays:
    mov ah, 0                             ;set ah register to 0 for delay
    int 1ah                               ; update value in dx register with per tick
    add dx, 2                             ;add 2 to timer for delay
    mov bx, dx                            ;store in bx

delayl:
    mov ah, 0                             ;set ah register to 0 for delay
    int 1ah                               ; update value in dx register with per tick
    add dx, 8                             ;add 8 to timer for delay
    mov bx, dx                            ;store in bx

px:
    int 1ah                               ; update value in dx register with per tick
    cmp dx, bx                            ;compare bx with dx
    jl px                                 ; If DX is less than BX, jump back to the beginning of the loop
    ret                        



clear_screen:                       ; Procedure to clear the screen
    ; Pusha
    mov ah, 0H
    mov al, 3H
    int 16
    ; Popa
    ret

;==================================================================
;====                          DECODE                          ====  
;==================================================================            
_decode:
    mov ax, 0000H
    mov bx, 0000H
    mov cx, 0000H
    mov dx, 0000H
    mov si, 0000H
    mov input_decode, 0000H
    mov input_checker, 0000H
    mov count_decode_perchar, 0000H
    mov count_decode, 0000H
    mov index_decode, 0000H
    mov codes, 0000H
    mov lengths_decode, 0000H 

    call clear_screen
    call getinput_decode 
    
    mov ax, 0000H
    mov ah, 9H
    mov dx, offset str_output
    int 21H
    
    call check_input_decode

getinput_decode:
    mov ah, 9H                ; Print "INPUT STRING"
    mov dx, offset str_input_decode
    int 21H                    

    mov si, offset input_decode      ; To check the variable input
    mov lengths_decode, 0             ; To know the length of the input
            
l1:
    mov ah, 1H
    int 21H 
    
    cmp al, 13     ; Check if the input is Enter, terminate the loop
    je done_decode ; Check before assigning to avoid Enter ASCII getting into the array
    
    mov [si], al
    inc si
    inc lengths_decode 
    
    cmp al, 8H     ; If Backspace is pressed
    je back_decode  
    
    jmp l1
    back_decode:          ; Essentially, decrement SI and lengths_decode by 2
        cmp lengths_decode[0], 0
        je l1  
        dec si
        mov ah, 2H
        mov dl, 20H
        int 21H   
        mov ah, 2H
        mov dl, 8H
        int 21H
        dec si
        dec lengths_decode
        dec lengths_decode
        jmp l1
                
done_decode:
    mov al, 20H         ; All code blocks at done_decode serve 
    mov [si], al        ; to add space and Enter automatically
    inc lengths_decode  ; The purpose is to let the program know the last Morse code block
    inc si
    mov al, 0DH
    mov [si], al                
    inc lengths_decode        
    ret 

check_input_decode:
    mov ax, @data
    mov ds, ax
    lea si, input_decode    
    mov ax, 0H
    mov al, index_decode[0]
    mov si, ax  
    mov di, 0
    mov count_decode_perchar, 0 
         
l2:  
    mov dl, input_decode[si]
    cmp dl, 20H
    je one_char_done
    mov input_checker[di], dl 
    inc index_decode
    inc count_decode_perchar           
    inc count_decode
    inc si
    inc di     
    mov bl, lengths_decode[0]
    cmp count_decode, bl
    jne not_ext
    jmp ext
    not_ext:
    jmp l2
            
one_char_done:
    inc index_decode
    inc count_decode
    call char_check

                 
            
    CHAR_CHECK:
        MOV SI, OFFSET INPUT_CHECKER
        lx:
            MOV DL, [SI]  
            INC SI
            CMP DL, 2EH
            JE DOT_DECODE
            cmp dl, 2dh
            je strip_decode
            
            dot_decode:           
    mov al, count_decode_perchar[0]
    mov dl, 1
    mul dl
    mov dl, al              
    mov al, count_decode_perchar[0]
    mul dl
    add codes, al
    dec count_decode_perchar
    cmp count_decode_perchar[0], 0
    je done_perchar
    jmp lx         

strip_decode:           
    mov al, count_decode_perchar[0]
    mov dl, 2
    mul dl
    mov dl, al              
    mov al, count_decode_perchar[0]
    mul dl
    add codes, al
    dec count_decode_perchar
    cmp count_decode_perchar[0], 0
    je done_perchar
    jmp lx          
           done_perchar:
    cmp codes[0], 6
    jne not_print_a
    jmp print_a
    not_print_a:
    cmp codes[0], 46
    jne not_print_b
    jmp print_b
    not_print_b:
    cmp codes[0], 50
    jne not_print_c
    jmp print_c
    not_print_c:
    cmp codes[0], 23
    jne not_print_d
    jmp print_d
    not_print_d:
    cmp codes[0], 1
    jne not_print_e
    jmp print_e
    not_print_e:
    cmp codes[0], 34
    jne not_print_f
    jmp print_f
    not_print_f: 
    cmp codes[0], 27
    jne not_print_g
    jmp print_g
    not_print_g:      
    cmp codes[0], 30
    jne not_print_h
    jmp print_h
    not_print_h: 
    cmp codes[0], 5
    jne not_print_i
    jmp print_i
    not_print_i:
    cmp codes[0], 44
    jne not_print_j
    jmp print_j
    not_print_j: 
    cmp codes[0], 24
    jne not_print_k
    jmp print_k
    not_print_k: 
    cmp codes[0], 39
    jne not_print_l
    jmp print_l
    not_print_l:      
    cmp codes[0], 10
    jne not_print_m
    jmp print_m
    not_print_m: 
    cmp codes[0], 9
    jne not_print_n
    jmp print_n
    not_print_n:
    cmp codes[0], 28
    jne not_print_o
    jmp print_o
    not_print_o: 
    cmp codes[0], 43
    jne not_print_p
    jmp print_p
    not_print_p: 
    cmp codes[0], 56
    jne not_print_q
    jmp print_q
    not_print_q:
    cmp codes[0], 18
    jne not_print_r
    jmp print_r
    not_print_r: 
    cmp codes[0], 14
    jne not_print_s
    jmp print_s
    not_print_s: 
    cmp codes[0], 2
    jne not_print_t
    jmp print_t
    not_print_t:
    cmp codes[0], 15
    jne not_print_u
    jmp print_u
    not_print_u:     
    cmp codes[0], 31
    jne not_print_v
    jmp print_v
    not_print_v: 
    cmp codes[0], 19
    jne not_print_w
    jmp print_w
    not_print_w:   
    cmp codes[0], 47
    jne not_print_x
    jmp print_x
    not_print_x: 
    cmp codes[0], 51
    jne not_print_y
    jmp print_y
    not_print_y: 
    cmp codes[0], 55
    jne not_print_z
    jmp print_z
    not_print_z:   
    jmp print_unknown     
 
    print_a:
    mov ah, 02H
    mov dl, "A"                            
    int 21H   
    mov codes[0], 0
    jmp check_input_decode
print_b:
    mov ah, 02H
    mov dl, "B"                            
    int 21H       
    mov codes[0], 0
    jmp check_input_decode 
print_c:
    mov ah, 02H
    mov dl, "C"                            
    int 21H       
    mov codes[0], 0
    jmp check_input_decode
print_d:
    mov ah, 02H
    mov dl, "D"                            
    int 21H   
    mov codes[0], 0
    jmp check_input_decode 
print_e:
    mov ah, 02H
    mov dl, "E"                            
    int 21H       
    mov codes[0], 0
    jmp check_input_decode 
print_f:
    mov ah, 02H
    mov dl, "F"                            
    int 21H       
    mov codes[0], 0
    jmp check_input_decode
print_g:
    mov ah, 02H
    mov dl, "G"                            
    int 21H   
    mov codes[0], 0
    jmp check_input_decode 
print_h:
    mov ah, 02H
    mov dl, "H"                            
    int 21H       
    mov codes[0], 0
    jmp check_input_decode 
print_i:
    mov ah, 02H
    mov dl, "I"                            
    int 21H       
    mov codes[0], 0
    jmp check_input_decode
print_j:
    mov ah, 02H
    mov dl, "J"                            
    int 21H   
    mov codes[0], 0
    jmp check_input_decode 
print_k:
    mov ah, 02H
    mov dl, "K"                            
    int 21H       
    mov codes[0], 0
    jmp check_input_decode 
print_l:
    mov ah, 02H
    mov dl, "L"                            
    int 21H       
    mov codes[0], 0
    jmp check_input_decode
print_m:
    mov ah, 02H
    mov dl, "M"                            
    int 21H   
    mov codes[0], 0
    jmp check_input_decode 
print_n:
    mov ah, 02H
    mov dl, "N"                            
    int 21H       
    mov codes[0], 0
    jmp check_input_decode 
print_o:
    mov ah, 02H
    mov dl, "O"                            
    int 21H       
    mov codes[0], 0
    jmp check_input_decode
print_p:
    mov ah, 02H
    mov dl, "P"                            
    int 21H   
    mov codes[0], 0
    jmp check_input_decode 
print_q:
    mov ah, 02H
    mov dl, "Q"                            
    int 21H       
    mov codes[0], 0
    jmp check_input_decode 
print_r:
    mov ah, 02H
    mov dl, "R"                            
    int 21H       
    mov codes[0], 0
    jmp check_input_decode 
print_s:
    mov ah, 02H
    mov dl, "S"                            
    int 21H   
    mov codes[0], 0
    jmp check_input_decode 
print_t:
    mov ah, 02H
    mov dl, "T"                            
    int 21H       
    mov codes[0], 0
    jmp check_input_decode 
print_u:
    mov ah, 02H
    mov dl, "U"                            
    int 21H       
    mov codes[0], 0
    jmp check_input_decode
print_v:
    mov ah, 02H
    mov dl, "V"                            
    int 21H   
    mov codes[0], 0
    jmp check_input_decode 
print_w:
    mov ah, 02H
    mov dl, "W"                            
    int 21H       
    mov codes[0], 0
    jmp check_input_decode 
print_x:
    mov ah, 02H
    mov dl, "X"                            
    int 21H       
    mov codes[0], 0
    jmp check_input_decode
print_y:
    mov ah, 02H
    mov dl, "Y"                            
    int 21H       
    mov codes[0], 0
    jmp check_input_decode 
print_z:
    mov ah, 02H
    mov dl, "Z"                            
    int 21H       
    mov codes[0], 0
    jmp check_input_decode   
print_unknown:
    mov ah, 02H
    mov dl, "?"                            
    int 21H       
    mov codes[0], 0
    jmp check_input_decode
           
   ext: 
mov ah, 9H
mov dx, offset press_any_key
int 21H   
    
    MOV AH, 1H
    INT 21H
    
    JMP MAIN_MENU
;==================================================================
;====                 SHOW MORSE CODE LISTS                    ====  
;==================================================================     
_morsecode:
    call clear_screen
    mov ah, 9H
    mov dx, offset morse_lists
    int 21H
    jmp ext
            
real_exit:    
.exit
end