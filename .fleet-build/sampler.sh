#!/bin/bash
# usage: sampler.sh <outfile>; samples every 5 s until killed
CG=/sys/fs/cgroup/memory/process_api/01a2732d-e92f-740a-acff-fd08dcdecb03/claude-code-bash
echo "time,java_rss_mb,ruby_rss_mb,node_rss_mb,cgroup_usage_mb,cgroup_max_usage_mb,sys_used_mb,sys_avail_mb,swap_used_mb,last_log_line" > "$1"
while true; do
  j=$(ps -C java -o rss= | awk '{s+=$1} END{print int(s/1024)}')
  r=$(ps -C ruby,jekyll -o rss= | awk '{s+=$1} END{print int(s/1024)}')
  n=$(ps -C node -o rss= | awk '{s+=$1} END{print int(s/1024)}')
  u=$(( $(cat $CG/memory.usage_in_bytes)/1048576 )); p=$(( $(cat $CG/memory.max_usage_in_bytes)/1048576 ))
  read used avail < <(free -m | awk '/Mem:/{print $3, $7}')
  l=$(tail -c 300 "${2:-/dev/null}" 2>/dev/null | tr -d '\r' | tail -1 | cut -c1-90 | tr ',' ';')
  sw=$(free -m | awk "/Swap:/{print \$3}"); echo "$(date +%H:%M:%S),$j,$r,$n,$u,$p,$used,$avail,$sw,$l" >> "$1"
  sleep 5
done
