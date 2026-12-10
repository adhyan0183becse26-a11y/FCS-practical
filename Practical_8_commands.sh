#!/bin/bash
# Practical 8 - Basic Linux command-line operations
# <YOUR NAME> | <YOUR ROLL NO> | <YOUR GROUP> | Fundamentals of Computer Science (26CSE0107)
# Run section by section and take a screenshot of each output.

# 1. Workspace
mkdir -p ~/cli_lab/notes && cd ~/cli_lab
touch a.txt b.txt
printf "apple\nbanana\ncherry\ndate\nelderberry\n" > fruits.txt
ls -l

# 2. File management
cp fruits.txt notes/fruits_copy.txt
mv a.txt notes/
rm b.txt
ls -R

# 3. Viewing
cat fruits.txt
head -n 2 fruits.txt
tail -n 2 fruits.txt
wc -l fruits.txt
wc fruits.txt

# 4. Searching
grep "an" fruits.txt
grep -n -i "CHERRY" fruits.txt
find ~/cli_lab -name "*.txt"
find ~/cli_lab -type d

# 5. Getting help
man cp | head -15
cp --help | head -10
help pwd | head -5
type cd
which ls

# 6. Cleanup
cd ~
rm -r -i ~/cli_lab
