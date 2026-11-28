#!/usr/bin/env bash
# Drop and re-import the LOCAL scratch `jobhot` database from server/jobhot.sql (through the NEW-110 repair), then assert it.
# Use it before AND after any destructive probe (admin-delete-*, DELETE statements), and whenever a tool call errored
# half-way (e.g. "output was not valid UTF-8") — the side effects of that command may already have happened.
# Usage: bash scripts/reset-db.sh          LOCALHOST (unix socket) ONLY; never point this at shared/staging data.
set -euo pipefail
cd "$(dirname "$0")/.."
MDB=(mariadb -uroot --default-character-set=utf8mb4)
"${MDB[@]}" -e "select 1" >/dev/null 2>&1 || { echo "cannot connect to local MariaDB as root (try: bash scripts/bootstrap-container.sh)" >&2; exit 1; }
"${MDB[@]}" -e "DROP DATABASE IF EXISTS jobhot"
( echo "SET NAMES utf8mb4;"; python3 scripts/fix-seed.py server/jobhot.sql ) | "${MDB[@]}"
q() { "${MDB[@]}" -N -e "select count(*) from jobhot.$1"; }
U=$(q users); J=$(q jobs); A=$(q applications)
VN=$("${MDB[@]}" -N -e "select name from jobhot.categories where name like 'Công nghệ%' limit 1")
[[ "$J" == "10" && "$A" == "6" && "$U" == "14" ]] || { echo "seed check failed: users=$U (14) jobs=$J (10) applications=$A (6)" >&2; exit 1; }
[[ "$VN" == "Công nghệ thông tin" ]] || { echo "Vietnamese round-trip failed (got '$VN')" >&2; exit 1; }
echo ">> jobhot reset: users=$U jobs=$J applications=$A; Vietnamese round-trip ok"
