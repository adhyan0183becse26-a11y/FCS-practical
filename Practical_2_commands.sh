#!/bin/bash
# Practical 2 - Basic Linux commands: navigation, file manipulation, viewing
# <YOUR NAME> | <YOUR ROLL NO> | <YOUR GROUP> | Fundamentals of Computer Science (26CSE0107)
# Run section by section and take a screenshot of each output.

# 1. Setup and navigation
pwd
mkdir -p ~/linux_lab/docs
cd ~/linux_lab
ls -la

# 2. Create a file with redirection
echo "Line 1: Linux system administration" > sample.txt
echo "Line 2: Command line interface basics" >> sample.txt

# 3. Copy, move (rename)
cp -v sample.txt docs/sample_backup.txt
mv -v sample.txt primary.txt
ls -lh
ls -R

# 4. Viewing files
cat -n primary.txt
# less /etc/passwd            # interactive: press q to quit; take screenshot, then exit

# 5. Locating commands and documentation
whereis ls
whatis cat
whatis less

# 6. Safe cleanup (asks for confirmation; answer y)
cd ~
rm -r -i ~/linux_lab
