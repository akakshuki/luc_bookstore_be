# Docker Usage Guide

## Building and Running the Backend Service

### Option 1: Using Docker Compose (Recommended)

The `docker-compose.yaml` file can be extended to include the backend service. Add this to your docker-compose.yaml:

```yaml
  backend:
    build:
      context: ./book-store-be
      dockerfile: Dockerfile
    container_name: bookstore-backend
    environment:
      DB_HOST: mysql
      DB_PORT: 3306
      DB_NAME: bookdb
      DB_USERNAME: bookstore
      DB_PASSWORD: bookstorepassword
      JWT_SECRET: bookstoreSecretKey
      JWT_EXPIRATION: 31536000000
    ports:
      - "8080:8080"
    depends_on:
      - mysql
    networks:
      - bookstore-network
    restart: unless-stopped

networks:
  bookstore-network:
    driver: bridge
```

Then run:
```bash
docker-compose up -d
```

### Option 2: Building and Running Separately

Build the image:
```bash
docker build -t bookstore-backend ./book-store-be
```

Run the container:
```bash
docker run -d \
  --name bookstore-backend \
  -p 8080:8080 \
  -e DB_HOST=mysql \
  -e DB_PORT=3306 \
  -e DB_NAME=bookdb \
  -e DB_USERNAME=bookstore \
  -e DB_PASSWORD=bookstorepassword \
  -e JWT_SECRET=bookstoreSecretKey \
  -e JWT_EXPIRATION=31536000000 \
  bookstore-backend
```

## Environment Variables

You can customize the database connection by setting these environment variables:

- `DB_HOST`: Database host (default: mysql)
- `DB_PORT`: Database port (default: 3306)
- `DB_NAME`: Database name (default: bookdb)
- `DB_USERNAME`: Database username (default: bookstore)
- `DB_PASSWORD`: Database password (default: bookstorepassword)
- `JWT_SECRET`: JWT secret key (default: bookstoreSecretKey)
- `JWT_EXPIRATION`: JWT token expiration in milliseconds (default: 31536000000)

## Using a Different Database

To connect to a different database, override the environment variables:

```bash
docker run -d \
  --name bookstore-backend \
  -p 8080:8080 \
  -e DB_HOST=my-database-host.com \
  -e DB_PORT=3306 \
  -e DB_NAME=my_bookdb \
  -e DB_USERNAME=my_user \
  -e DB_PASSWORD=my_password \
  bookstore-backend
```

Or create a `.env` file (copy from `.env.example`) and use it with docker-compose:

```bash
docker-compose --env-file ./book-store-be/.env up -d
```
