#!/bin/bash
# Install the update-plugins cron job
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SCRIPT="$SCRIPT_DIR/update-plugins.sh"

chmod +x "$SCRIPT"

# Add to crontab (every 3 days at 10:17 AM)
(crontab -l 2>/dev/null | grep -v "update-plugins.sh"; echo "17 10 */3 * * $SCRIPT") | crontab -

echo "Installed cron job. Verify with: crontab -l"
