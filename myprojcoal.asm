delay =5
delay1=4
delay2= 3
.model small
.stack 100h
.data


column dw 10
roww dw 35
ct dw 0
cn dw 0
con dw 0
ccccot dw 0
cnt db 0
coc db 0

myInput db "Enter name$"
backS db "press BACKSPACE to continue $"
begin db 0
scr db 0
scrStr db "score: $"
;username db 30 DUP(?)
username db "                         $"
sx dw ?
sy dw ?
ex dw ?
ey dw ?
scrC db 0
cLiv dw 0
strLives db "LIVES: $"
spacc db "                  $"
string1 db "LIVES ENDED $"
string2 db "TWO LIVES LEFT $"
string3 db "ONE LIFE LEFT $"
Lcnt Dw 3
barx dw 120
bary dw 170

BLC db 1
BUC db 1

scrCount dw 0

Bnde dw 270
Bnds dw 1
indel db 0
col db ?

bby dw 163
bbx dw 158

block_1_X dw 5
block_1_Y dw 25 
block_2_X dw 285
block_2_Y dw 25
block_3_X dw 45
block_3_Y dw 25
block_4_X dw 85
block_4_Y dw 25
block_5_X dw 125
block_5_Y dw 25
block_6_X dw 165
block_6_Y dw 25
block_7_X dw 205
block_7_Y dw 25
block_8_X dw 245
block_8_Y dw 25
block_9_X dw 45


block_9_Y dw 45
block_10_X dw 85
block_10_Y dw 45
block_11_X dw 125
block_11_Y dw 45
block_12_X dw 165
block_12_Y dw 45
b11x dw 205
block_13_Y dw 45
block_14_X dw 245
block_14_Y dw 45
block_15_X dw 5
block_15_Y dw 45
block_16_X dw 285
block_16_Y dw 45

block_17_X dw 5
block_17_Y dw 65
block_18_X dw 45
block_18_Y dw 65
block_19_X dw 285
block_19_Y dw 65
block_20_X dw 245
block_20_Y dw 65
checkup dw ?

inputString db "loooooooooooooooooooooooooooooooooool$"
    a= $-inputString
    myfile db "myfile.txt",0
    Filehandler dw ?


strl1 db "Level1$"
strl2 db "Level2$"
strl3 db "Level3$"

.code

;;;;;;;;;;;;;;;;;;;;;;;;;MACRO TO CHECK COLLISION WITH BLOCK;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
blockcol MACRO X, Y
local gold
    push ax
    push bx
    push cx
    push dx
    mov ax, bby                 
    mov bx, bbx
    mov cx, X
    mov dx, Y
    
    cmp dx, bby
    jl gold
    sub dx, 7
    
    cmp bby, dx
    jl gold
    
    
    mov dx, X 
    
    cmp bbx, dx
    jl gold
    add dx, 30
    cmp dx, bbx
    jl gold
    
    call swapper
    delblock X, Y
    inc scr
    ;inc scrC
    mov Y, 300
    cmp scr, 5
    je level2
    jne gold
    mov ah,4ch
    int 21h
    
    gold:
    pop dx
    pop cx
    pop bx
    pop ax                      
    
endm

;;;;;;;;;;;;;;;;;;MACRO TO REMOVE BLOCL;;;;;;;;;;;;;;;;;;;;;;

delblock macro  A, B
    push ax
    push bx
    mov ax, A
    mov bx, B

    
    call remBlock
    call collision_sound     
    inc scrCount
   ; call create_objLivesscrs
    pop bx
    pop ax
endm

;;;;;;;;;;;;;;;;;;;;;;MACRO TO CREATE BLOCK;;;;;;;;;;;;;;;;;;;;;;;;;;;;

NBlock macro  A, B, C
    push ax
    push bx
    mov ax, A
    mov bx, B
    mov col, C
    call Blockins
    pop bx
    pop ax
endm

;;;;;;;;;;;;;;;;;;;;;;;;;MACRO TO CREATE BAR;;;;;;;;;;;;;;;;;;;;;;;;;

dbar macro A

mov col, A
call barrr
endm

;;;;;;;;;;;;;;;;MACRO TO CREATE BALL;;;;;;;;;;;;;;;;;;;;;

redball macro A
    mov col, A
    call dball
endm

;;;;;;;;;;;;;;;;MACRO FOR PRINTING IN MENU;;;;;;;;;;;;;;;;;

chr MACRO a,rw,cm
mov ah, 2
mov dh, rw     ;row
mov dl, cm     ;column
int 10h
mov al,a    ;ASCII code of Character 
mov bx,0
mov bl,1111b   ;Green color
mov cx,1      ;repetition count
mov ah,09h
int 10h

ENDM

;;;;;;;;;;;;;;;;;;;MACRO FOR PRINTING IN MENU;;;;;;;;;;;;;;;;;;;;;;;;;

chrr MACRO a,rw,cm
mov ah, 2
mov dh, rw     ;row
mov dl, cm     ;column
int 10h
mov al,a    ;ASCII code of Character 
mov bx,0
mov bl,0100b   ;Green color
mov cx,1      ;repetition count
mov ah,09h
int 10h

ENDM




main PROC
    

mov ax, @data
mov ds,ax
mov ax,0


call menu


one::


mov Lcnt,3
mov ax, 12h
int 10h
;cursor position
mov dh, 10     ;row (0-24)
mov dl, 34     ;column (0-79)
mov ah, 2
int 10h
Mov dx, offset myInput
Mov ah, 9
Int 21h

mov dx,0
mov ax,0

mov dh, 20     ;row (0-24)
mov dl, 25     ;column (0-79)
mov ah, 2
int 10h
Mov dx, offset backS
Mov ah, 9
Int 21h


mov si, offset username                 ;;;;;;;;;;;;;Taking username from user;;;;;;;;;;;;;;

newka:
mov ah,1
int 16h
jz newka


inc coc

mov ah,0
int 16h
cmp al,08h
je aagay

mov [si], al


;setting cursor position
mov ah, 2
mov dh, 15     ;row
mov dl, 30     ;column
add dl,coc
int 10h

mov al,[si]    ;ASCII code of Character 
mov bx,0
mov bl,0100b   ;Green color
mov cx,1       ;repetition count
mov ah,09h
int 10h
inc si

cmp coc, 20
je aagay

jmp newka

aagay:
mov ax, 13h
int 10h
call falseMain
jmp exi

two::
mov ax, 13h
int 10h
call falseMain
jmp exi

three::
mov ax, 12h
int 10h
call falseMain
jmp exi

four::
mov ax, 13h
int 10h
call falseMain
jmp exi






main ENDP


falseMain PROC


;;;;;;;;;;;;;VIDEO MODE;;;;;;;;;;;;;;;;;

mov ah, 0
mov al, 13h    ;320x200
int 10h

call dball      ;;;;;;;;DRAW BALL;;;;;;;;;;;;;

;;;;;;;;;;;;;;;;;;;;CREATING BLOCKS;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

NBlock block_1_X, block_1_Y, 11

NBlock block_2_X, block_2_Y, 11


