
**Project**: Social Media Service (Ballerina backend)

- **Description**: Simple social media backend implemented in Ballerina that uses a MySQL database. This repository contains the Ballerina service source, database initialization script, and Docker configuration for running MySQL locally.

**Tech Stack**
- **Backend**: Ballerina (service sources in the project root, e.g., `main.bal`)
- **Database**: MySQL (initialized from `db-setup/init.sql`)
- **Containerization**: Docker / Docker Compose

**Prerequisites**
- **Ballerina**: Install from https://ballerina.io/ (use `bal` commands)
- **Docker**: Docker Desktop (or Docker Engine) for building/running the MySQL image
- **Optional**: `docker-compose` if you prefer `docker-compose up` flow

**Database (MySQL) using Dockerfile**

- The repository includes a lightweight Dockerfile at `docker/mysql/Dockerfile` that uses the official `mysql:8.0` image and copies the SQL initialization script from `db-setup/init.sql`.
- Build the MySQL image from the repository root (so the `db-setup` path is available to the Docker build context):



- Run the container (example):
```
docker compose up -d .
```

- The container will initialize the database using `db-setup/init.sql` automatically on the first run.


**Environment / Configuration**
- Database connection configuration (host, port, user, password, database name) should match the values you use when running the MySQL container. Typical values for local development:

```
DB_HOST=127.0.0.1
DB_PORT=3306
DB_USER=root
DB_PASSWORD=change_me
DB_NAME=social
```

**API Endpoints **
- The exact endpoints depend on the Ballerina service implemented in this repo. Common example endpoints you can implement or expect:

- `GET /users/{id}` — Get a single user by id
- `GET /users` — List users
- `POST /users` — Create a user

**Run Backend **
```
  bal run
  
```


**Files of interest**
- `main.bal` — Ballerina service entry
- `db-setup/init.sql` — Database initialization SQL
- `docker-compose.yml` — compose file to orchestrate services

