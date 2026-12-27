## Step by step setup:

1. Install Ubuntu Server: ---------------------------**>> [link](./01%20ubuntu-install.md)**
   
   There are two options in this documentation:
    - no disk encryption - easiest one (server can automatically boot up with no extra setup, not secure though)
    - full disk encryption (requires additional setup to boot up via ssh or additional always-on device for automated boot up, more secure but complex setup)
    - no more hybrid setups are described here (i.e. data partition encryption only, etc.) 

2. Set up SSH keys and boot up unlocking: ------**>> [link](./01a%20ubuntu-encryption-ssh-setup.md)**

    - boot up unlocking is only for full server disk encryption
    - ssh keys are recommended for all setups

3. Install docker:  -----------------------------------**>> [link](./01b%20docker-install.md)** 
4. Prepare LUKS encrypted backup disk: ---------**>> [link](./02a%20encrypt-luks-backup-disk.md)**

    - LUKS encryption is dedicated for linux (not cross platform)

5. Prepare VeraCrypt encrypted backup disk: ----**>> [link](./02b%20encrypt-veracrypt-backup-disk.md)**

    - VeraCrypt encryption is cross-platform but requires addional packages to be installed

6. Create base docker setup: ----------------------**>> [link](./03%20create-docker-setup.md)**
7. Create containers:

    - Nignx Proxy Manager ---**>> [link](./03a%20create-nginx-container.md)**

      Proxy manager lets users use human redeable urls in web browser to access web based services, i.e. for filebrowser use *files.myserver.com* instead of *192.168.1.88:9870*. It also provides SSL certificates so the browser will not show *Not secure* warnings when accessing our own server.   
      
      ---

    - Filebrowser ---**>> [link](./03b%20create-filebrowser-container.md)**

      Very simple web interface for files management. It is very fast and lightweight. But it should not be exposed to public internet because it is not fully secure. It may also be less comfortable to use with smartphones (it does not have dedicated app to easily share files like images). Good for smartphones like pixel where you can have a split screen between apps and you can drag-drop files.

      ---

    - Samba ---**>> [link](./03c%20create-samba-container.md)**

      Simple container for sharing data through the file explorer in local network.

      ---

    - Portainer ---**>> [link](./03d%20create-portainer-container.md)**

      Web interface for docker management. Very comfortable especially if you don't like terminal use.

      ---

    - Vaultvarden ---**>> [link](./03e%20create-vaultwarden-container.md)**

      Bitwarden password manager clone - fully compatibile with bitwarden apps.

      ---

    - Postgres ---**>> [link](./03f%20create-postgres-container.md)**

      Database container dedicated for any database users may need and for other containers to keep persistent data i.e. Joplin, n8n

      ---

    - Joplin ---**>> [link](./03g%20create-joplin-container.md)**

      Server for note taking app with the same name. It has both desktop and mobile apps that can be connected to it. The server takes care of notes synchronization.

      ---

    - N8N ---**>> [link](./03h%20create-n8n-container.md)**
      
      Powerful workfolw builder app for making all kinds of automations with many apps integrations.

      ---