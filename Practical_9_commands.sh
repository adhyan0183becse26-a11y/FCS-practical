#!/bin/bash
# Practical 9 - GitHub repository: synchronising local and remote
# <YOUR NAME> | <YOUR ROLL NO> | <YOUR GROUP> | Fundamentals of Computer Science (26CSE0107)
# Run section by section and take a screenshot of each output.

# Before starting: create an EMPTY repository on github.com (no README), e.g. fcs-practicals.
# GitHub asks for a Personal Access Token (not your password) when you push over HTTPS.

# 1. Local repository
mkdir -p ~/fcs_github && cd ~/fcs_github
git init
git branch -M main
echo "# FCS Practicals" > README.md
git add README.md
git commit -m "Initial commit"

# 2. Connect to the remote and push
git remote add origin "https://github.com/<USERNAME>/<REPO>.git"   # replace <USERNAME> and <REPO>
git remote -v
git push -u origin main

# 3. Change on GitHub (edit README in the browser), then bring it down
git pull origin main
git log --oneline

# 4. Another local change and push
echo "Practical 9 done" >> README.md
git add README.md
git commit -m "Update README"
git push

# 5. Clone the repository into a new folder
cd ~
git clone "https://github.com/<USERNAME>/<REPO>.git" fcs_clone
ls fcs_clone