NBlock block_3_X, block_3_Y, 10

NBlock block_4_X, block_4_Y, 11

NBlock block_5_X, block_5_Y, 12

NBlock block_6_X, block_6_Y, 4

NBlock block_7_X, block_7_Y, 5

NBlock block_8_X, block_8_Y, 10




;cursor position
mov dh, 1     ;row (0-24)
mov dl, 68     ;column (0-79)
mov ah, 2
int 10h

Mov dx, offset strLives
Mov ah, 9
Int 21h





mov dh, 23     ;row (0-24)
mov dl, 15     ;column (0-79)
mov ah, 2
int 10h
mov dx,0
Mov dx, offset scrStr
Mov ah, 9
Int 21h

mov dh, 1     ;row (0-24)
mov dl, 1     ;column (0-79)
mov ah, 2
int 10h

Mov dx, offset username
Mov ah, 9
Int 21h



dbar 2


jmp repeater            ;;;;;;;;;;;;;;LABEL FOR REPEATITION;;;;;;;;;;;;;;


falseMain ENDP
jmp exit


;;;;;;;;;;;;;;;;;;;;PROC TO DRAW BALL;;;;;;;;;;;;;;;;;;;;;;;;

dball proc
    push bx
    mov bx, bbx
    mov sx, bx
    add bx, 4 
    mov ex,   bx
    mov bx, bby
    mov sy, bx
    add bx, 4
    mov ey,   bx
    
    pop bx
    
    
    call create_obj
ret
dball endp

;;;;;;;;;;;;;;;;;;;;;;;PROC TO CREATE ANY GIVEN OBJECT;;;;;;;;;;;;;;;;;;;

create_obj proc
    push ax
    push cx
    push dx
     
    mov dx,sy
    mov cx,sx
    mov ah,0ch
    mov al,col

    L1:

    inc cx
    int 10h
    cmp cx,ex
    jne L1

    mov cx,sx
    inc dx
    cmp dx,ey
    jne L1
    
    pop dx
    pop cx
    pop ax
    ret
create_obj endp

;;;;;;;;;;;;;;;;;;FOR DELAY;;;;;;;;;;;;;;;;;;

delayer proc

mov cx,011111111111000b 

l:
loop l
ret
delayer endp

;;;;;;;;;;;;;;;;;;;;;PROC FOR CREATING BLOCK;;;;;;;;;;;;;;;;;;;;;;;;;;;;

Blockins proc
    push ax
    push bx    
    mov sx, ax
     
    mov ax, bx
    mov bx, sx
    
    add bx, 30
    
    mov ex,bx
    
    mov sy, ax 
    
    mov bx,sy
                    
    add bx,7
    mov ey,bx
     
    call create_obj
    pop bx
    pop ax 
ret
 Blockins endp

;;;;;;;;;;;;;;;;;;;;;;PROC TO REMOVE BLOCK;;;;;;;;;;;;;;;;;;;;;;;;;;

remBlock proc 
    
    push ax
    push bx
    push cx
    push dx
       
    mov sx, ax
    mov col, 0  
    mov ax, bx
    mov bx, sx
    
    add bx, 30
    
    mov ex,bx
    
    mov sy, ax 
    
    mov bx,sy
    
    add bx,7
    mov ey,bx
     
    call create_obj 
    
    pop dx
    pop cx
    pop bx
    pop ax
    ret
    remBlock endp

;;;;;;;;;;;;;;;;;;;;;;PROC TO CREATE BAR;;;;;;;;;;;;;;;;;;;;

barrr proc 



    push bx
    push cx
    
    mov bx, barx
    mov cx, bary   
    mov sx,bx
    add bx, 70
    mov ex,bx
    mov sy,cx
    mov ey,172
    call create_obj
    
    pop cx
    pop bx
    ret
    barrr endp


repeater:
    
    CALL    key_press_chk   ;;;;;Key press check
            cmp begin,1
            

call wall_hit_chk               ;;;;ball with wall collision
call bar_hit_chk                ;;;;ball with bar collision



;;;;;;;;;;;ball collision with block check;;;;;;;;;;;;;;;;

blockcol block_1_X, block_1_Y
blockcol block_2_X, block_2_Y
blockcol block_3_X, block_3_Y
blockcol block_4_X, block_4_Y
blockcol block_5_X, block_5_Y
blockcol block_6_X, block_6_Y
blockcol block_7_X, block_7_Y
blockcol block_8_X, block_8_Y


dbar 2  
call ball_movement          ;;;moves the ball
call delayer    

jmp repeater

;;;;;;;;;;;;;BEEP PROC;;;;;;;;;;;;;;;;;;

collision_sound proc
        push ax
        push bx
        push cx
        push dx
        mov     al, 182         ; Prepare the speaker for the
        out     43h, al         ;  note.
        mov     ax, 400        ; Frequency number (in decimal)
                                ;  for middle C.
        out     42h, al         ; Output low byte.
        mov     al, ah          ; Output high byte.
        out     42h, al 
        in      al, 61h         ; Turn on note (get value from
                                ;  port 61h).
        or      al, 00000011b   ; Set bits 1 and 0.
        out     61h, al         ; Send new value.
        mov     bx, 2          ; Pause for duration of note.
pause1:
        mov     cx, 65535
pause2:
        dec     cx
        jne     pause2
        dec     bx
        jne     pause1
        in      al, 61h         ; Turn off note (get value from
                                ;  port 61h).
        and     al, 11111100b   ; Reset bits 1 and 0.
        out     61h, al         ; Send new value.

        pop dx
        pop cx
        pop bx
        pop ax

ret
collision_sound endp

;;;;;;;;;;;;;;;;;KEYPRESS PROC;;;;;;;;;;;;;;;;;;;;;;;;;;

key_press_chk proc
    mov     ah,     1h
    int     16h         ; check keypress
    jz      nothing     ; no keypress
    mov     ah,     0h
    int     16h
    cmp     ax,     4D00h
    je      rightKey
    cmp     ax,     4B00h
    je      leftKey
    
    ; cmp     al,     08h
    ; je      exit
    cmp     al,     08h
    jne     here
    call     delaypage
    cmp ah, 48h
    je level2
    
    here:
    cmp     ax,     3920h;space to begin
    je      beg
    jne     nothing
    
    beg:
    mov begin,1
    
    nothing:
    ret  

    rightKey:     
    mov bx, Bnde
    cmp     barx, bx ;max right limit
    jg      nothing
    dbar 0
    add     barx, 5
    dbar 7
    cmp begin,0
   ; jz moveBallRight
    jmp     nothing
    
    
    leftKey:   
    mov bx, Bnds                            
    cmp     barx, bx ;max left limit
    jl      nothing
    dbar 0
    sub     barx, 5
    dbar 7
    cmp begin,0
    
   ;jz moveBLC
    jmp     nothing

key_press_chk endp

ajeebse:
ret

;;;;;;;;;;;;;;;;;;;BALL MOVEMENT PROC;;;;;;;;;;;;;;;;;;;;;;

