#!/bin/zsh -l
# 9am (launchd): manda por Telegram los "- [ ]" de recordatorios.md
set -a; . ~/.claude/channels/telegram/.env; set +a
L=$(grep '^- \[ \]' ~/Developer/segundo-cerebro/recordatorios.md | sed 's/^- \[ \] /• /')
[ -z "$L" ] && exit 0
curl -s https://api.telegram.org/bot$TELEGRAM_BOT_TOKEN/sendMessage \
  -d chat_id=6740957708 --data-urlencode "text=☀️ Buenos días. Recordatorios:
$L" >/dev/null
