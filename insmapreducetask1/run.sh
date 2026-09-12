#!/bin/bash

INPUT=/data/wiki/en_articles_part
OUTPUT=/tmp/random_ids

STREAMING_JAR=/opt/cloudera/parcels/CDH-6.3.2-1.cdh6.3.2.p0.1605554/jars/hadoop-streaming-3.0.0-cdh6.3.2.jar

hdfs dfs -rm -r -f "$OUTPUT" 2>/dev/null

yarn jar "$STREAMING_JAR" \
    -D mapreduce.job.reduces=2 \
    -input "$INPUT" \
    -output "$OUTPUT" \
    -mapper "python3 mapper.py" \
    -reducer "python3 reducer.py" \
    -file mapper.py \
    -file reducer.py \
    1>/dev/null

hdfs dfs -cat "$OUTPUT"/part-* | head -n 50 || true