ball_movement proc  
    
	inc indel
	cmp indel, delay
	jne ajeebse 
	mov indel, 0
    redball 0  
    
	mov bx,bbx 
	cmp BLC, 1
	je Left
	jne Right
	
	Left:   
	sub bx, 2 
  
	jmp P2;  
	Right:   
	add bx, 2
   
	
	P2:
	mov bbx,  bx
	mov bx, bby
	cmp BUC, 1   
	je Up
	jne Down
	Up:
    sub bx, 2
    
	jmp P3
	Down:
    add bx, 2
    
	P3:
    mov bby,  bx
   
    redball 3
    
ret
ball_movement endp

;;;;;;;;;;;;;;;;;;WALL Collision check proc;;;;;;;;;;;;;;;;;;;;

wall_hit_chk proc     
    
    mov bx, bbx
    mov cx, bby
    
    checkLeftRight:
    cmp bx, 25; max left
    jl goRight

    cmp bx, 290; Max Right
    jg goLeft

    jmp checkUpDown

    goRight:
    mov BLC, 0 
    jmp checkUpDown;

    goLeft:
    mov BLC, 1
    
    checkUpDown:
    
    cmp cx, 25;max top
    jl goDown
    cmp cx, 184;max bottom
    jg goUp
    
    
    jmp nothing
    goUp:                                            
    mov BUC,1
    jmp nothing
    goDown: 
    mov BUC, 0
    
    nothing:
    ret

    wall_hit_chk endp

;;;;;;;;;;;;;;;;;;;;BAR COLLISON CHECK;;;;;;;;;;;;;;;;;;;;;;;;;;

bar_hit_chk proc    
    push ax
    push bx
    push cx
    push dx
    
    mov dh, 1     ;row (0-24)
    mov dl, 75     ;column (0-79)
    mov ah, 2
    int 10h
    mov ax,Lcnt
    add ax, '0'
    mov cLiv, ax
    dec cLiv
    mov al,byte ptr cLiv   ;ASCII code of Character 
    mov bx,0
    mov bl,0010b   ;Green color
    mov cx,1      ;repetition count
    mov ah,09h
    int 10h

    mov dh, 23     ;row (0-24)
    mov dl, 23     ;column (0-79)
    mov ah, 2
    int 10h
    mov al,scr
    add al, '0'
    mov scrC, al
    mov al,byte ptr scrC   ;ASCII code of Character 
    mov bx,0
    mov bl,0010b   ;Green color
    mov cx,1      ;repetition count
    mov ah,09h
    int 10h


    mov dx, bby
    cmp dx, 165 ; striker surface check
    jl nikalja
    cmp dx, 170 ; striker missed
    jg fail 
    
    
    
    mov cx,barx   
    mov ax, bbx   
    cmp ax, cx  
    jl nikalja
    add cx , 70
    cmp ax, cx
    jg nikalja
    
    mov BUC, 1
    jmp nikalja
    
    
    fail:
    mov begin,0 
    dec Lcnt
    
        lives:
        cmp Lcnt,0
        je lost
        cmp Lcnt,2
        je twoli
        cmp Lcnt,1
        je oneli

        mov dh, 0     ;row (0-24)
        mov dl, 0     ;column (0-79)
        mov ah, 2
        int 10h

        mov dh, 160     ;row (0-24)
        mov dl, 20     ;column (0-79)
        mov ah, 2
        int 10h

        oneli:
        ;cursor position
        mov dh, 12     ;row (0-24)
        mov dl, 50     ;column (0-79)
        mov ah, 2
        int 10h
        mov dx, offset string3
        mov ah, 09H
        int 21H
        
        jmp now

        twoli:
        mov dh, 12     ;row (0-24)
        mov dl, 50     ;column (0-79)
        mov ah, 2
        int 10h
        mov dx, offset string2
        mov ah, 09H
        int 21H

        jmp now

        lost:
        mov dh, 12     ;row (0-24)
        mov dl, 50     ;column (0-79)
        mov ah, 2
        int 10h
        mov dx, offset string1
        mov ah, 09H
        int 21H
        yes:
        mov ah,1
        int 16h
        jz yes
        jmp main
        
        now:


        
        mov ah,1
        int 16h
        jz now
        ; mov ah,0
        ; int 16h
        ; cmp al ,20h
        ; je failagain
        ; jmp now
        ; jmp lives
        mov dh, 12     ;row (0-24)
        mov dl, 50     ;column (0-79)
        mov ah, 2
        int 10h
        mov dx, offset spacc
        mov ah, 09H
        int 21H


    failagain:
    
    je istap
    push ax
    push bx
    push cx
    push dx
    
    redball 0
    
    mov ax, barx
    mov bbx,ax
    add bbx,18
    
    mov bby,  163
    
    redball 3
    mov BUC, 1     ;monis
    mov BLC,0
    
    
    
    pop dx
    pop cx
    pop bx
    pop ax

    jmp nikalja
    
    
    
    istap:             
    jmp exit              
    nikalja:  


    
    pop dx
    pop cx
    pop bx
    pop ax
    ret
    bar_hit_chk endp



;;;;;;;;;;;;;;;;;;DSIPLAYING MENU PROV;;;;;;;;;;;;;;;;;;;;;;;;

menu PROC 


loop12:
mov ah, 0
mov al, 12h    ;320x200
int 10h
MOV AH, 15
MOV AL, 0
MOV CX, 0
MOV DH, 80
MOV DL, 80
MOV BH, 44h
INT 10h


mov ax,0
mov bx,0
mov cx,0
mov dx,0






mov ah, 6
mov al, 0
mov bh, 14     ;color
mov ch, 6     ;top row of window
mov cl, 20     ;left most column of window
mov dh, 8     ;Bottom row of window
mov dl, 58    ;Right most column of window
int 10h


chr ' ',0,0
chr 'B',7,32
chr 'R',7,33
chr 'I',7,34
chr 'C',7,35
chr 'K',7,36
chr ' ',7,37
chr 'B',7,38
chr 'R',7,39
chr 'E',7,40
chr 'A',7,41
chr 'K',7,42
chr 'E',7,43
chr 'R',7,44

;jmp loop12

chrr 'P',12,30
chrr 'R',12,31
chrr 'E',12,32
chrr 'S',12,33
chrr 'S',12,34
chrr ' ',12,35
chrr 49,12,36
chrr ' ',12,37
chrr 'F',12,38
chrr 'O',12,39
chrr 'R',12,40
chrr ' ',12,41
chrr 'N',12,42
chrr 'E',12,43
chrr 'W',12,44
chrr ' ',12,45
chrr 'G',12,46
chrr 'A',12,47
chrr 'M',12,48
chrr 'E',12,49


chrr 'P',14,29
chrr 'R',14,30
chrr 'E',14,31
chrr 'S',14,32
chrr 'S',14,33
chrr ' ',14,34
chrr 50,14,35
chrr ' ',14,36
chrr 'T',14,37
chrr 'O',14,38
chrr ' ',14,39
chrr 'R',14,40
chrr 'E',14,41
chrr 'S',14,42
chrr 'U',14,43
chrr 'M',14,44
chrr 'E',14,45
chrr ' ',14,46
chrr 'G',14,47
chrr 'A',14,48
chrr 'M',14,49
chrr 'E',14,50

