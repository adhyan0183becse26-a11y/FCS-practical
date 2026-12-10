#!/bin/bash
# Practical 11 - Cloud VM on Google Compute Engine

# 1. Set up the CLI
gcloud auth login
gcloud config set project "<PROJECT_ID>"   # replace with your project ID

# 2. Create the VM
gcloud compute instances create fcs-vm \
    --zone=asia-south1-a \
    --machine-type=e2-micro \
    --image-family=ubuntu-2404-lts-amd64 \
    --image-project=ubuntu-os-cloud
gcloud compute instances list

# 3. Connect (opens an SSH session on the VM)
gcloud compute ssh fcs-vm --zone=asia-south1-a

# 4. Run INSIDE the VM, then type exit
#    uname -a
#    lsb_release -a
#    whoami
#    mkdir cloud_lab && cd cloud_lab
#    echo "Hello from the cloud" > hello.txt && cat hello.txt
#    free -h && df -h
#    exit

# 5. Stop, then delete (do this to avoid charges)
gcloud compute instances stop fcs-vm --zone=asia-south1-a
gcloud compute instances delete fcs-vm --zone=asia-south1-a
