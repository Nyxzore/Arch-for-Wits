# PostgreSQL (Database Fundamentals): https://wiki.archlinux.org/title/PostgreSQL

setup_postgres() {
    info "Setting up pgsql"
    if sudo test ! -f /var/lib/postgres/data/PG_VERSION; then
        sudo -iu postgres initdb --locale=C.UTF-8 -E UTF8 -D /var/lib/postgres/data --data-checksums --auth-local=peer --auth-host=scram-sha-256
    fi
    sudo systemctl enable --now postgresql
    # "|| true": the user and database already exist on a re-run
    sudo -iu postgres createuser -s "$USER" 2>/dev/null || true
    sudo -iu postgres createdb -O "$USER" "$USER" 2>/dev/null || true
}
