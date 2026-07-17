#!/bin/bash
SNAP_TTL={{ hbase_snapshot_ttl }}
SNAP_DATE=$(date +%Y%m%d)
echo "snapshot start $(date -R)" >> /var/log/hbase-snapshot.log
echo "list" | sudo -u hadoop {{ hbase_distr_prefix }}-{{ env_name }}-current/bin/hbase shell | \
  sed '1,/^TABLE/d; /^[0-9]\+ row(s) in [0-9.]\+ seconds/,$d' > /var/tmp/hbase-tables.lst
  sed "s/^\(.*\)\$/snapshot '\1', 'snapshot-\1-${SNAP_DATE}', {TTL => ${SNAP_TTL}, SKIP_FLUSH => true}/" /var/tmp/hbase-tables.lst | \
  sudo -u hadoop {{ hbase_distr_prefix }}-{{ env_name }}-current/bin/hbase shell 2>&1 >> /var/log/hbase-snapshot.log
echo "deleting snapshots older than ${SNAP_TTL}s"
echo "list_snapshots" | \
  sudo -u hadoop {{ hbase_distr_prefix }}-{{ env_name }}-current/bin/hbase shell | \
  sed '1,/^SNAPSHOT  TABLE + CREATION TIME/d; /^[0-9]\+ row(s) in [0-9.]\+ seconds/,$d' > /var/tmp/hbase-snapshots.lst
/usr/local/sbin/snapshot_cleanup_list.py ${SNAP_TTL} /var/tmp/hbase-snapshots.lst | \
   sudo -u hadoop {{ hbase_distr_prefix }}-{{ env_name }}-current/bin/hbase shell  2>&1 >> /var/log/hbase-snapshot.log

