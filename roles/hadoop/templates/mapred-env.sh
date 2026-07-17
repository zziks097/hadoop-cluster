#!/usr/bin/env sh
{% if mapreduce_hadoop_job_historyserver_opts %}
export HADOOP_JOB_HISTORYSERVER_OPTS={{ mapreduce_hadoop_job_historyserver_opts }}
{% endif %}