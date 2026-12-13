### n8n [ [docs](https://docs.n8n.io/) ]

- **this container requires to have postgres created**
  If you haven't done it please go to: **[postgres-setup](../docs/03f%20create-postgres-container.md)**

- create the directories and compose file:
  ```bash
  cd ~/docker/setup
  mkdir -p n8n/local-files
  touch n8n/n8n.compose.yml
  nano n8n/n8n.compose.yml
  ```

- paste the content of [n8n.compose.yml](../config/templates/n8n.compose.yml) and save `ctrl+o --> enter --> ctrl+x`.
- generate encryption key for n8n and copy it. You will need it for `N8N_ENCRYPTION_KEY` in `.env` file:
  ```bash
  openssl rand -hex 32
  ```
- open `.env` and add the n8n section (**put there your values!**):
  ```bash
  nano .env
  ```
  ```dotenv
  # n8n
  N8N_VERSION=latest
  N8N_PORT=5678
  N8N_HOST=https://n8n.yourdomain.com_or_ip # ----------> use ip if you don't use nginx pm
  N8N_WEBHOOK_URL=https://n8n.yourdomain.com_or_ip # ---> use ip if you don't use nginx pm
  N8N_PROTOCOL=https  # --------------------------------> set this to http if you don't use nginx pm 
  N8N_POSTGRES_DATABASE=n8n
  N8N_SECURE_COOKIE=true # -----------------------------> set this to false if you don't use nginx pm
  N8N_ENCRYPTION_KEY=017A5A30FBC437D202D47A76CA421659
  ```

- create the database before starting n8n. Get into postgres container shell (use user from postgres setup, or look into `.env` file):
  ```bash
  sudo docker exec -it postgres psql -U USER_X_POSTGRES_USER -d postgres
  ```
- in the PostgreSQL prompt, check whether the database exists:
  ```sql
  SELECT datname FROM pg_database WHERE datname = 'n8n';
  ```
- if no row is returned, create it using the same PostgreSQL user:
  ```sql
  CREATE DATABASE n8n OWNER USER_X_POSTGRES_USER;
  ```

- exit with `\q`.

- run the container:
  ```bash
  sudo docker compose --file n8n/n8n.compose.yml --env-file .env up
  ```
- look at logs to see whether the container started and hit `d` to detach if there are no issues
- in case of issues you can detach and stop the container:
  ```bash
  sudo docker compose --file n8n/n8n.compose.yml --env-file .env down
  ```
- if you have Nginx Proxy Manager set up you can set a proxy host for vaultwarden like shown:
  <img alt="N8N proxy host configuration in Nginx Proxy Manager" src="../../assets/images/n8n-proxy-host-configuration.png" />
- if you have this nginx setup you can skip exposing ports to local network by commenting out these lines in compose file (put # at the line start):
  ```
  #  ports:
  #    - "${N8N_PORT}:5678"
  ```
- then compose down an up the container:
  ```bash
  sudo docker compose --file n8n/n8n.compose.yml --env-file .env down
  sudo docker compose --file n8n/n8n.compose.yml --env-file .env up -d
  ```
