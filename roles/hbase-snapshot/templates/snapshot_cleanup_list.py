#!/usr/bin/python3
import sys
import re
from datetime import timedelta
from datetime import date

if len(sys.argv) < 2 or len(sys.argv) > 3 or not re.match('^[0-9]+$', sys.argv[1]) :
    print("Usage: " + sys.argv[0] + " TTL [file]", file=sys.stderr)
    sys.exit(1)
ttl = timedelta(seconds=int(sys.argv[1]))
if len(sys.argv) == 2:
    input = sys.stdin
else:
    input = open(sys.argv[2])

for line in input:
    line = line.strip('\n')
    line = line.lstrip(' ')
    fields = line.split(' ')
    if len(fields) == 8:
        snap_name, table_name = fields[0:2]
        match = re.match('snapshot-' + table_name + '-([0-9]{8})$', snap_name)
        if match:
            snap_date = match.group(1)
            snap_year = int(snap_date[0:4])
            snap_month = int(snap_date[4:6])
            snap_day = int(snap_date[6:8])
            try:
                snap_timestamp = date(snap_year, snap_month, snap_day)
                diff = date.today() - snap_timestamp
                if diff >= ttl:
                    print("delete_snapshot '%s'" % (snap_name) )
            except ValueError:
                pass


