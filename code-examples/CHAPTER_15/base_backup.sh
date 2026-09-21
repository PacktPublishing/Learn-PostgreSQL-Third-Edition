#!/bin/sh
pg_basebackup -h localhost -U postgres -D /backup/main/data -l 'My first backup' \
-T /data/tablespaces/ts_a=/backup/main/tablespaces/ts_a \
-T /data/tablespaces/ts_b=/backup/main/tablespaces/ts_b \
-T /data/tablespaces/ts_c=/backup/main/tablespaces/ts_c \
--checkpoint=fast \
-v
