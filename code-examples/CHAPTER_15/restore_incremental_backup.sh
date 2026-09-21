#!/bin/sh
pg_combinebackup -o /data/restore \
		 -T /backup/incremental/tablespaces/ts_a=/data/restore/tablespaces/ts_a \
		 -T /backup/incremental/tablespaces/ts_b=/data/restore/tablespaces/ts_b \
		 -T /backup/incremental/tablespaces/ts_c=/data/restore/tablespaces/ts_c \
		 /backup/main/data \
		 /backup/incremental/data
