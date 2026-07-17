export JAVA_HOME=/usr/lib/jvm/jdk-11.0.12

SPARK_HOME=/opt/spark-3.2-current

export HADOOP_HOME=/opt/hadoop-{{ env_name }}-current
export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:$HADOOP_HOME/lib/native

export HADOOP_CONF_DIR=/etc/hadoop-{{ env_name }}
export YARN_CONF_DIR=/etc/hadoop-{{ env_name }}
export HBASE_CONF_DIR=/etc/hbase-{{ env_name }}