chrr 'P',16,28
chrr 'R',16,29
chrr 'E',16,30
chrr 'S',16,31
chrr 'S',16,32
chrr ' ',16,33
chrr 51,16,34
chrr ' ',16,35
chrr 'F',16,36
chrr 'O',16,37
chrr 'R',16,38
chrr ' ',16,39
chrr 'I',16,40
chrr 'N',16,41
chrr 'S',16,42
chrr 'T',16,43
chrr 'R',16,44
chrr 'U',16,45
chrr 'C',16,46
chrr 'T',16,47
chrr 'I',16,48
chrr 'O',16,49
chrr 'N',16,50
chrr 'S',16,51


chrr 'P',18,29
chrr 'R',18,30
chrr 'E',18,31
chrr 'S',18,32
chrr 'S',18,33
chrr ' ',18,34
chrr 52,18,35
chrr ' ',18,36
chrr 'F',18,37
chrr 'O',18,38
chrr 'R',18,39
chrr ' ',18,40
chrr 'H',18,41
chrr 'I',18,42
chrr 'G',18,43
chrr 'H',18,44
chrr ' ',18,45
chrr 'S',18,46
chrr 'C',18,47
chrr 'O',18,48
chrr 'R',18,49
chrr 'E',18,50


chrr 'P',20,32
chrr 'R',20,33
chrr 'E',20,34
chrr 'S',20,35
chrr 'S',20,36
chrr ' ',20,37
chrr 53,20,38
chrr ' ',20,39
chrr 'T',20,40
chrr 'O',20,41
chrr ' ',20,42
chrr 'E',20,43
chrr 'X',20,44
chrr 'I',20,45
chrr 'T',20,46


again:
mov ah,0
int 16h
cmp al, 31h
je one
cmp al,32h
je two
cmp al, 33h
je three
cmp al, 34h
je four
cmp al, 35h
je exi
call menu
jz again

    RET
menu ENDP



;;;;;;;;;;;;;;;;SWAP BALL MOVEMENT;;;;;;;;;;;;;;;;;;

swapper:
    cmp BUC, 1
    je DownT
    jne UpT
    UpT:
    inc BUC
    ret
    DownT:
    dec BUC
    ret

;;;;;;;;;;;;;;;;DELAY PAGE;;;;;;;;;;;;;;;;;;

delaypage PROC 
    mov ah, 0
    mov al, 12h    ;320x200
    int 10h

    
    mov ah, 6
mov al, 0
mov bh, 0010b     ;color
mov ch, 6     ;top row of window
mov cl, 20     ;left most column of window
mov dh, 8     ;Bottom row of window
mov dl, 58    ;Right most column of window
int 10h




chrr 'P',12,30
chrr 'R',12,31
chrr 'E',12,32
chrr 'S',12,33
chrr 'S',12,34
chrr ' ',12,35
chrr 49,12,36
chrr ' ',12,37
chrr 'F',12,38
chrr 'O',12,39
chrr 'R',12,40
chrr ' ',12,41
chrr 'N',12,42
chrr 'E',12,43
chrr 'W',12,44
chrr ' ',12,45
chrr 'G',12,46
chrr 'A',12,47
chrr 'M',12,48
chrr 'E',12,49


chrr 'P',14,30
chrr 'R',14,31
chrr 'E',14,32
chrr 'S',14,33
chrr 'S',14,34
chrr ' ',14,35
chrr 50,14,36
chrr ' ',14,37
chrr 'T',14,38
chrr 'O',14,39
chrr ' ',14,40
chrr 'R',14,41
chrr 'E',14,42
chrr 'S',14,43
chrr 'U',14,44
chrr 'M',14,45
chrr 'E',14,46
chrr ' ',14,47
chrr 'G',14,48
chrr 'A',14,49
chrr 'M',14,50
chrr 'E',14,51


chrr 'P',18,30
chrr 'R',18,31
chrr 'E',18,32
chrr 'S',18,33
chrr 'S',18,34
chrr ' ',18,35
chrr 52,18,36
chrr ' ',18,37
chrr 'T',18,38
chrr 'O',18,39
chrr ' ',18,40
chrr 'E',18,41
chrr 'X',18,42
chrr 'I',18,43
chrr 'T',18,44

ag:
mov ah,0
int 16h
cmp al, 31h
je one
cmp al,32h
je two
cmp al, 33h
call menu
cmp al, 34h
je exi
jz ag
    RET
delaypage ENDP


;;;;;;;;;;;;;;;;;;;;;;;;;;LEVEL 2 WITH SAME MACROS AND PROCS;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

level2::

again2:
mov ah,1
int 16h
jz again2
; int 16h
; cmp al,08h
; je et
; jmp again2
; et:

mov ah, 0
mov al, 13h    ;320x200
int 10h

mov ah, 6
mov al, 0
mov bh, 0000b     ;color
mov ch, 0     ;top row of window
mov cl, 0     ;left most column of window
mov dh, 25     ;Bottom row of window
mov dl, 45     ;Right most column of window

int 10h



mov scrCount,0
mov ct ,0
mov cn, 0
mov con, 0
mov ccccot, 0
mov cnt ,0
mov coc , 0
mov scr,0
jmp falsemain2

blockcol2 MACRO X, Y
local gold2
    push ax
    push bx
    push cx
    push dx
    mov ax, bby
    mov bx, bbx
    mov cx, X
    mov dx, Y
    
    cmp dx, bby
    jl gold2
    sub dx, 8
    
    cmp bby, dx
    jl gold2
    
    
    mov dx, X 
    
    cmp bbx, dx
    jl gold2
    add dx, 32
    cmp dx, bbx
    jl gold2
    
    call swapper
    delblock X, Y
    inc scr
    ;inc scrC
    mov Y, 300
    cmp scr, 8
    je level3
    jne gold2
    mov ah,4ch
    int 21h
    
    gold2:
    pop dx
    pop cx
    pop bx
    pop ax                      
    
endm





; dbar macro A

; mov col, A
; call barrr2
; endm

redball2 macro A
    mov col, A
    call dball2
endm

chr2 MACRO a,rw,cm
mov ah, 2
mov dh, rw     ;row
mov dl, cm     ;column
int 10h
mov al,a    ;ASCII code of Character 
mov bx,0
mov bl,1111b   ;Green color
mov cx,1      ;repetition count
mov ah,09h
int 10h

ENDM

chr2r2 MACRO a,rw,cm
mov ah, 2
mov dh, rw     ;row
mov dl, cm     ;column
int 10h
mov al,a    ;ASCII code of Character 
mov bx,0
mov bl,0100b   ;Green color
mov cx,1      ;repetition count
mov ah,09h
int 10h

ENDM




main2 PROC
    


call menu

; again:
; mov ah,0
; int 16h
; cmp al, 31h
; je one2
; cmp al,32h
; je two2
; cmp al, 33h
; je three2
; cmp al, 34h
; je four2
; cmp al, 35h
; je exi
; call menu
; jz again


one2::


