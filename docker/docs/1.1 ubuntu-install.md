## Ubuntu Server Installation – Basic Version

### 0. Navigation

Navigation in the installer is performed using the following keys: arrow keys ↑ ↓ are used for movement, **Enter** – to confirm, **Space** – to select options, and **Tab** – to move between fields. At the end of each screen, we select **Done** (or **Continue**) to proceed.


### 1. GRUB Boot Menu

After starting the computer from the installation media (USB drive or ISO image), the GRUB menu appears. We select the default option **Try or Install Ubuntu Server** and confirm with Enter.

<img alt="Ubuntu Server GRUB boot menu" src="assets/images/ubuntu-grub-menu.png" />

---

### 2. Language Selection

We select **English (UK)**. This way, the date and time format is similar to Polish standards (day/month/year, 24-hour clock), and the system remains in English, which makes it easier to find solutions to problems on the internet.

<img alt="Ubuntu installer language selection" src="assets/images/ubuntu-language-selection.png" />

---

### 3. Keyboard Layout

- **Layout:** Polish
- **Variant:** Polish

We do not select any additional options. We keep the standard Polish keyboard layout (programmer).

<img alt="Ubuntu keyboard layout selection" src="assets/images/ubuntu-keyboard-layout.png" />

---

### 4. Installation Type

We select **Ubuntu Server** (the regular version, **not** *minimized*). The option *Search for third-party drivers* we leave unchecked.

<img alt="Ubuntu Server installation type" src="assets/images/ubuntu-server-install-type.png" />

---

### 5. Network Configuration

#### Ethernet Cable

If a cable is connected, the network should be detected automatically, and the interface (e.g., `enp1s0`) will receive an IP address from DHCP (in the screenshot: `192.168.122.195/24`).

<img alt="Ubuntu Ethernet network configuration" src="assets/images/ubuntu-network-ethernet.png" />

#### Wi-Fi

If the computer has a Wi-Fi card, it can be configured via **Edit Wi-Fi**:

1. We select **Choose a visible network** and point to the network (or manually enter the name in the *Network Name* field).
2. We enter the password in the *Password* field.
3. We confirm by clicking the **Save** button.
4. **Before proceeding, we wait for the connection to be established and the interface to receive an IP address.**

<img alt="Ubuntu Wi-Fi configuration" src="assets/images/ubuntu-wifi-configuration.png" />

#### IP Address

For now, we keep the **automatic IP address assignment (DHCP)**. Some routers may assign a different address each time, so if you need to set a **static IP address**, you can:

- manually configure the interface on the network screen (*Edit IPv4* → *Manual*) or
- later change the settings in the Netplan configuration file, e.g., `/etc/netplan/50-cloud-init.yaml` (the filename may vary slightly), and then apply the changes with the `sudo netplan apply` command.

Alternatively, you can set up an address reservation (DHCP reservation) in the router.

---

### 6. Proxy

The **Proxy address** field we leave **empty** (we do not use a proxy).

<img alt="Ubuntu proxy configuration" src="assets/images/ubuntu-proxy-configuration.png" />

---


### 7. Ubuntu Archive Mirror

The installer by default suggests a mirror server corresponding to our location (e.g., `http://pl.archive.ubuntu.com/ubuntu/`). We keep the default address and wait for the server test to complete (the message *The mirror location is being tested*), and then proceed.

<img alt="Ubuntu archive mirror configuration" src="assets/images/ubuntu-archive-mirror.png" />

---

### 8. Disk Configuration

#### Screen 1 – Disk Selection

<img alt="Ubuntu disk setup with LVM" src="assets/images/ubuntu-disk-setup-lvm.png" />

- We select **Use an entire disk** and point to the disk intended for the system (in the screenshot `/dev/vda`, 25 GB).
- there are 2 options - (de)select **Encrypt the LVM group** based on what you need:
  - **no encryption** (simple, not secure in case of stolen disk, easy to set up and automate boot ups):
  
  - **full disk encryption** (secure but requires additional setup - for automation it may require additional always-on device in local network)




**Warning:** installation **overwrites the entire selected disk** – all data on it will be lost.

<img alt="Ubuntu disk setup with LVM" src="assets/images/ubuntu-disk-setup-lvm.png" />

#### Screen 2 – Layout Summary

The installer shows the proposed disk layout:
 
| Mount Point | Size | Type | Device |
|---|---|---|---|
| `/` | approx. 11.5 GB | ext4 | LVM Logical Volume (`ubuntu-lv`) |
| `/boot` | 2 GB | ext4 | disk partition |
| – | 1 MB | BIOS grub spacer | partition 1 |
 
> **Tip:** by default, the installer allocates to the `/` volume only part of the volume group space `ubuntu-vg`. The remaining part (in the screenshot approximately 11.5 GB) remains as *free space*. You can use it immediately by editing `ubuntu-lv` and setting its maximum size, or later by extending the volume with the command:
>
> ```bash
> sudo lvextend -r -l +100%FREE /dev/ubuntu-vg/ubuntu-lv
> ```
 
<img alt="Ubuntu disk layout summary with LVM" src="assets/images/ubuntu-disk-summary-lvm.png" />

I recommend immediately allocating 100% of free space to `/`. To do this, we press space at the `ubuntu-lv` position, select `Edit`, enter the maximum value in the `Size` field, and then select `Save`.

<img alt="Ubuntu LVM logical volume size configuration" src="assets/images/ubuntu-lvm-volume-size.png" />


---

### 9. User Profile

We complete the data:

| Field | Description | Example |
|---|---|---|
| **Your name** | First name / username | `bk` |
| **Your server's name** | Server name (hostname) visible on the network | `bk-server` |
| **Pick a username** | User login | `bk` |

A password is also needed to execute commands via `sudo`, even when we later log in via SSH.

<img alt="Ubuntu user profile setup" src="assets/images/ubuntu-user-profile.png" />

---

### 10. Ubuntu Pro

We select **Skip for now** – we do not activate Ubuntu Pro. If needed, it can be done later with the `pro attach` command.

<img alt="Ubuntu Pro selection screen" src="assets/images/ubuntu-pro-skip.png" />

---

### 11. SSH Configuration

We check **Install OpenSSH server** so that we can connect to the server remotely.

- *Allow password authentication over SSH* – remains checked (password login).
- *Import SSH key* – optional; if we do not import a key, we leave it unchanged (*No authorized key*).

Connection from another computer:

```bash
ssh bk@<server-ip-address>
```

<img alt="Ubuntu OpenSSH server setup" src="assets/images/ubuntu-ssh-setup.png" />

---

### 12. Additional Packages (Featured Server Snaps)

We do not check any package – we install only the base system. We proceed with the **Done** button. Everything that is needed can be installed later.

<img alt="Ubuntu featured server snaps selection" src="assets/images/ubuntu-featured-server-snaps.png" />

---

### 13. Completion

After confirming the last screen, the actual installation will begin. When it is finished (the **Reboot Now** button appears):

1. We select **Reboot Now**.
2. After the message appears, we remove the installation media and press Enter.
3. After restart, we log in with the created user.

The server's IP address can be checked with the command:

```bash
ip a
```

---

### 14. Updates

Finally, it's worth updating the system before proceeding with installing additional programs.
```
sudo apt update
sudo apt upgrade -y
```
