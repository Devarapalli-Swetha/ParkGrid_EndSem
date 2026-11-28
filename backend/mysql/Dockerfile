
FROM mysql:8.4

COPY init.sql /docker-entrypoint-initdb.d/01-init.sql

COPY init-user.sh /docker-entrypoint-initdb.d/02-init-user.sh

RUN sed -i 's/\r$//' /docker-entrypoint-initdb.d/02-init-user.sh
