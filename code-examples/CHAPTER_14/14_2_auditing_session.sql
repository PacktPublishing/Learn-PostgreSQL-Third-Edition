--
-- Chapter 14
-- Secion on auditing
--


SET pgaudit.log TO 'write,ddl';

-- not audited
SELECT count(*) FROM forum.categories;

-- audited
INSERT INTO forum.categories( title, description )
VALUES ( 'Auditing', 'Example auditing via PgAudit' );

-- not audited
SELECT count(*) FROM forum.categories;


-- audited
INSERT INTO forum.categories( title, description )
VALUES ( 'PgAudit', 'The PostgreSQL extension to implement auditing' );
