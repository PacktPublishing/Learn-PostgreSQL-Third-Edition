CREATE TABLE part_tags( 
 pk SERIAL NOT NULL, 
 level INTEGER NOT NULL DEFAULT 0, 
 tag VARCHAR (255) NOT NULL, 
 primary key (pk,level) 
)
PARTITION BY LIST (level); 

CREATE TABLE part_tags_level_0 PARTITION OF part_tags FOR VALUES IN (0);

CREATE TABLE part_tags_level_1 PARTITION OF part_tags FOR VALUES IN (1);

CREATE TABLE part_tags_level_2 PARTITION OF part_tags FOR VALUES IN (2);

CREATE TABLE part_tags_level_3 PARTITION OF part_tags FOR VALUES IN (3);

CREATE INDEX on part_tags (tag);

\d part_tags

\d part_tags_level_0

insert into part_tags (tag,level) values ('Operating System',0);

insert into part_tags (tag,level) values ('Linux',1);

insert into part_tags (tag,level) values ('BSD Unix',1);

insert into part_tags (tag,level) values ('DOS',1);

insert into part_tags (tag,level) values ('Windows',2);

select * from part_tags;

select * from part_tags_level_0; 

select * from part_tags_level_1;

select * from part_tags_level_2;

DROP TABLE IF EXISTS part_tags cascade;

CREATE TABLE part_tags (
pk serial NOT NULL,
ins_date date not null default now()::date,
tag VARCHAR (255) NOT NULL,
level INTEGER NOT NULL DEFAULT 0,
primary key (pk,ins_date)
)
PARTITION BY RANGE (ins_date);

CREATE TABLE part_tags_date_01_2023 PARTITION OF part_tags FOR VALUES FROM ('2023-01-01') TO ('2023-02-01');

CREATE TABLE part_tags_date_02_2023 PARTITION OF part_tags FOR VALUES FROM ('2023-02-01') TO ('2023-03-01');

CREATE TABLE part_tags_date_03_2023 PARTITION OF part_tags FOR VALUES FROM ('2023-03-01') TO ('2023-04-01');

CREATE TABLE part_tags_date_04_2023 PARTITION OF part_tags FOR VALUES FROM ('2023-04-01') TO ('2023-05-01');

CREATE INDEX on part_tags(tag);

\d part_tags;

\d part_tags_date_01_2023;


insert into part_tags (tag,ins_date,level) values ('Operating Systems','2023-01-01',0);

insert into part_tags (tag,ins_date,level) values ('Linux','2023-02-01',1);

insert into part_tags (tag,ins_date,level) values ('BSD Unix','2023-03-01',1);

insert into part_tags (tag,ins_date,level) values ('Rocky Linux Distro','2023-04-01',2);

select * from part_tags;

select * from part_tags_date_01_2023;

select * from part_tags_date_02_2023; 

select * from part_tags_date_03_2023;

select * from part_tags_date_04_2023;

CREATE TABLE part_tags_date_05_2023 PARTITION OF part_tags FOR VALUES FROM ('2023-05-01') TO ('2023-06-01');

\d+ part_tags;

ALTER TABLE part_tags DETACH PARTITION part_tags_date_05_2023 ;

\d+ part_tags;

create table part_tags_already_exists (
pk serial NOT NULL,
ins_date date not null default now()::date,
tag VARCHAR (255) NOT NULL,
level INTEGER NOT NULL DEFAULT 0,
primary key (pk,ins_date)
);
create index on part_tags_already_exists(tag);

\d part_tags_already_exists

ALTER TABLE part_tags ATTACH PARTITION part_tags_already_exists FOR VALUES FROM ('1970-01-01') TO ('2023-01-01');

insert into part_tags (tag,ins_date,level) values ('Ubuntu Linux','2023-05-01',2);

CREATE TABLE part_tags_default PARTITION OF part_tags default;

insert into part_tags (tag,ins_date,level) values ('Ubuntu Linux','2023-05-01',2);

select * from part_tags;

select * from part_tags_default ;

create tablespace ts_a location '/data/tablespaces/ts_a';

create tablespace ts_b location '/data/tablespaces/ts_b';

alter tablespace ts_a owner to forum ;

alter tablespace ts_b owner to forum ;

\q

CREATE TABLE tablespace_part_tags (
pk serial NOT NULL,
ins_date date not null default now()::date,
tag VARCHAR (255) NOT NULL,
level INTEGER NOT NULL DEFAULT 0,
primary key (pk,ins_date)
)
PARTITION BY RANGE (ins_date);

CREATE TABLE tablespace_part_tags_date_2022 PARTITION OF tablespace_part_tags FOR VALUES FROM ('2021-01-01') TO ('2023-02-01') TABLESPACE ts_a;

CREATE TABLE tablespace_part_tags_date_2023 PARTITION OF tablespace_part_tags FOR VALUES FROM ('2023-01-01') TO ('2024-01-01') TABLESPACE ts_b;

CREATE TABLE tablespace_part_tags_date_default PARTITION OF tablespace_part_tags default;

insert into tablespace_part_tags (tag,ins_date,level) values ('Operating Systems','2022-01-01',0),  ('Linux','2022-02-01',1),('BSD Unix','2023-03-01',1),('Rocky Linux Distro','2018-04-01',2);

select * from tablespace_part_tags;

select * from tablespace_part_tags_date_2022 ;

select * from tablespace_part_tags_date_2023 ;

select * from tablespace_part_tags_date_default;



CREATE TABLE orders (id SERIAL NOT NULL, order_date DATE NOT NULL, PRIMARY KEY (id, order_date)) PARTITION BY RANGE (order_date); 

CREATE TABLE order_items ( id SERIAL PRIMARY KEY, order_id INT NOT NULL, order_date DATE NOT NULL, FOREIGN KEY (order_id, order_date) REFERENCES orders(id, order_date) ); 

CREATE TABLE customers ( id SERIAL PRIMARY KEY );

CREATE TABLE orders ( id SERIAL,customer_id INT NOT NULL,order_date DATE NOT NULL,order_description varchar(100),PRIMARY KEY (id, order_date)FOREIGN KEY (customer_id) REFERENCES customers(id)) PARTITION BY RANGE (order_date); 
