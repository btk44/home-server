**English** | [Polski](./README.pl.md)

## Server setup description
The main objective of this setup is to setup a PC in a local network that will be a home server. The server will provide multiple services like:
- nginx proxy manager - for easy-to-remember urls and ssl certificates
- filebrowser - for web-based file storage
- samba explorer - for pc to pc network shared directories
- postgres database
- vaultwarden - bitwarden password manager clone
- joplin - server for notes in md form
- n8n - workflow builder for any automations


The server will be be hosted on Ubuntu Server and all disks will be encrypted.

### Advanteges:
- all data stays local, no 3rd parties involved
- full control over disks and applicatons installed
- full disk encryptions to ensure data protection in case of theft

### Challenges:
- you have to maintain the infrastructure
- encryption requires passphrase each time server boots up (can be solved with 2nd device and tang server)
- no second location backup (can be solved if you have second server i.e. at parents house)

### Start here: ****-------->> [setup guides](./docker/docs/en/1.0%20server%20setup.md) <<--------****

### To do: 
- setup instructions for tang server and auto boot up
- second server setup with sync both ways over vpn
- multilanguage docs
- wireguard
