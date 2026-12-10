#!/bin/bash
# Practical 4 - Basic and user status commands
# <YOUR NAME> | <YOUR ROLL NO> | <YOUR GROUP> | Fundamentals of Computer Science (26CSE0107)
# Run section by section and take a screenshot of each output.

# 1. User and session information
whoami
id
who
tty

# 2. Privileges
sudo whoami                   # runs a command as root
# su - <another_user>         # switch user (needs that user's password); type exit to return

# 3. System information
uname -a
uname -r
hostname
uptime
uptime -p
free -h
date
date +"%d-%m-%Y %H:%M:%S"
cal
cal -3

# 4. Getting help
man ls | head -20             # full man page opens with: man ls  (press q to quit)
help cd | head -10            # help works for shell built-ins
ls --help | head -10

# 5. History
history | tail -10
# history -c                  # clears the history of this session

# 6. Screen and restart
clear
# sudo reboot                 # restarts the machine - run it ONLY when you want to
