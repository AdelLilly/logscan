#!/bin/bash

# logscan.sh — Basic Linux log scanner
# Usage: ./logscan.sh /var/log/syslog "ERROR|CRITICAL" > output.txt

LOGFILE="$1"
KEYWORDS="$2"

if [[ -z "$LOGFILE" || -z "$KEYWORDS" ]]; then
  echo "Usage: $0 <logfile> <keywords>"
  echo "Example: $0 /var/log/syslog 'ERROR|CRITICAL'"
  exit 1
fi

echo "Scanning $LOGFILE for keywords: $KEYWORDS"
echo "----------------------------------------"

grep -E "$KEYWORDS" "$LOGFILE" | awk '{print $1, $2, $3, $5, $6, $7, $8}'
