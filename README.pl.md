[English](./README.md) | **Polski**

## Opis konfiguracji serwera

Celem tej konfiguracji jest przygotowanie komputera w sieci lokalnej, który będzie pełnić funkcję serwera domowego. Serwer będzie udostępniać usługi takie jak:
- nginx proxy manager - zapewnia łatwe do zapamiętania adresy URL i certyfikaty SSL
- filebrowser - umożliwia przechowywanie plików przez interfejs internetowy
- samba explorer - udostępnia katalogi między komputerami w sieci
- baza danych postgres
- vaultwarden - klon menedżera haseł Bitwarden
- joplin - serwer notatek w formacie Markdown
- n8n - narzędzie do tworzenia przepływów pracy i automatyzacji

Serwer będzie działać na Ubuntu Server, a wszystkie dyski będą zaszyfrowane.

### Zalety:
- wszystkie dane pozostają lokalnie, bez udziału stron trzecich
- pełna kontrola nad dyskami i zainstalowanymi aplikacjami
- pełne szyfrowanie dysków chroni dane w razie kradzieży

### Wyzwania:
- konieczność utrzymywania infrastruktury
- szyfrowanie wymaga podania hasła przy każdym uruchomieniu serwera (można to rozwiązać za pomocą drugiego urządzenia i serwera Tang)
- brak kopii zapasowej w innej lokalizacji (można to rozwiązać za pomocą drugiego serwera, np. w domu rodziców)

### Zacznij tutaj: ****-------->> [instrukcje konfiguracji](./docker/docs/pl/1.0%20server%20setup.md) <<--------****

### Do zrobienia:
- instrukcje konfiguracji serwera Tang i automatycznego uruchamiania
- konfiguracja drugiego serwera z dwukierunkową synchronizacją przez VPN
- dokumentacja wielojęzyczna
- wireguard
