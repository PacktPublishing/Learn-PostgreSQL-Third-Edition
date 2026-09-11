--
-- Chapter 11
-- section "Comparing implicit and explicit transactions"


-- failing transaction, add a constraint to the table

ALTER TABLE tags
ADD CONSTRAINT constraint_tag_length
CHECK ( length( tag ) >= 2 );


BEGIN;
INSERT INTO tags( tag ) VALUES( 'C' );
commit;
