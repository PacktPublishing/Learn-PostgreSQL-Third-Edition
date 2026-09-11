--
-- Chapter 11
-- section "Explaining MVCC"




BEGIN;

SELECT xmin, xmax, cmin, cmax, txid_current(), tag
FROM tags;


INSERT INTO tags( tag ) VALUES( 'lua' );

INSERT INTO tags( tag ) VALUES( 'python' );

INSERT INTO tags( tag ) VALUES( 'plpgsql' );


SELECT xmin, xmax, cmin, cmax, txid_current(), tag
FROM tags;
