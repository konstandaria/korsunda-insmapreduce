#!/bin/bash

STREAMING_JAR=$HADOOP_HOME/share/hadoop/tools/lib/hadoop-streaming-*.jar

INPUT=/data/ids_part
OUTPUT=/tmp/random_ids

hdfs dfs -rm -r -f $OUTPUT

hadoop jar $STREAMING_JAR \
    -D mapreduce.job.reduces=1 \
    -input $INPUT \
    -output $OUTPUT \
    -mapper "python3 mapper.py" \
    -reducer "python3 reducer.py" \
    -file mapper.py \
    -file reducer.py

hdfs dfs -cat $OUTPUT/part-* | head -n 50
