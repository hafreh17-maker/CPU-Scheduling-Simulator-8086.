; Entry point for the entire simulator
org 100h
jmp start
atime dw 5 dup(0)   ; Five arrival times. DW reserves 2 bytes each.
burst dw 5 dup(0)   ; CPU time required by each process.
used dw 5 dup(0)   ; 0 = unfinished, 1 = completed.
nbytes dw 0   ; Number of processes times 2.
policy dw 0   ; 0 = FCFS, 1 = SJF.
clocknow dw 0   ; Simulated CPU time.
leftjobs dw 0   ; How many jobs still need to run?
sumwait dw 0   ; Total WT for the current run.
sumturn dw 0   ; Total TAT for the current run.
lowval dw 0   ; Minimum allowed value for this input.
include Input_Output.asm
include FCFS.asm
include SJF.asm
include Calculations.asm

start:
    push cs
    pop ds   ; Data and code share a segment
    call readJobs       ; Enter the workload once
    mov policy,0   ; Run FCFS first.
    mov dx,offset fmsg
    call schedule
    mov policy,1   ; Now run SJF.
    mov dx,offset smsg
    call schedule
    mov ax,4c00h   ; DOS exit with return code 0.
    int 21h

schedule proc
    call puts
    mov dx,offset heading
    call puts
    xor si,si   ; Start at P1, offset 0.
    mov clocknow,si
    mov sumwait,si
    mov sumturn,si
    mov ax,nbytes
    shr ax,1   ; Divide the byte offset or count by 2.
    mov leftjobs,ax
clearflags:
    mov used[si],0   ; Allow each process to run again.
    add si,2   ; Next word: offsets 0, 2, 4, 6, 8.
    cmp si,nbytes   ; Have we reached the end of the array?
    jb clearflags
dispatch:
    ; Find the next possible start time for either policy.
    call chooseFCFS
    mov ax,atime[si]
    cmp ax,clocknow
    jbe jobReady
    mov clocknow,ax     ; Skip the idle interval
jobReady:
    cmp policy,0
    je runSelected      ; FCFS already has its winner
    call chooseSJF      ; Recheck all ready jobs for SJF
runSelected:
    call executejob   ; Run that process and print its row.
    dec leftjobs   ; One fewer job remains.
    jnz dispatch   ; Repeat until every job has finished.
    mov dx,offset wmsg
    call puts
    mov ax,sumwait
    call mean
    mov dx,offset tmsg
    call puts
    mov ax,sumturn
    call mean
    call crlf
    ret
schedule endp
end start
