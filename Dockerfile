FROM debian:trixie-slim AS etapa1

RUN apt-get update && apt-get install -y curl unzip 

WORKDIR /descargas

RUN curl -L -o sakila-db.zip https://downloads.mysql.com/docs/sakila-db.zip && unzip sakila-db.zip

FROM mysql:latest

COPY --from=etapa1 /descargas/sakila-db/sakila-schema.sql docker-entrypoint-initdb.d/01-schema.sql
COPY --from=etapa1 /descargas/sakila-db/sakila-data.sql docker-entrypoint-initdb.d/02-data.sql