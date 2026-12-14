# Full IG Publisher build of UZ Core on the cloud VM

Built upstream `main` @ 4812994 on 2026-12-14. **The full build works and writes `output/qa.json`, in 10.8 min.**

The fix: add an 8 GB swap file before you build. The JVM flags and the UTF-8 locale also matter (see below).

## Measured limits

| What | Value |
|---|---|
| RAM (`free -m`) | 16087 MB total, no swap configured |
| cgroup | **v1**, not v2. `/sys/fs/cgroup/memory.max` does not exist. |
| Effective limit | `/sys/fs/cgroup/memory/process_api/<id>/claude-code-bash/memory.limit_in_bytes` = **14338293760 (13.35 GiB / 13674 MiB)**. Every Bash command shares this one limit. `memory.memsw.limit_in_bytes` is unlimited, so swap is not capped by the cgroup. |
| CPUs (`nproc`) | 4 |
| Disk | `/dev/vda` ext4, 60 GB free. `/tmp` is on the same disk, **not tmpfs**, so tmpfs memory is not the problem. `-Djava.io.tmpdir=/root/jtmp` is kept anyway. |
| `swapon` | **Permitted** as root on a file under /root |
| JDK | Ubuntu has `openjdk-25-jdk-headless` (25.0.5) after `apt-get update`. The default java is 21. |

Notes:
- The cgroup usage counts page cache, so it sits at the limit for much of the build. When the cache can be reclaimed, that is harmless.
- The sampler's `cgroup_max_usage_mb` column is the cgroup's high-water mark since boot. It is never reset, so read `cgroup_usage_mb` instead.

## Attempts

The peak RSS figures come from the sampler, which reads every 5 s. "Heap" is the publisher's own "NGb" counter.

| # | JVM / env | Swap | Peak java RSS | Peak ruby RSS | Peak java+ruby | Outcome |
|---|---|---|---|---|---|---|
| 0 | as #1, but no `LANG` | – | – | – | – | Failed in 1 s with `InvalidPathException: Malformed input…CodeSystemСОАТО.csv`. The environment has no `LANG`, so Java cannot encode the Cyrillic filenames under `input/excel`. **Needs `LANG=C.UTF-8`.** |
| 1 | JDK 25, `-Xmx8g -XX:+UseG1GC -XX:+UseCompactObjectHeaders -XX:+UseStringDeduplication -XX:G1PeriodicGCInterval=30000 -XX:MinHeapFreeRatio=10 -XX:MaxHeapFreeRatio=30`, `MALLOC_ARENA_MAX=2`, `LANG=C.UTF-8` | none | 9411 MB (heap peaked at 7 GB used) | 4908 MB and still growing | ~13.5 GB | **OOM-killed** (memcg) in "Jekyll: Generating..." after 7.2 min. Java anon-rss was 8.86 GB at the kill. The periodic GC did not give enough heap back: java stayed at ~8.7 GB RSS while Jekyll was running. |
| 2 | same as #1 | **8 GB file** | 9309 MB | 5202 MB | 13473 MB | **Success**, rc=0 in 648 s (10.8 min). Swap use peaked at only 763 MB: the kernel paged out cold Java heap while Jekyll ran. |
| 3 | `-Xmx8g -XX:+UseShenandoahGC -XX:+UseCompactObjectHeaders -XX:+UseStringDeduplication -XX:+UnlockExperimentalVMOptions -XX:ShenandoahUncommitDelay=5000 -XX:ShenandoahGuaranteedGCInterval=20000` | none | 9312 MB before Jekyll | – | – | Not finished. My background wait hit its 10-min tool timeout and killed the build with it, before Jekyll started (not an OOM). Java RSS was no lower than under G1, so this is unlikely to fit without swap. Not retried. |

Why it fails without swap: Java keeps about 8.5–9.3 GB resident through the whole build, and Jekyll needs about 5.2 GB. That totals about 14.5 GB, more than the 13.35 GiB cgroup limit. Going below `-Xmx8g` is risky, because heap use reached 7 GB and earlier sessions hit a Java OOM at 6g. Under 1 GB of swap closes the gap.

## Working recipe

```bash
# one-time setup
cd /home/user/digital-health-ig
git remote add upstream https://github.com/uzinfocom-org/digital-health-ig
git fetch upstream main && git checkout -B <branch> upstream/main   # or the PR branch
apt-get update && apt-get install -y openjdk-25-jdk-headless
gem install jekyll -N            # Jekyll 4.4.1 / Ruby 3.3.6
npm i -g fsh-sushi
curl -fsSL -o /tmp/publisher.jar https://github.com/HL7/fhir-ig-publisher/releases/latest/download/publisher.jar
fallocate -l 8G /root/swapfile && chmod 600 /root/swapfile && mkswap /root/swapfile && swapon /root/swapfile
mkdir -p /root/jtmp

# build
sushi .
export LANG=C.UTF-8 LC_ALL=C.UTF-8 MALLOC_ARENA_MAX=2
/usr/lib/jvm/java-25-openjdk-amd64/bin/java -Xmx8g -XX:+UseG1GC -XX:+UseCompactObjectHeaders \
  -XX:+UseStringDeduplication -XX:G1PeriodicGCInterval=30000 -XX:MinHeapFreeRatio=10 -XX:MaxHeapFreeRatio=30 \
  -Djava.io.tmpdir=/root/jtmp -jar /tmp/publisher.jar -ig . -no-sushi > build.log 2>&1
```

- Run the build detached (`setsid nohup … &`), not inside a tool call that has a timeout: when such a call times out, the build is killed with it.
- Wait with an `until [ -f marker ]` loop.
- `rm -rf output temp` from an earlier build takes about 1 min.
- `.fleet-build/run.sh` and `.fleet-build/sampler.sh` are the exact scripts used: `run.sh a2 <jvm flags>`.

Build time: 10.8 min wall clock, including about 3 min of Jekyll and the zip.

## Baseline QA (upstream main)

- `baseline-qa.json`: **0 errors, 0 warnings, 10360 hints**, 0 broken links, 1007 suppressed warnings, 62 suppressed hints. Publisher 6.0.0-snapshot1 (reports itself as 3.0.11 in qa.txt).
- `baseline-messages.txt`: one line per error and warning (level, file, FHIRPath, message-id, message). It is empty apart from its header, because main has none.
- `baseline-info-messages.txt`: the same layout for all 10359 information messages, sorted so you can `diff` it.
- To regenerate after a PR build: `python3 -I .fleet-build/qa-messages.py output/qa.xml fatal,error,warning`
- `memory-sampler-successful-run.csv`: the 5-second memory samples from attempt 2.
