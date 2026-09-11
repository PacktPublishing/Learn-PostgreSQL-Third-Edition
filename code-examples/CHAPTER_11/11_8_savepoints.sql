--
-- Chapter 11
-- section "Savepoints"




BEGIN;

SELECT txid_current();


INSERT INTO tags( tag ) VALUES( 'Eclipse IDE' );

SAVEPOINT eclipse;

INSERT INTO tags( tag ) VALUES( 'Netbeans IDE' );

SAVEPOINT emacs;

-- ignore the emacs addition
ROLLBACK TO SAVEPOINT eclipse;


INSERT INTO tags( tag ) VALUES( 'Comma IDE' );

COMMIT;


SELECT tag FROM tags
WHERE tag like '%IDE';