mov Lcnt,3
mov ax, 12h
int 10h
;cursor position
mov dh, 10     ;row (0-24)
mov dl, 34     ;column (0-79)
mov ah, 2
int 10h
Mov dx, offset myInput
Mov ah, 9
Int 21h

mov dx,0
mov ax,0

mov dh, 20     ;row (0-24)
mov dl, 25     ;column (0-79)
mov ah, 2
int 10h
Mov dx, offset backS
Mov ah, 9
Int 21h


mov si, offset username

newka2:
mov ah,1
int 16h
jz newka2


inc coc

mov ah,0
int 16h
cmp al,08h
je aagay2

mov [si], al


;setting cursor position
mov ah, 2
mov dh, 15     ;rowee
mov dl, 30     ;column
add dl,coc
int 10h

mov al,[si]    ;ASCII code of Character 
mov bx,0
mov bl,0100b   ;Green color
mov cx,1       ;repetition count
mov ah,09h
int 10h
inc si

cmp coc, 20
je aagay2

jmp newka2

aagay2:

call falsemain2
jmp exi

two2::

mov ax, 12h
int 10h
;call blackScreen
call falsemain2
jmp exi

three2::
mov ax, 12h
int 10h
call falsemain2
jmp exi

four2::
mov ax, 13h
int 10h
call falsemain2
jmp exi






main2 ENDP


falsemain2 PROC

;call blackScreen

mov ah, 0
mov al, 13h    ;320x200
int 10h
; VIDEO MODE

call dball2

Nblock block_1_X, block_1_Y, 11
Nblock block_2_X, block_2_Y, 11
Nblock block_3_X, block_3_Y, 10
Nblock block_4_X, block_4_Y, 11
Nblock block_5_X, block_5_Y, 12
Nblock block_6_X, block_6_Y, 4
Nblock block_7_X, block_7_Y, 5
Nblock block_8_X, block_8_Y, 10
Nblock block_9_X, block_9_Y, 10
Nblock block_10_X, block_10_Y, 11
Nblock block_11_X, block_11_Y, 12
Nblock block_12_X, block_12_Y, 4
Nblock b11x, block_13_Y, 5
Nblock block_14_X, block_14_Y, 10
Nblock block_15_X, block_15_Y, 5
Nblock block_16_X, block_16_Y, 10
Nblock block_17_X, block_17_Y, 9
Nblock block_18_X, block_18_Y, 11
Nblock block_19_X, block_19_Y, 8
Nblock block_20_X, block_20_Y, 10




;cursor position
mov dh, 1     ;row (0-24)
mov dl, 68     ;column (0-79)
mov ah, 2
int 10h

Mov dx, offset strLives
Mov ah, 9
Int 21h





mov dh, 23     ;row (0-24)
mov dl, 15     ;column (0-79)
mov ah, 2
int 10h
mov dx,0
Mov dx, offset scrStr
Mov ah, 9
Int 21h

mov dh, 1     ;row (0-24)
mov dl, 1     ;column (0-79)
mov ah, 2
int 10h

Mov dx, offset username
Mov ah, 9
Int 21h
; mov dh, 1     ;row (0-24)
; mov dl, 75     ;column (0-79)
; mov ah, 2
; int 10h
; mov ax,Lcnt
; add ax, '0'
; mov cLiv, ax
; mov dl, byte ptr cLiv
; Mov ah, 2
; int 21h


dbar 2


jmp repeater2


falsemain2 ENDP
jmp exit


dball2 proc
    push bx
    mov bx, bbx
    mov sx, bx
    add bx, 4 
    mov ex,   bx
    mov bx, bby
    mov sy, bx
    add bx, 4
    mov ey,   bx
    
    pop bx
    
    
    call create_obj2
ret
dball2 endp

create_obj2 proc
    push ax
    push cx
    push dx
     
    mov dx,sy
    mov cx,sx
    mov ah,0ch
    mov al,col

    L1:

    inc cx
    int 10h
    cmp cx,ex
    jne L1

    mov cx,sx
    inc dx
    cmp dx,ey
    jne L1
    
    pop dx
    pop cx
    pop ax
    ret
create_obj2 endp

delayer2  proc

mov cx,011111111111000b 

l:
loop l
ret
delayer2  endp

Blockins2 proc
    push ax
    push bx    
    mov sx, ax
     
    mov ax, bx
    mov bx, sx
    
    add bx, 30
    
    mov ex,bx
    
    mov sy, ax 
    
    mov bx,sy
                    
    add bx,7
    mov ey,bx
     
    call create_obj2
    pop bx
    pop ax 
ret
 Blockins2 endp

remBlock2 proc 
    
    push ax
    push bx
    push cx
    push dx
       
    mov sx, ax
    mov col, 0  
    mov ax, bx
    mov bx, sx
    
    add bx, 30
    
    mov ex,bx
    
    mov sy, ax 
    
    mov bx,sy
    
    add bx,7
    mov ey,bx
     
    call create_obj2 
    
    pop dx
    pop cx
    pop bx
    pop ax
    ret
    remBlock2 endp

barrr2 proc 



    push bx
    push cx
    
    mov bx, barx
    mov cx, bary   
    mov sx,bx
    add bx, 55
    mov ex,bx
    mov sy,cx
    mov ey,172
    call create_obj2
    
    pop cx
    pop bx
    ret
    barrr2 endp


repeater2:
    
    CALL    key_press_chk
            cmp begin,1
            

call wall_hit_chk2
call bar_hit_chk2

 blockcol2 block_1_X, block_1_Y
blockcol2 block_2_X, block_2_Y

blockcol2 block_3_X, block_3_Y
blockcol2 block_4_X, block_4_Y
blockcol2 block_5_X, block_5_Y
blockcol2 block_6_X, block_6_Y
blockcol2 block_7_X, block_7_Y
blockcol2 block_8_X, block_8_Y
blockcol2 block_9_X, block_9_Y
blockcol2 block_10_X, block_10_Y
blockcol2 block_11_X, block_11_Y
blockcol2 block_12_X, block_12_Y
blockcol2 b11x, block_13_Y
blockcol2 block_14_X, block_14_Y
blockcol2 block_15_X, block_15_Y
blockcol2 block_16_X, block_16_Y
blockcol2 block_17_X, block_17_Y
blockcol2 block_18_X, block_18_Y
blockcol2 block_19_X, block_19_Y
blockcol2 block_20_X, block_20_Y

dbar 2  
call ball_movement2   
call delayer2 

jmp repeater2


ajeebse2:
ret
ball_movement2 proc  

    
	inc indel
	cmp indel, delay2
	jne ajeebse2 
	mov indel, 0
    redball2 0  
    
	mov bx,bbx 
	cmp BLC, 1
	je Left
	jne Right
	
	Left:   
	sub bx, 2 
  
	jmp P2;  
	Right:   
	add bx, 2
   
	
	P2:
	mov bbx,  bx
	mov bx, bby
	cmp BUC, 1   
	je Up
	jne Down
	Up:
    sub bx, 2
    
	jmp P3
	Down:
    add bx, 2
    
	P3:
    mov bby,  bx
   
    redball2 3
    
