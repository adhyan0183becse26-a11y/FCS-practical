#!/bin/bash
# Practical 5 - Process creation and management: fork(), exec(), wait()
# <YOUR NAME> | <YOUR ROLL NO> | <YOUR GROUP> | Fundamentals of Computer Science (26CSE0107)
# Run section by section and take a screenshot of each output.

# 1. Compile the three programs (keep the .c files in this folder)
gcc -Wall fork_demo.c -o fork_demo
gcc -Wall wait_demo.c -o wait_demo
gcc -Wall exec_demo.c -o exec_demo

# 2. Run them
./fork_demo
./wait_demo
./exec_demo

# 3. Observe processes
echo "Shell PID: $$"
ps -o pid,ppid,stat,cmd
pstree -p $$ | head -5
