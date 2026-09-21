#!/bin/sh
pg_basebackup -h localhost -U postgres -D /backup/incremental/data -l 'My first incremental backup' \
	      -T /data/tablespaces/ts_a=/backup/incremental/tablespaces/ts_a \
	      -T /data/tablespaces/ts_b=/backup/incremental/tablespaces/ts_b \
	      -T /data/tablespaces/ts_c=/backup/incremental/tablespaces/ts_c \
	      --checkpoint=fast -v \
	      -i /backup/main/data/backup_manifest
