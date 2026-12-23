executejob proc
    mov used[si],1   ; Prevent this job from running twice.
    call pid
    mov ax,atime[si]   ; Load current arrival into AX.
    call field
    mov ax,burst[si]
    call field
    call spaceout
    call spaceout
    call spaceout
    mov ax,clocknow
    call field
    mov ax,burst[si]
    add clocknow,ax   ; CT = start + BT.
    mov ax,clocknow
    call field
    mov ax,clocknow
    sub ax,atime[si]   ; TAT = CT - AT.
    add sumturn,ax   ; Accumulate turnaround time.
    push ax   ; Keep TAT while printing WT
    sub ax,burst[si]   ; WT = TAT - BT = start - AT.
    add sumwait,ax   ; Accumulate waiting time.
    call field
    pop ax   ; Restore TAT
    call spaceout
    call field
    call crlf
    ret
executejob endp

; AX = total. Divide by the process count.
; Multiply the remainder by 100 for two decimal places.
mean proc
    mov bx,nbytes
    shr bx,1   ; BX now holds the process count.
    xor dx,dx   ; Clear high half before unsigned division.
    div bx
    push dx
    call number
    mov dl,'.'
    call putch
    pop ax   ; Restore the saved value.
    mov cx,100   ; Scale remainder for two decimal places.
    mul cx
    div bx
    cmp ax,10
    jae fraction
    mov dl,'0'   ; Print a leading zero for fractions below 10.
    call putch
fraction:
    call number
    ret
mean endp
