#!/bin/bash
# Session lifetime monitor
LOGFILE="/home/ubuntu/gemini2api/session_monitor.log"
TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')

RESULT=$(curl -s -H "Authorization: Bearer sk-CyS84ppv7SvcZICNdBCghCv1TQAxzwWp" http://43.134.24.137:5918/admin/status 2>/dev/null)

STATUS=$(echo "$RESULT" | python3 -c "import sys,json; d=json.load(sys.stdin); print(d.get('accounts',[{}])[0].get('status','unknown'))" 2>/dev/null || echo "error")
MODELS=$(echo "$RESULT" | python3 -c "import sys,json; d=json.load(sys.stdin); print(d.get('accounts',[{}])[0].get('models_count',0))" 2>/dev/null || echo "0")

echo "[$TIMESTAMP] status=$STATUS models=$MODELS" >> "$LOGFILE"

if [ "$STATUS" != "active" ]; then
    echo "[$TIMESTAMP] SESSION DOWN - status=$STATUS" >> "$LOGFILE"
fi
