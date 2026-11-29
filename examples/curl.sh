#!/usr/bin/env bash
# Medium API 的 curl 示例：所有能力都发到同一个地址，只换 action 和 params。
# curl examples for the Medium API: every capability uses the same URL; only action and params change.
#
#   export EVERYINFRA_API_KEY=<your API key>
#   bash examples/curl.sh tag programming                # 标签短名 / a tag
#   bash examples/curl.sh user_posts medium              # 作者 handle / an author handle
#   bash examples/curl.sh publication better-programming # 刊物短名 / a publication
set -euo pipefail
: "${EVERYINFRA_API_KEY:?Set EVERYINFRA_API_KEY first: https://everyinfra.com/docs#quickstart}"
action=${1:?"usage: bash examples/curl.sh <tag|user_posts|publication> <value>"}
value=${2:?"value: a tag, an author handle or a publication"}

case "$action" in
  tag)         params="{\"tag\":\"$value\"}" ;;
  user_posts)  params="{\"username\":\"$value\"}" ;;
  publication) params="{\"publication\":\"$value\"}" ;;
  *) echo "unknown action: $action (use tag, user_posts or publication)" >&2; exit 2 ;;
esac

curl -sS -X POST https://api.everyinfra.com/api/v1/social \
  -H "Authorization: Bearer $EVERYINFRA_API_KEY" \
  -H "Content-Type: application/json" \
  -d "{\"platform\":\"medium\",\"action\":\"$action\",\"params\":$params}"
echo
