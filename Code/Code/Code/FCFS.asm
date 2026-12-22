; ==========================================
; Module: FCFS Scheduling Algorithm
; Member: Hafsah Iqbal
; Project: CPU Scheduling Simulator
; ==========================================

chooseFCFS proc

    mov di,0ffffh       ; No process selected yet
    xor si,si           ; Start from first process

fcScan:

    cmp used[si],0      ; Check completed process
    jne fcNext          ; Skip completed process

    cmp di,0ffffh
    je fcTake           ; Select first available process

    mov ax,atime[si]    ; Load arrival time

    cmp ax,atime[di]    ; Compare arrival times
    jae fcNext          ; Keep earlier process

fcTake:

    mov di,si           ; Store selected process

fcNext:

    add si,2            ; Move to next process

    cmp si,nbytes       ; Check array limit
    jb fcScan           ; Continue searching

    mov si,di           ; Return selected process

    ret

chooseFCFS endp
