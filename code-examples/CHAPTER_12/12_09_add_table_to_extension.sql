--
-- Chapter 12
--

-- add a custom table to the extension


CREATE TABLE t_ext( i int, t text );

ALTER EXTENSION pg_stat_statements
ADD TABLE t_ext;
