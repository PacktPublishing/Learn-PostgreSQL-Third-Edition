--
-- Chapter 11
-- section "Multi version concurrency control"

-- to launch this in docker, execute something as:
-- /usr/bin/sudo docker exec --user postgres --workdir /var/lib/postgresql -it <container-id> /bin/bash

-- session 2

INSERT INTO tags( tag ) VALUES( 'MVCC' ) RETURNING txid_current();
SELECT xmin, txid_current(), tag FROM tags;
