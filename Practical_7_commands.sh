#!/bin/bash
# Practical 7 - Version control with Git (local)

# 1. Install and configure
sudo apt install git -y
git --version
git config --global user.name "<YOUR NAME>"
git config --global user.email "<YOUR EMAIL>"
git config --list

# 2. Create a repository
mkdir -p ~/git_lab && cd ~/git_lab
git init
git status

# 3. First commit
echo "Hello Git" > file1.txt
git status
git add file1.txt
git commit -m "Add file1.txt"

# 4. Second commit with a change
echo "Second line" >> file1.txt
git diff
git add file1.txt
git commit -m "Update file1.txt"

# 5. History
git log
git log --oneline
git show --stat HEAD
git status
