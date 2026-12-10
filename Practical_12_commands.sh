#!/bin/bash
# Practical 12 - Virtualization with Oracle VirtualBox
# <YOUR NAME> | <YOUR ROLL NO> | <YOUR GROUP> | Fundamentals of Computer Science (26CSE0107)
# Run section by section and take a screenshot of each output.

# You can do all of this in the VirtualBox GUI (New > settings > Start).
# Section A runs on the HOST (needs VBoxManage in PATH). Section B runs INSIDE the guest.

# ---------- A. Host: create and manage the VM ----------
VBoxManage --version
VBoxManage list ostypes | grep -i "Ubuntu_64"
VBoxManage createvm --name "UbuntuVM" --ostype Ubuntu_64 --register
VBoxManage modifyvm "UbuntuVM" --memory 4096 --cpus 2 --vram 16 --nic1 nat
VBoxManage createmedium disk --filename "$HOME/VirtualBox VMs/UbuntuVM/UbuntuVM.vdi" --size 25600 --format VDI
VBoxManage storagectl "UbuntuVM" --name "SATA" --add sata --controller IntelAhci
VBoxManage storageattach "UbuntuVM" --storagectl "SATA" --port 0 --device 0 --type hdd --medium "$HOME/VirtualBox VMs/UbuntuVM/UbuntuVM.vdi"
VBoxManage storagectl "UbuntuVM" --name "IDE" --add ide
VBoxManage storageattach "UbuntuVM" --storagectl "IDE" --port 0 --device 0 --type dvddrive --medium "<PATH_TO_UBUNTU_ISO>"
VBoxManage list vms
VBoxManage showvminfo "UbuntuVM" | head -20
VBoxManage startvm "UbuntuVM"

# ---------- B. Guest: verify after installing Ubuntu ----------
# uname -a
# lsb_release -a
# nproc && free -h && df -h
# systemd-detect-virt          # prints: oracle (shows you are inside VirtualBox)

# ---------- C. Host: stop the VM ----------
# VBoxManage controlvm "UbuntuVM" acpipowerbutton
# VBoxManage controlvm "UbuntuVM" poweroff
