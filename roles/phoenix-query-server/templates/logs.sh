#!/bin/bash
data=$(date +"%Y-%m-%d")
cat /tmp/phoenix/phoenix-hadoop-queryserver.log | grep -B7 -A2 'Explain' >> /tmp/phoenix/phoenix-queryserver.log-$data;
echo 'NEW LINE 10 Min' > /tmp/phoenix/phoenix-hadoop-queryserver.log
