CREATE role replicarole with encrypted password 'Supersecret' login replication; 
select pg_reload_conf();
SELECT * FROM pg_create_physical_replication_slot('pgsecondary'); 
select pg_drop_replication_slot('pgsecondary'); 
\l
create table test_table (id integer); 
select * from pg_stat_replication;
select * from pg_stat_replication; 