### Joplin Server [ [docs](https://hub.docker.com/r/joplin/server) ]


- **this container requires to have postgres created**
  If you haven't done it please go to: **[postgres-setup](../docs/03f%20create-postgres-container.md)**


- create base directories:
  ```bash
  cd ~/docker/setup
  mkdir -p joplin/data
  touch joplin/joplin.compose.yml
  nano joplin/joplin.compose.yml
  ```

- paste the content of [joplin.compose.yml](../config/templates/joplin.compose.yml) and save `ctrl+o --> enter --> ctrl+x`.

- open `.env` file and add Joplin section (**put there your values!**):
  ```bash
  nano .env
  ```
  ```dotenv
  # Joplin
  JOPLIN_VERSION=latest
  JOPLIN_PORT=7002
  JOPLIN_BASE_URL=192.168.x.x or joplin.yourdomain_from_nginx.com
  JOPLIN_DB_NAME=joplin
  ```

- create the database before starting Joplin. Get into postgres container shell (use user from postgres setup, or look into `.env` file):
  ```bash
  sudo docker exec -it postgres psql -U USER_X_POSTGRES_USER -d postgres
  ```
- in PostgreSQL prompt, check whether the database exists:
  ```sql
  SELECT datname FROM pg_database WHERE datname = 'joplin';
  ```
- if no row is returned, create it using the same PostgreSQL user:
  ```sql
  CREATE DATABASE joplin OWNER USER_X_POSTGRES_USER;
  ```
- exit with `\q`. 

- run the container:
  ```bash
  sudo docker compose --file joplin/joplin.compose.yml --env-file .env up
  ```
- look at logs to see whether the container started and hit `d` to detach if there are no issues
- in case of issues you can detach and stop the container:
  ```bash
  sudo docker compose --file joplin/joplin.compose.yml --env-file .env down
  ```
- if you have Nginx Proxy Manager set up you can set a proxy host for vaultwarden like shown:
  <img alt="Joplin proxy host configuration in Nginx Proxy Manager" src="../../assets/images/joplin-proxy-host-configuration.png" />
- if you have this nginx setup you can skip exposing ports to local network by commenting out these lines in compose file (put # at the line start):
  ```
  #  ports:
  #    - "${JOPLIN_PORT}:22300"
  ```
- then compose down an up the container:
  ```bash
  sudo docker compose --file joplin/joplin.compose.yml --env-file .env down
  sudo docker compose --file joplin/joplin.compose.yml --env-file .env up -d
  ```