ret
ball_movement2 endp


wall_hit_chk2 proc     
    
    mov bx, bbx
    mov cx, bby
    
    checkLeftRight:
    cmp bx, 25; max left
    jl goRight

    cmp bx, 290; Max Right
    jg goLeft

    jmp checkUpDown

    goRight:
    mov BLC, 0 
    jmp checkUpDown;

    goLeft:
    mov BLC, 1
    
    checkUpDown:
    
    cmp cx, 25;max top
    jl goDown
    cmp cx, 184;max bottom
    jg goUp
    
    
    jmp nothing
    goUp:                                            
    mov BUC,1
    jmp nothing
    goDown: 
    mov BUC, 0
    
    nothing:
    ret

    wall_hit_chk2 endp

bar_hit_chk2 proc    
    push ax
    push bx
    push cx
    push dx
    
    ;cursor position
    ; mov dh, 1     ;row (0-24)
    ; mov dl, 68     ;column (0-79)
    ; mov ah, 2
    ; int 10h

    ; Mov dx, offset strLives
    ; Mov ah, 9
    ; Int 21h
    mov dh, 1     ;row (0-24)
    mov dl, 75     ;column (0-79)
    mov ah, 2
    int 10h
    mov ax,Lcnt
    add ax, '0'
    mov cLiv, ax
    dec cLiv
    mov al,byte ptr cLiv   ;ASCII code of Character 
    mov bx,0
    mov bl,0010b   ;Green color
    mov cx,1      ;repetition count
    mov ah,09h
    int 10h

    mov dh, 23     ;row (0-24)
    mov dl, 23     ;column (0-79)
    mov ah, 2
    int 10h
    mov al,scr
    add al, '0'
    mov scrC, al
    mov al,byte ptr scrC   ;ASCII code of Character 
    mov bx,0
    mov bl,0010b   ;Green color
    mov cx,1      ;repetition count
    mov ah,09h
    int 10h








    mov dx, bby
    cmp dx, 165 ; striker surface check
    jl nikalja
    cmp dx, 170 ; striker missed
    jg fail 
    
    
    
    mov cx,barx   
    mov ax, bbx   
    cmp ax, cx  
    jl nikalja
    add cx , 55
    cmp ax, cx
    jg nikalja
    
    mov BUC, 1
    jmp nikalja
    
    
    fail:
    mov begin,0 
    dec Lcnt
    
        lives:
        cmp Lcnt,0
        je lost
        cmp Lcnt,2
        je two2li
        cmp Lcnt,1
        je one2li

        mov dh, 0     ;row (0-24)
        mov dl, 0     ;column (0-79)
        mov ah, 2
        int 10h

        mov dh, 160     ;row (0-24)
        mov dl, 20     ;column (0-79)
        mov ah, 2
        int 10h

        one2li:
        ;cursor position
        mov dh, 12     ;row (0-24)
        mov dl, 50     ;column (0-79)
        mov ah, 2
        int 10h
        mov dx, offset string3
        mov ah, 09H
        int 21H
        
        jmp now

        two2li:
        mov dh, 12     ;row (0-24)
        mov dl, 50     ;column (0-79)
        mov ah, 2
        int 10h
        mov dx, offset string2
        mov ah, 09H
        int 21H

        jmp now

        lost:
        mov dh, 12     ;row (0-24)
        mov dl, 50     ;column (0-79)
        mov ah, 2
        int 10h
        mov dx, offset string1
        mov ah, 09H
        int 21H
        yes:
        mov ah,1
        int 16h
        jz yes
        jmp main2
        
        now:


        
        mov ah,1
        int 16h
        jz now
        ; mov ah,0
        ; int 16h
        ; cmp al ,20h
        ; je failagain
        ; jmp now
        ; jmp lives
        mov dh, 12     ;row (0-24)
        mov dl, 50     ;column (0-79)
        mov ah, 2
        int 10h
        mov dx, offset spacc
        mov ah, 09H
        int 21H


    failagain:
    
    je istap
    push ax
    push bx
    push cx
    push dx
    
    redball2 0
    
    mov ax, barx
    mov bbx,ax
    add bbx,18
    
    mov bby,  163
    
    redball2 3
    mov BUC, 1     ;monis
    mov BLC,0
    
    
    
    pop dx
    pop cx
    pop bx
    pop ax

    jmp nikalja
    
    
    
    istap:             
    jmp exit              
    nikalja:  


    
    pop dx
    pop cx
    pop bx
    pop ax
    ret
    bar_hit_chk2 endp

level3::
mov scrCount,0
mov ct ,0
mov cn, 0
mov con, 0
mov ccccot, 0
mov cnt ,0
mov coc , 0
mov scr,0
jmp falsemain2

blockcol3 MACRO X, Y
local gold
local bigbang
    push ax
    push bx
    push cx
    push dx
    mov ax, bby
    mov bx, bbx
    mov cx, X
    mov dx, Y
    
    cmp dx, bby
    jl gold
    sub dx, 7
    
    cmp bby, dx
    jl gold
    
    
    mov dx, X 
    
    cmp bbx, dx
    jl gold
    add dx, 30
    cmp dx, bbx
    jl gold
    
    call swapper

   
    mov dx, block_18_X
    cmp dx, X
    je bigbang
    mov ax, checkup

    delblock3 X, Y
    inc scr
    ;inc scrC
    mov Y, 300
    cmp scr, 20
    jne gold
    mov ah,4ch
    int 21h
    
    bigbang:
   
    delblock3 X, Y
    delblock3 block_1_X, block_1_Y
    delblock3 block_3_X, block_3_Y
    delblock3 block_2_X, block_2_Y
    delblock3 block_5_X, block_5_Y
    delblock3 block_12_X, block_12_Y
    add scr, 5
    mov Y, 300
    cmp scr, 20
    jne gold
    mov ah, 4ch
    int 21h

    gold:
    pop dx
    pop cx
    pop bx
    pop ax                      
    
endm

delblock3 macro  A, B
    push ax
    push bx
    mov ax, A
    mov bx, B
    call remBlock3
    call collision_sound3     
    inc scrCount
   ; call create_objLivesscrs
    pop bx
    pop ax
endm

NBlock3 macro  A, B, C
    push ax
    push bx
    mov ax, A
    mov bx, B
    mov col, C
    call Blockins3
    pop bx
    pop ax
endm

dbar3 macro A

mov col, A
call barrr3
endm

redball3 macro A
    mov col, A
    call dball3
endm

chr3 MACRO a,rw,cm
mov ah, 2
mov dh, rw     ;row
mov dl, cm     ;column
int 10h
mov al,a    ;ASCII code of Character 
mov bx,0
mov bl,1111b   ;Green color
mov cx,1      ;repetition count
mov ah,09h
int 10h

ENDM

chr3r3 MACRO a,rw,cm
mov ah, 2
mov dh, rw     ;row
mov dl, cm     ;column
int 10h
mov al,a    ;ASCII code of Character 
mov bx,0
mov bl,0100b   ;Green color
mov cx,1      ;repetition count
mov ah,09h
int 10h

