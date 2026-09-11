set -e
exit

echo "shared_buffers = '320MB'" > /postgres/19/data/memory.conf
echo "work_mem = '16MB'"       >> /postgres/19/data/memory.conf
chown postgres:postgres /postgres/19/data/memory.conf
echo "include_if_exists = 'memory.conf'" >> /postgres/19/data/postgresql.conf
