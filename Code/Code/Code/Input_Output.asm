intro db 'CPU Scheduling Simulator',13,10,'Enter processes (1-5): $'
arrmsg db ' Arrival Time (0-99): $'
burstmsg db ' Burst Time (1-99): $'
errormsg db 'Invalid input. Try again: $'
fmsg db 13,10,'FCFS$'
smsg db 13,10,'SJF$'
heading db 13,10,'ID  AT  BT  Start  CT  WT  TAT',13,10,'$'
wmsg db 'Mean WT = $'
tmsg db '   Mean TAT = $'
newline db 13,10,'$'
buf db 12,0,12 dup(0)   ; Capacity, typed length, input bytes.

readJobs proc
    mov dx,offset intro
    call puts
getcount:
    mov ax,1
    call readnum
    cmp ax,5
    jbe countok   ; Accept counts from 1 through 5.
    mov dx,offset errormsg
    call puts
    jmp getcount
countok:
    shl ax,1   ; Multiply count by 2 for word offsets.
    mov nbytes,ax
    xor si,si   ; Start at P1, offset 0.
readjob:
    call pid
    mov dx,offset arrmsg
    call puts
    xor ax,ax
    call readnum
    mov atime[si],ax   ; Store this arrival. Zero is allowed.
    call pid
    mov dx,offset burstmsg
    call puts
    mov ax,1
    call readnum
    mov burst[si],ax   ; Store this burst. Minimum is 1.
    add si,2   ; Next word: offsets 0, 2, 4, 6, 8.
    cmp si,nbytes   ; Have we reached the end of the array?
    jb readjob
    ret
readJobs endp

readnum proc
    mov lowval,ax
retryinput:
    mov dx,offset buf
    mov byte ptr buf[1],0
    mov ah,0ah   ; DOS buffered keyboard input.
    int 21h
    call crlf
    xor cx,cx
    mov cl,buf[1]   ; Number of characters entered.
    jcxz invalid   ; Reject an empty line.
    cmp cx,2
    ja invalid
    mov bx,2   ; First typed character starts at byte 2.
    xor ax,ax
nextdigit:
    mov dl,buf[bx]
    sub dl,'0'   ; Convert ASCII digit to its numeric value.
    cmp dl,9
    ja invalid
    mov dh,0
    push dx
    mov dx,10
    mul dx   ; Multiply the previous value by 10.
    pop dx
    add ax,dx   ; Append the new digit.
    inc bx
    loop nextdigit   ; Decrease CX and repeat if nonzero.
    cmp ax,lowval
    jb invalid
    ret
invalid:
    mov dx,offset errormsg
    call puts
    jmp retryinput
readnum endp

pid proc
    mov dl,'P'
    call putch
    mov ax,si
    shr ax,1   ; Divide the byte offset or count by 2.
    inc ax
    call number
    ret
pid endp
field proc
    call spaceout
    cmp ax,100
    jae fullwidth
    call spaceout
    cmp ax,10
    jae fullwidth
    call spaceout
fullwidth:
    call number
    ret
field endp
number proc
    push bx
    push cx
    mov bx,10
    xor cx,cx
splitnum:
    xor dx,dx   ; Clear high half before unsigned division.
    div bx
    push dx
    inc cx
    or ax,ax
    jnz splitnum
showdigit:
    pop dx
    add dl,'0'   ; Convert numeric digit back to ASCII.
    call putch
    loop showdigit
    pop cx
    pop bx
    ret
number endp
spaceout proc
    mov dl,' '
    call putch
    ret
spaceout endp
putch proc
    push ax   ; Save AX on the stack.
    mov ah,2   ; DOS function 02h prints DL.
    int 21h
    pop ax   ; Restore the saved value.
    ret
putch endp
crlf proc
    mov dx,offset newline
    call puts
    ret
crlf endp
puts proc
    mov ah,9   ; DOS function 09h prints a string.
    int 21h
    ret
puts endp