ENDM




main3 PROC
    

mov ax, @data
mov ds,ax
mov ax,0


call menu


one3::


mov Lcnt,3
mov ax, 12h
int 10h
;cursor position
mov dh, 10     ;row (0-24)
mov dl, 34     ;column (0-79)
mov ah, 2
int 10h
Mov dx, offset myInput
Mov ah, 9
Int 21h

mov dx,0
mov ax,0

mov dh, 20     ;row (0-24)
mov dl, 25     ;column (0-79)
mov ah, 2
int 10h
Mov dx, offset backS
Mov ah, 9
Int 21h


mov si, offset username
;call lines
newka:
mov ah,1
int 16h
jz newka


inc coc

mov ah,0
int 16h
cmp al,08h
je aagay

mov [si], al


;setting cursor position
mov ah, 2
mov dh, 15     ;row
mov dl, 30     ;column
add dl,coc
int 10h

mov al,[si]    ;ASCII code of Character 
mov bx,0
mov bl,0100b   ;Green color
mov cx,1       ;repetition count
mov ah,09h
int 10h
inc si

cmp coc, 20
je aagay

jmp newka

aagay:
call falsemain3
jmp exi

two3::
mov ax, 12h
int 10h
call falsemain3
jmp exi

three3::
mov ax, 12h
int 10h
call falsemain3
jmp exi

four3::
mov ax, 13h
int 10h
call falsemain3
jmp exi






main3 ENDP


falsemain3 PROC





mov ah, 0
mov al, 13h    ;320x200
int 10h
; VIDEO MODE
call dball3

NBlock3 block_1_X, block_1_Y, 11
NBlock3 block_2_X, block_2_Y, 11

NBlock3 block_3_X, block_3_Y, 10
NBlock3 block_4_X, block_4_Y, 11
NBlock3 block_5_X, block_5_Y, 12
NBlock3 block_6_X, block_6_Y, 14
NBlock3 block_7_X, block_7_Y, 5
NBlock3 block_8_X, block_8_Y, 10
NBlock3 block_9_X, block_9_Y, 10
NBlock3 block_10_X, block_10_Y, 11
NBlock3 block_11_X, block_11_Y, 12
NBlock3 block_12_X, block_12_Y, 14
NBlock3 b11x, block_13_Y, 5
NBlock3 block_14_X, block_14_Y, 10
NBlock3 block_15_X, block_15_Y, 4
NBlock3 block_16_X, block_16_Y, 10
NBlock3 block_17_X, block_17_Y, 9
NBlock3 block_18_X, block_18_Y, 11
NBlock3 block_19_X, block_19_Y, 8
NBlock3 block_20_X, block_20_Y, 10




;cursor position
mov dh, 1     ;row (0-24)
mov dl, 68     ;column (0-79)
mov ah, 2
int 10h

Mov dx, offset strLives
Mov ah, 9
Int 21h





mov dh, 23     ;row (0-24)
mov dl, 15     ;column (0-79)
mov ah, 2
int 10h
mov dx,0
Mov dx, offset scrStr
Mov ah, 9
Int 21h

mov dh, 1     ;row (0-24)
mov dl, 1     ;column (0-79)
mov ah, 2
int 10h

Mov dx, offset username
Mov ah, 9
Int 21h


dbar3 2


jmp repeater3


falsemain3 ENDP
jmp exit


dball3 proc
    push bx
    mov bx, bbx
    mov sx, bx
    add bx, 4 
    mov ex,   bx
    mov bx, bby
    mov sy, bx
    add bx, 4
    mov ey,   bx
    
    pop bx
    
    
    call create_obj
ret
dball3 endp

create_obj3 proc
    push ax
    push cx
    push dx
     
    mov dx,sy
    mov cx,sx
    mov ah,0ch
    mov al,col

    L1:

    inc cx
    int 10h
    cmp cx,ex
    jne L1

    mov cx,sx
    inc dx
    cmp dx,ey
    jne L1
    
    pop dx
    pop cx
    pop ax
    ret
create_obj3 endp

delayer3 proc

mov cx,011111111111000b 

l:
loop l
ret
delayer3 endp

Blockins3 proc
    push ax
    push bx    
    mov sx, ax
     
    mov ax, bx
    mov bx, sx
    
    add bx, 30
    
    mov ex,bx
    
    mov sy, ax 
    
    mov bx,sy
                    
    add bx,7
    mov ey,bx
     
    call create_obj3
    pop bx
    pop ax 
ret
 Blockins3 endp

remBlock3 proc 
    
    push ax
    push bx
    push cx
    push dx
       
    mov sx, ax
    mov col, 0  
    mov ax, bx
    mov bx, sx
    
    add bx, 30
    
    mov ex,bx
    
    mov sy, ax 
    
    mov bx,sy
    
    add bx,7
    mov ey,bx
     
    call create_obj3 
    
    pop dx
    pop cx
    pop bx
    pop ax
    ret
    remBlock3 endp

barrr3 proc 



    push bx
    push cx
    
    mov bx, barx
    mov cx, bary   
    mov sx,bx
    add bx, 55
    mov ex,bx
    mov sy,cx
    mov ey,172
    call create_obj3
    
    pop cx
    pop bx
    ret
    barrr3 endp


repeater3:
    
    CALL    key_press_chk3
            cmp begin,1
            

call wall_hit_chk3
call bar_hit_chk3

 blockcol3 block_1_X, block_1_Y
blockcol3 block_2_X, block_2_Y

blockcol3 block_3_X, block_3_Y
blockcol3 block_4_X, block_4_Y
blockcol3 block_5_X, block_5_Y
blockcol3 block_6_X, block_6_Y
blockcol3 block_7_X, block_7_Y
blockcol3 block_8_X, block_8_Y
blockcol3 block_9_X, block_9_Y
blockcol3 block_10_X, block_10_Y
blockcol3 block_11_X, block_11_Y
blockcol3 block_12_X, block_12_Y
blockcol3 b11x, block_13_Y
blockcol3 block_14_X, block_14_Y
blockcol3 block_15_X, block_15_Y
blockcol3 block_16_X, block_16_Y
blockcol3 block_17_X, block_17_Y
blockcol3 block_18_X, block_18_Y
blockcol3 block_19_X, block_19_Y
blockcol3 block_20_X, block_20_Y

dbar3 2  
call ball_movement3   
call delayer3

jmp repeater3



collision_sound3 proc
        push ax
        push bx
        push cx
        push dx
        mov     al, 182         ; Prepare the speaker for the
        out     43h, al         ;  note.
        mov     ax, 400        ; Frequency number (in decimal)
                                ;  for middle C.
        out     42h, al         ; Output low byte.
        mov     al, ah          ; Output high byte.
        out     42h, al 
        in      al, 61h         ; Turn on note (get value from
                                ;  port 61h).
        or      al, 00000011b   ; Set bits 1 and 0.
        out     61h, al         ; Send new value.
        mov     bx, 2          ; Pause for duration of note.
pause1:
        mov     cx, 65535
