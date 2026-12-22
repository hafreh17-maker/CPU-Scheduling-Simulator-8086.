# CPU Scheduling Algorithm Simulator

Computer Organization and Assembly Language Lab  
Air University, Islamabad  
BSCS-F25-3B

## Project Overview

This project implements a CPU Scheduling Algorithm Simulator
using 8086 Assembly Language in EMU8086.

The simulator demonstrates how different CPU scheduling
algorithms select processes for execution and evaluates
their performance using waiting time and turnaround time.

## Algorithms Implemented

### First Come First Served (FCFS)

Processes are executed according to their arrival time.
The process that arrives first is executed first.

### Shortest Job First (SJF)

The available process with the shortest burst time is
selected for execution.

Both algorithms use non-preemptive scheduling.

## Project Features

- User input and validation
- Arrival time and burst time management
- FCFS scheduling
- SJF scheduling
- Idle CPU handling
- Completion time calculation
- Waiting time calculation
- Turnaround time calculation
- Average waiting and turnaround time
- Performance comparison

## Team Members

| Member | Responsibility |
|--------|----------------|
| Hafsah Iqbal | FCFS scheduling |
| Rida Fatima | Input validation, arrays and display |
| Eman Tahir | SJF scheduling and module integration |
| Jaweria | Time calculations and averages |

## Tools and Technologies

- 8086 Assembly Language
- EMU8086 Emulator
- GitHub

## Project Structure

| Folder | Description |
|--------|-------------|
| Code | Assembly source code and execution instructions |
| Report | Project documentation |
| Output | Execution screenshots and test cases |
| Analysis | Performance and memory evaluation |
| Presentation | Project slides and architecture diagram |

## How to Run

1. Open EMU8086.
2. Open the SCHED.ASM file.
3. Click Emulate.
4. Click Run.
5. Enter the number of processes.
6. Enter arrival and burst times.
7. Observe both scheduling results.

## Input Constraints

| Parameter | Range |
|-----------|-------|
| Number of Processes | 1-5 |
| Arrival Time | 0-99 |
| Burst Time | 1-99 |

## Sample Results

| Algorithm | Average Waiting Time | Average Turnaround Time |
|-----------|----------------------|-------------------------|
| FCFS | 117.25 | 191.25 |
| SJF | 98.75 | 172.75 |

The sample results demonstrate that SJF reduces the average
waiting time for the tested workload.
