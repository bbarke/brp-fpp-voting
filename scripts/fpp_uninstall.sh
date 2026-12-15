#!/bin/bash
set -eo pipefail

# fpp-plugin-Template uninstall script

# Remove the launch-on-reboot cron job that vote-service.py registers
# (marker comment: brp-fpp-voting-cron-job) so uninstalling does not leave a
# cron entry pointing at a script that no longer exists.
crontab -l 2>/dev/null | grep -v 'brp-fpp-voting-cron-job' | crontab - 2>/dev/null || true
