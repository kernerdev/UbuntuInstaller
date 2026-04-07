# Automated (Ansible Ready) Ubuntu Installation for Proxmox

This repository provides the necessary configuration files and scripts to create automated (unattended) Ubuntu installations on a Proxmox Virtual Environment using cloud-init.

## Repository Contents

* **`user-data`**: Contains the core configuration directives for the automated Ubuntu installation.
* **`meta-data`**: An empty file strictly required by the cloud-init initialization process.
* **`create_iso.sh`**: A shell script used to bundle the configuration files into a bootable ISO image.

---

## Usage Guide

### 1. Generate the Cloud-Init ISO

Once your `user-data` is configured, build the cloud-init ISO image by executing the bash script:

```bash
./create_iso.sh
```

This script will generate a new file named `cidata.iso` in your current directory. 

### 2. Proxmox Virtual Machine Setup

To deploy the automated installation in Proxmox, follow these steps:

1.  **Upload the ISO:** Upload the generated `cidata.iso` to your Proxmox ISO storage.
2.  **Create a VM:** Create a new Virtual Machine in the Proxmox web interface.
3.  **Attach Media:** * Attach the **Original Ubuntu Server ISO** as the primary CD-ROM drive.
    * Attach the **`cidata.iso`** as a secondary CD-ROM drive.
4.  **Boot the VM:** Start the VM and ensure it boots from the original Ubuntu Server ISO.

### 3. Installation and Post-Install

The Ubuntu installer will automatically detect `cidata.iso` and use the configurations provided to perform an unattended installation. 

Once the installation process is completely finished:
1. Shut down the Virtual Machine.
2. Remove both CD-ROM drives (the Ubuntu ISO and the `cidata.iso`) from the VM's hardware configuration.
3. Start the VM to boot directly from the hard drive.


### 4. Test Ansible Connection

Once the VM is booted and you have the IP address, you can test the Ansible connection by running the following commands:

```bash
ssh-copy-id ansible@<IP_ADDRESS>
```

```bash
ansible all -i "<IP_ADDRESS>" -u ansible -m ansible.builtin.shell -a "uptime"
```

