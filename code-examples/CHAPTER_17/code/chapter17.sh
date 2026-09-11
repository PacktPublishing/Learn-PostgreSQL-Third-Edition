ping 192.168.11.16
ping 192.168.11.15 
su - postgres 
pwd
systemctl stop postgresql 
su - postgres
pg_basebackup -h 192.168.11.15 -U replicarole -p 5432 -D /var/lib/postgresql/19/main -Fp -Xs -P -R -C -S pgsecondary 
cat postgresql.auto.conf 
systemctl start postgresql
systemctl restart postgresql 
systemctl stop postgresql 
su - postgres 
pg_basebackup -h 192.168.11.16 -U replicarole -p 5432 -D /var/lib/postgresql/18/main -Fp -Xs -P -R -C -S pgtertiary 
systemctl start postgresql 
systemctl reload postgresql
/usr/lib/postgresql/19/bin/pg_ctl promote -D /var/lib/postgresql/19/main/
