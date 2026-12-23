#!/bin/bash

cd sda-doa || exit

# Maven Central rate limits CI runners, so retry when a download fails.
# -U makes Maven ask again for what it recorded as missing.
log=/tmp/mvn-test.log
for attempt in 1 2 3; do
    mvn test -B -U 2>&1 | tee "$log"
    status=${PIPESTATUS[0]}
    if [ "$status" -eq 0 ] || [ "$attempt" -eq 3 ] || ! grep -q 'Could not transfer artifact' "$log"; then
        exit "$status"
    fi
    echo "Maven download failed, retrying in $((attempt * 60))s"
    sleep $((attempt * 60))
done
