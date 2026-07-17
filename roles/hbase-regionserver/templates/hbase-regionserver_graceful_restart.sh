#!/usr/bin/env bash

HBASE_BIN="{{ hbase_distr_prefix }}-{{ env_name }}-{{ hbase_version }}/bin"

# disable balancer
HBASE_BALANCER_STATE=`echo 'balance_switch false' | sudo -u {{ hadoop_user }} ${HBASE_BIN}/hbase --config /etc/hbase-{{ env_name }} shell | tail -3 | head -1`

# unload all regions
sudo -u hadoop HBASE_NOEXEC=true ${HBASE_BIN}/hbase --config /etc/hbase-{{ env_name }} org.jruby.Main ${HBASE_BIN}/region_mover.rb --file=/tmp/regions-save --maxthreads=20 unload `hostname -f`

systemctl stop hbase-regionserver-{{ env_name }}{% if hbase_rs_num|default("") != "" %}-{{ hbase_rs_num }}{% endif %}

systemctl start hbase-regionserver-{{ env_name }}{% if hbase_rs_num|default("") != "" %}-{{ hbase_rs_num }}{% endif %}

# restore (load) all unloaded regions back

sudo -u hadoop HBASE_NOEXEC=true ${HBASE_BIN}/hbase --config /etc/hbase-{{ env_name }} org.jruby.Main ${HBASE_BIN}/region_mover.rb --file=/tmp/regions-save --maxthreads=20 load `hostname -f`

# restore balacer state
echo "balance_switch ${HBASE_BALANCER_STATE}" | sudo -u {{ hadoop_user }} ${HBASE_BIN}/hbase --config /etc/hbase-{{ env_name }} shell
