#!/bin/bash
# Practical 3 - Directory-oriented commands
# <YOUR NAME> | <YOUR ROLL NO> | <YOUR GROUP> | Fundamentals of Computer Science (26CSE0107)
# Run section by section and take a screenshot of each output.

# 1. Where am I?
pwd

# 2. Create directories
mkdir -v dir_lab
mkdir -p -v dir_lab/level1/level2/level3
ls -R dir_lab

# 3. Move around
cd dir_lab/level1/level2
pwd
cd ..                         # one level up
pwd
cd -                          # back to the previous directory
cd ~                          # home directory
pwd
cd /                          # root directory
pwd
cd ~

# 4. Remove directories
rmdir -v dir_lab/level1/level2/level3
rmdir -v dir_lab/level1       # fails: directory not empty (take screenshot of the error)
rmdir -p -v dir_lab/level1/level2   # removes level2 then level1
ls -R dir_lab
rmdir -v dir_lab
