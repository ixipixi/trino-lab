#!/bin/sh
mkdir -p /tmp/hive-warehouse
chmod -R 777 /tmp/hive-warehouse
exec /opt/hive/bin/hive --service metastore
