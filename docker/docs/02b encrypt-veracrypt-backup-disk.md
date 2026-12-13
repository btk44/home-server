### 0. Setup assumptions

**Important note**: this encryption will work in all operating systems but requires additional software (VeraCrypt CLI/GUI). If you need Linux only solution then go with **[LUKS encryption](./02a%20encrypt-luks-backup-disk.md)** setup.

This setup assumes that you have:
- Ubuntu server installed
- OpenSSH server installed during Ubuntu installation process and have it configured with passwords or keys
- additional disk build in server pc or attached to it

### 1. Install packages

Below packages should be already installed in Ubuntu, but in case they are missing run command:
```bash
sudo apt update
sudo apt install -y wget fuse3 dmsetup
```

Verify your system specs:
```bash
lsb_release -rs
dpkg --print-architecture
```
In my case it is:
```
Description:	Ubuntu 26.04.1 LTS
Release:	    26.04
Codename:	    resolute
amd64
```
For my setup I'll run following get and install commands:
```bash
wget https://github.com/veracrypt/VeraCrypt/releases/download/VeraCrypt_1.26.31/veracrypt-console-1.26.31-Ubuntu-26.04-amd64.deb
sudo apt install ./veracrypt-console-1.26.31-Ubuntu-26.04-amd64.deb
```
VeraCrypt console version should now be installed.

### 2. Identify and encrypt the disk

Once the disk is attached to Ubuntu server run following command:
```
lsblk -o NAME,SIZE,MODEL,SERIAL,FSTYPE,MOUNTPOINTS
```
You should see output similar to this:
```
NAME                          SIZE MODEL           SERIAL          FSTYPE      MOUNTPOINTS
...
loop3                         1.5M                                 squashfs    /snap/hwctl/131
sdb                         931.5G Samsung SSD 870 xxxxxxxxxxxxxxx
└─sdb1                      931.5G                                 exfat
nvme0n1                     931.5G CT1000P3PSSD8   xxxxxxxxxxxx
├─nvme0n1p1                     1G                                 vfat        /boot/efi
```

In this case it is `sdb`
- if you want to encrypt whole disk you need to remove all partitions first:
  ```bash
  sudo wipefs -a /dev/sdb
  ```
- run following command to run veracrypt interactive tool:
  ```bash
  sudo veracrypt -t -c
  ```
- you will be asked multiple questions. You can pick following options:
  ```
  Volume type:
    1) Normal
  Enter volume path: /dev/sdb  <----- in case you want only 1 partition: /dev/sdb1
  Encryption Algorithm:
    1) AES
  Key derivation function:
    1) HMAC-SHA-512
  Filesystem:
    7) exFAT  <------------------- to keep the disk cross platform compatibile
  Enter password:  <-------------- enter and reenter your passphrase
  Enter PIM:       <-------------- leave empty
  Enter keyfile path [none]: <---- leave empty
  Please type at least 320 randomly chosen characters and then press Enter:
  -- type as many random characters as you like now and press enter --
  ```
- wait until the prompt says that the task was done (it may take a while!)

The disk is set up.

### 3. Mount, save and umount

Once the disk is set up we can perform a backup:
- mount disk:
  ```bash
  sudo mkdir -p /mnt/backup-vera
  sudo veracrypt --text --mount /dev/sdb /mnt/backup-vera
  ```
- you will be asked for your sudo password and then:
  ```
  Enter password for /dev/sdb: <--------- your encryption password
  Enter PIM for /dev/sdb:  <------------------------------- empty
  Enter keyfile [none]:    <------------------------------- empty
  Protect hidden volume (if any)? (y=Yes/n=No) [No]: <----- empty
  ```
- enter only the password, the rest should be empty
- run backup
  ```bash
  sudo rsync -aHAX --numeric-ids /home/ /mnt/backup-vera/home/
  ```
- unmount
  ```bash
  sudo sync
  sudo veracrypt --text --unmount /mnt/backup-vera/
  ```
### 4. Using GUI

If you have your disk set up and want to read it in any operating OS you can install VeraCrypt GUI version that can be found here: **[VeraCrypt downloads](https://veracrypt.io/en/Downloads.html)**. Once it is done:
- plug your encrypted disk in and run VeraCrypt. 
- you should see following window. Hit `Select Device` and pick your disk then hit `OK`
  <img alt="VeraCrypt gui pick a disk" src="../../assets/images/veracrypt-gui-mount.png" />
- then hit `Mount` in bottom left corner and you will be prompted for disk passphrase (you may also be prompted for your admin account password):
  <img alt="VeraCrypt gui mount" src="../../assets/images/veracrypt-gui-pass.png" />
- after providing the password the disk should be mounted. Double clicking on the disk should open file explorer
- when you're done with changes you can click `Unmount` and detach the disk