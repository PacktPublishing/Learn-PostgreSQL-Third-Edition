--
-- Chapter 14
-- Secion on auditing
--


SET pgaudit.log TO 'write,ddl';

DO $$ BEGIN
EXECUTE 'UPDATE forum.categories '
       || ' SET title = upper( title )';
END $$;


/*
LOG:  AUDIT: SESSION,2,1,WRITE,UPDATE,,,UPDATE forum.categories  SET title = upper( title ),<not logged>

*/
