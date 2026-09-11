--
-- Chapter 11
-- section "Savepoints"




BEGIN;

SELECT txid_current();

SAVEPOINT opencode;

INSERT INTO tags( tag ) VALUES( 'OpenCode AI' );

SAVEPOINT chatgpt;

INSERT INTO tags( tag ) VALUES( 'ChatGPT AI' );


-- this rolls back also chatgpt
ROLLBACK TO SAVEPOINT opencode;

INSERT INTO tags( tag ) VALUES( 'LLM generic AI' );

COMMIT;


SELECT tag FROM tags
WHERE tag like '%AI';
