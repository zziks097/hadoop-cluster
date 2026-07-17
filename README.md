# Hadoop cluster

Setup hadoop cluster (hbase, phoenix, kafka, ...)

As of now we setup versions as below:

hadoop_version: 3.1.3

hbase_version: 1.4.13

phoenix_version: 4.14.2

phoenix_hbase_version: 1.4

zookeeper_version: 3.4.14

kafka_version: 2.4.1

kafka_scala_version: 2.13


## Manual run:

```
ansible-playbook -i devops/inventory_vars/inventory.yml -e @devops/inventory_vars/group_vars/hbase.yml /devops/hadoop-cluster/deploy.yml
```

## TODO:
* Fix [WARNING]: While constructing a mapping from /Users/ilya/Dev/crpt/devops/hadoop-cluster/roles/runit/tasks/main.yml, line 121, column 3, found a duplicate dict key (when). Using last defined value only.

## upgrade playbooks
### kafka
Tere are two methods:
- in one step: kafka_upgrade.yml - if you are absolutely shure in result
- in two steps: kafka_upgrade_1.yml and kafka_upgrade_2.yml

for additional info see http://kafka.apache.org/documentation/#upgrade

### hadoop (hdfs)
see https://hadoop.apache.org/docs/r3.1.3/hadoop-project-dist/hadoop-hdfs/HdfsRollingUpgrade.html#Upgrade_without_Downtime

the process:
# do not use for a while, update will follow

0. Prepare:

  run “hdfs dfsadmin -rollingUpgrade prepare” to create a fsimage for rollback.

  run “hdfs dfsadmin -rollingUpgrade query” to check the status of the rollback image. Wait and re-run the command until the “Proceed with rolling upgrade” message is shown.
  
1. upgrade NNs
- first standby NN, check, swittch active <-> standby NNs (hdfs haadmin -failover nn1(active) nn2(standby))
- second (previously active) NN, check

use hadoop-upgrade-NN.yml (--extra-vars upgrade_nn=<standby_nn>)

2. upgrade JNs, check

use hadoop-upgrade-JN.yml

3. upgrade DNs

use hadoop-upgrade-DN.yml, check

4. finalize

use hadoop-upgrade-finalize.yml

before step 4 you may downgrade, see doc

5. upgrade YARN

use hadoop-upgrade-yarn.yml

after Hadoop upgrade you need to "upgrade" hbase (at least "pro forma"), because hadoop libraries changes for ex.

## hbase

1. upgrade backup master, check

use hbase-upgrade-backup-master.yml

2. switch active master (stop or restart active (old) master), check

3. upgrade all RS

use hbase-upgrade-RS.yml

4. upgrade (and start/restart) master (which is not upgraded, now is backup)

again use hbase-upgrade-backup-master.yml

