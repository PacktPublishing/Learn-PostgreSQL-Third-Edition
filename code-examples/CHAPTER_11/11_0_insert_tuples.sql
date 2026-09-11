--
-- Chapter 11
-- section "Comparing implicit and explicit transactions"
--

-- inserting tuples into the tag table

INSERT INTO tags( tag ) VALUES( 'Linux' );
INSERT INTO tags( tag ) VALUES( 'BSD' );
INSERT INTO tags( tag ) VALUES( 'Java' );
INSERT INTO tags( tag ) VALUES( 'Perl' ), ( 'Raku' );


-- query back
SELECT xmin, * FROM tags;



-- now start an explicit transaction

BEGIN;

INSERT INTO tags( tag ) VALUES( 'PHP' );
INSERT INTO tags( tag ) VALUES( 'C#' );

COMMIT;


-- query back
SELECT xmin, * FROM tags;


-- rollback transaction
BEGIN;
UPDATE tags SET tag = upper( tag );
SELECT xmin, * FROM tags;
ROLLBACK;
