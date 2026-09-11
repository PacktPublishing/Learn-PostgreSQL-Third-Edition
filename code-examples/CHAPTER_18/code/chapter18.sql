CREATE USER replicarole WITH REPLICATION ENCRYPTED PASSWORD 'LearnPostgreSQL';
create database db_source;
\c db_source
create table t1 (id integer not null primary key, name varchar(64));
GRANT SELECT ON ALL TABLES IN SCHEMA public TO replicarole;
CREATE PUBLICATION all_tables_pub FOR ALL TABLES;
create database db_destination;
\c db_destination 
create table t1 (id integer not null primary key, name varchar(64));
CREATE SUBSCRIPTION sub_all_tables CONNECTION 'user=replicarole password=LearnPostgreSQL host=pg_pub port=5432 dbname=db_source' PUBLICATION all_tables_pub;
insert into t1 values(1,'Linux'),(2,'FreeBSD');
select * from t1;
\x
select * from pg_stat_replication ;
select * from pg_stat_replication ;
select * from pg_publication;
select * from pg_subscription;
select * from t1;
select * from t1;
insert into t1 values (3,'OpenBSD');
select * from t1;
select * from t1;
insert into t1 values(4,'Minix');
select * from t1;
select * from t1;
insert into t1 values(3,'Windows');
select * from t1;
select * from t1;
insert into t1 values(5,'Unix');
select * from t1; 
select * from t1; 
select * from pg_stat_replication;
drop subscription sub_all_tables ;
truncate t1;
CREATE SUBSCRIPTION sub_all_tables CONNECTION 'user=replicarole password=LearnPostgreSQL host=pg_pub port=5432 dbname=db_source' PUBLICATION all_tables_pub;
select * from t1; 
select * from t1; 
select * from pg_stat_replication;
delete from t1 where id=5;
select * from t1;
select * from t1;
ALTER SUBSCRIPTION sub_all_tables SKIP (lsn = 'LSN_value'); 
alter table t1 add description varchar(64);
select * from t1;
drop subscription sub_all_tables ;
alter subscription sub_all_tables SET (slot_name = NONE);
alter subscription sub_all_tables disable;
alter subscription sub_all_tables SET (slot_name = NONE);
drop subscription sub_all_tables ;
 

CREATE SUBSCRIPTION mysub CONNECTION 'host=publisher dbname=mydb user=repuser' PUBLICATION mypub  WITH (failover = true);
SELECT slot_name, synced, active FROM pg_replication_slots WHERE failover = true;
SELECT pg_promote();
ALTER SUBSCRIPTION mysub CONNECTION 'host=new_primary dbname=mydb user=repuser';
ALTER SUBSCRIPTION mysub ENABLE;
SELECT slot_name, active, confirmed_flush_lsn FROM pg_replication_slots WHERE slot_type = 'logical';
SELECT subname, pid, received_lsn, latest_end_lsn FROM pg_stat_subscription;
