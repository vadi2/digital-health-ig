#!/bin/bash
# usage: run.sh <attempt-name> <java flags...>
N=$1; shift
cd /home/user/digital-health-ig
rm -rf output temp template input-cache/txcache.bak; rm -rf /root/jtmp/*
/root/fb/sampler.sh /root/fb/mem-$N.csv /root/fb/build-$N.log & SP=$!
S=$(date +%s)
export LANG=C.UTF-8 LC_ALL=C.UTF-8
export MALLOC_ARENA_MAX=${MALLOC_ARENA_MAX:-2}
/usr/lib/jvm/java-25-openjdk-amd64/bin/java "$@" -Djava.io.tmpdir=/root/jtmp -jar /tmp/publisher.jar -ig . -no-sushi > /root/fb/build-$N.log 2>&1
RC=$?
E=$(date +%s); kill $SP
echo "rc=$RC secs=$((E-S)) qa=$(ls output/qa.json 2>/dev/null)" > /root/fb/result-$N.txt
