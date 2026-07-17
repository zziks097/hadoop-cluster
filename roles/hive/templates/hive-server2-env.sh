#!/usr/bin/env sh

{% if tez_enable is defined %}
export HADOOP_CLASSPATH="/etc/tez-default/:/opt/tez/lib/*:/opt/tez/*"
export HADOOP_CLIENT_OPTS="-Xms256m -Xmx256m"
export HIVE_HOME="/opt/hive-default-current"
export METASTORE_PORT="9083"
{% endif %}
