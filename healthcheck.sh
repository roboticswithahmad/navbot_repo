
#!/bin/bash
# healthcheck.sh - check that apache2 and cron are running
fail=0
for svc in apache2 cron; do
    if systemctl is-active --quiet "$svc"; then
        echo "$(date '+%F %T') OK $svc"
    else
        echo "$(date '+%F %T') FAIL $svc"
        fail=$((fail+1))
    fi
done
if [ "$fail" -eq 0 ]; then
    exit 0
else
    exit 1
fi
