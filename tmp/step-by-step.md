#### Hardware setup:

- Dell 7040 - small factor. 
- 2 disks:
  - nvme - 1TB
  - sata 2.5 - 1TB

#### 1. BIOS setup:
- F2 - bios, F12 - boot menu
- General:
  - Boot Sequence >> UEFI (+ Ubuntu as first option)
  - Advanced Boot Options >> nothing selected
  - UEFI Boot Path Security >> Never
- System Configuration
  - Integrated NIC >> Enable UEFI Network Stack (checked) + Enabled w/PXE
  - SATA Operation >> AHCI
  - Drives >> SATA-0, SATA-4, M.2 PCIe SSD-0 (all checked)
  - SMART Reporting >> Enable SMART Reporting (checked)
  - USB Configuration >> all enabled
  - Front USB Configuration >> all enabled
  - Rear USB Configuration >> all enabled
  - USB PowerShare >> all enabled
  - Audio >> all enabled
- Power Management
  - AC Recovery >> Power On (turn on server automatically when power is back)

- **Consider**: Secure Boot + Security Setup 


#### 2. Ubuntu install remarks:
- setup both cable and wifi connections (and set static ip for both in router later)
- setup nvme as system disk
- encrypt with LUKS - jb62 + recovery key in /var/log/installer
- in disk setup - stretch partition to maximum disk capacity

#### 3. SSH setup remarks:
- don't disable password until you set up all the keys
- once you do it don't forget to actually disable the password

#### 4. Encryption setup remarks:
- none

#### 5. Docker setup remarks:
- none

#### 6. Containers installations remarks:
- create docker network first! (app-network)
- joplin - what is user name and password? admin@localhost + admin
- n8n - in case of hard reset run `sudo docker volume rm n8n_n8n_data` to remove encryption key
- pg_dump only tables
- commands for creating custom containers
- remove ports when nginx setup

#### 7. Create veracrypt stick
- install only console version!
- --no-owner --no-group 
- exFat does not allow : in names
- some files get permission denied!



