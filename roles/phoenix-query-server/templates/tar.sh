#!/bin/bash
data=$(date -d "1 day ago" +"%Y-%m-%d");
data30=$(date -d "30 day ago" +"%Y-%m-%d");
tar -czvf /tmp/phoenix/phoenix-queryserver.log-$data.tar.gz /tmp/phoenix/phoenix-queryserver.log-$data;
rm /tmp/phoenix/phoenix-queryserver.log-$data;
rm /tmp/phoenix/phoenix-hadoop-queryserver.log.$data
rm /tmp/phoenix/phoenix-queryserver.log-$data30.tar.gz