pause2:
        dec     cx
        jne     pause2
        dec     bx
        jne     pause1
        in      al, 61h         ; Turn off note (get value from
                                ;  port 61h).
        and     al, 11111100b   ; Reset bits 1 and 0.
        out     61h, al         ; Send new value.

        pop dx
        pop cx
        pop bx
        pop ax

ret
collision_sound3 endp

key_press_chk3 proc
    mov     ah,     1h
    int     16h         ; check keypress
    jz      nothing     ; no keypress
    mov     ah,     0h
    int     16h
    cmp     ax,     4D00h
    je      rightKey
    cmp     ax,     4B00h
    je      leftKey
    ; cmp     al,     08h
    ; je      exit
    cmp     al,     08h
    jne     here
    call     delaypage
    here:
    cmp     ax,     3920h;space to begin
    je      beg
    jne     nothing
    
    beg:
    mov begin,1
    
    nothing:
    ret  

    rightKey:     
    mov bx, Bnde
    cmp     barx, bx ;max right limit
    jg      nothing
    dbar3 0
    add     barx, 10
    dbar3 7
    cmp begin,0
   ; jz moveBallRight
    jmp     nothing
    
    
    leftKey:   
    mov bx, Bnds                            
    cmp     barx, bx ;max left limit
    jl      nothing
    dbar3 0
    sub     barx, 10
    dbar3 7
    cmp begin,0
    
   ;jz moveBLC
    jmp     nothing
    
    
   
    
    
   

key_press_chk3 endp

ajeebse3:
ret
ball_movement3 proc  
    
	inc indel
	cmp indel, delay2
	jne ajeebse3 
	mov indel, 0
    redball3 0  
    
	mov bx,bbx 
	cmp BLC, 1
	je Left
	jne Right
	
	Left:   
	sub bx, 2 
  
	jmp P2;  
	Right:   
	add bx, 2
   
	
	P2:
	mov bbx,  bx
	mov bx, bby
	cmp BUC, 1   
	je Up
	jne Down
	Up:
    sub bx, 2
    
	jmp P3
	Down:
    add bx, 2
    
	P3:
    mov bby,  bx
   
    redball3 3
    
ret
ball_movement3 endp


wall_hit_chk3 proc     
    
    mov bx, bbx
    mov cx, bby
    
    checkLeftRight:
    cmp bx, 25; max left
    jl goRight

    cmp bx, 290; Max Right
    jg goLeft

    jmp checkUpDown

    goRight:
    mov BLC, 0 
    jmp checkUpDown;

    goLeft:
    mov BLC, 1
    
    checkUpDown:
    
    cmp cx, 25;max top
    jl goDown
    cmp cx, 184;max bottom
    jg goUp
    
    
    jmp nothing
    goUp:                                            
    mov BUC,1
    jmp nothing
    goDown: 
    mov BUC, 0
    
    nothing:
    ret

    wall_hit_chk3 endp

bar_hit_chk3 proc    
    push ax
    push bx
    push cx
    push dx
    
  
    mov dh, 1     ;row (0-24)
    mov dl, 75     ;column (0-79)
    mov ah, 2
    int 10h
    mov ax,Lcnt
    add ax, '0'
    mov cLiv, ax
    dec cLiv
    mov al,byte ptr cLiv   ;ASCII code of Character 
    mov bx,0
    mov bl,0010b   ;Green color
    mov cx,1      ;repetition count
    mov ah,09h
    int 10h

    mov dh, 23     ;row (0-24)
    mov dl, 23     ;column (0-79)
    mov ah, 2
    int 10h
    mov al,scr
    add al, '0'
    mov scrC, al
    mov al,byte ptr scrC   ;ASCII code of Character 
    mov bx,0
    mov bl,0010b   ;Green color
    mov cx,1      ;repetition count
    mov ah,09h
    int 10h








    mov dx, bby
    cmp dx, 165 ; striker surface check
    jl nikalja
    cmp dx, 170 ; striker missed
    jg fail 
    
    
    
    mov cx,barx   
    mov ax, bbx   
    cmp ax, cx  
    jl nikalja
    add cx , 55
    cmp ax, cx
    jg nikalja
    
    mov BUC, 1
    jmp nikalja
    
    
    fail:
    mov begin,0 
    dec Lcnt
    
        lives:
        cmp Lcnt,0
        je lost
        cmp Lcnt,2
        je two3li
        cmp Lcnt,1
        je one3li

        mov dh, 0     ;row (0-24)
        mov dl, 0     ;column (0-79)
        mov ah, 2
        int 10h

        mov dh, 160     ;row (0-24)
        mov dl, 20     ;column (0-79)
        mov ah, 2
        int 10h

        one3li:
        ;cursor position
        mov dh, 12     ;row (0-24)
        mov dl, 50     ;column (0-79)
        mov ah, 2
        int 10h
        mov dx, offset string3
        mov ah, 09H
        int 21H
        
        jmp now

        two3li:
        mov dh, 12     ;row (0-24)
        mov dl, 50     ;column (0-79)
        mov ah, 2
        int 10h
        mov dx, offset string2
        mov ah, 09H
        int 21H

        jmp now

        lost:
        mov dh, 12     ;row (0-24)
        mov dl, 50     ;column (0-79)
        mov ah, 2
        int 10h
        mov dx, offset string1
        mov ah, 09H
        int 21H
        yes:
        mov ah,1
        int 16h
        jz yes
        jmp main3
        
        now:


        
        mov ah,1
        int 16h
        jz now
      
        mov dh, 12     ;row (0-24)
        mov dl, 50     ;column (0-79)
        mov ah, 2
        int 10h
        mov dx, offset spacc
        mov ah, 09H
        int 21H


    failagain:
    
    je istap
    push ax
    push bx
    push cx
    push dx
    
    redball3 0
    
    mov ax, barx
    mov bbx,ax
    add bbx,18
    
    mov bby,  163
    
    redball3 3
    mov BUC, 1     ;monis
    mov BLC,0
    
    
    
    pop dx
    pop cx
    pop bx
    pop ax

    jmp nikalja
    
    
    
    istap:             
    jmp exit              
    nikalja:  


    
    pop dx
    pop cx
    pop bx
    pop ax
    ret
    bar_hit_chk3 endp




exi::
;;;;;;;;;;;;;;;;;FILE HANDLING;;;;;;;;;;;;;;;;;;;;;;;;;


;;;;;;;;;;;;Create 
mov ah, 3CH ;service to create a file
mov cl, 2 ; 0 readonly, 1 hidden & 2 system file
mov dx, offset myfile
int 21h


mov ah, 3DH
mov al, 2 ; 0 for reading, 1 for writing. 2 for both
mov dx, offset myfile
int 21h
mov Filehandler,ax

;;;;;Append
mov cx,0
mov dx, 0
mov ah,42h
mov al,2 ; 0 beginning of file, 2 end of file
int 21h

;;;;;write
mov ah, 40H
mov bx, Filehandler
mov cx, a
mov dx, offset username
int 21h


mov ah, 40H
mov bx, Filehandler
mov cx, a
mov dx, offset strl1
int 21h


exit:


mov ah, 4ch
int 21h
end