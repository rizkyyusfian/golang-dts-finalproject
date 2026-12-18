#!/bin/bash
set -eu
cd "$(dirname "$0")/.."
work=$(mktemp -d /private/tmp/mygram-demo.XXXXXXXX)
echo "Direktori demo sementara $work"
go build -mod=readonly -o "$work/mygram" .
cd "$work"
export LC_ALL=C
initdb --locale=C -D data -U p5demo --auth-local=trust --auth-host=reject -E UTF8 >/dev/null
pg_ctl -D data -o "-c listen_addresses='' -k $work -p 55438" -l "$work/pg.log" -w start
trap 'pg_ctl -D data -m fast -w stop' EXIT
createdb -h "$work" -U p5demo -p 55438 p5_mygram
export DB_HOST="$work" DB_PORT=55438 DB_USER=p5demo DB_NAME=p5_mygram DB_PASSWORD=demo DB_DIALECT=postgres
export APP_HOST=127.0.0.1 PORT=8588 GIN_MODE=release
JWT_SECRET_KEY=$(openssl rand -hex 32)
export JWT_SECRET_KEY
./mygram
