#!/bin/bash
# Practical 13 - System performance monitoring
# <YOUR NAME> | <YOUR ROLL NO> | <YOUR GROUP> | Fundamentals of Computer Science (26CSE0107)
# Run section by section and take a screenshot of each output.

# 1. Install the tools
sudo apt update
sudo apt install htop sysstat -y

# 2. Overall load
uptime
nproc
lscpu | head -15

# 3. Processes
top -b -n 1 | head -15        # batch mode, one snapshot (run plain 'top' too; q to quit)
# htop                        # interactive: F6 sort, F10/q quit - take a screenshot
ps aux --sort=-%cpu | head -6
ps aux --sort=-%mem | head -6

# 4. Memory
free -h
vmstat 1 5

# 5. Disk
iostat
iostat -x 1 3
df -h
