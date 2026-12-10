#!/bin/bash
# Practical 6 - Linux memory management: free, vmstat, malloc, sbrk
# <YOUR NAME> | <YOUR ROLL NO> | <YOUR GROUP> | Fundamentals of Computer Science (26CSE0107)
# Run section by section and take a screenshot of each output.

# 1. System memory
free -h
free -m
vmstat
vmstat 1 5                    # 5 samples, 1 second apart
cat /proc/meminfo | head -10

# 2. sbrk demo
gcc -Wall sbrk_demo.c -o sbrk_demo
./sbrk_demo

# 3. malloc demo - watch VSZ and RSS of the running process
gcc -Wall malloc_demo.c -o malloc_demo
./malloc_demo &
sleep 1; ps -o pid,vsz,rss,cmd -p $!     # VSZ large, RSS small (not touched yet)
sleep 3; ps -o pid,vsz,rss,cmd -p $!     # RSS grows after memset
wait
