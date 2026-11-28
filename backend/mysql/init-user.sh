
#!/bin/bash
set -e

mysql -uroot -p"${MYSQL_ROOT_PASSWORD}" <<-EOSQL

CREATE USER IF NOT EXISTS '${MYSQL_USER}'@'%' IDENTIFIED BY '${MYSQL_PASSWORD}';

GRANT ALL PRIVILEGES ON parkgrid_auth.* TO '${MYSQL_USER}'@'%';
GRANT ALL PRIVILEGES ON parkgrid_parking.* TO '${MYSQL_USER}'@'%';
GRANT ALL PRIVILEGES ON parkgrid_booking.* TO '${MYSQL_USER}'@'%';
GRANT ALL PRIVILEGES ON parkgrid_billing.* TO '${MYSQL_USER}'@'%';

FLUSH PRIVILEGES;

EOSQL
