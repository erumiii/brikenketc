#!/usr/bin/env bash
# Integration test: talks to the running container over HTTP, the way a real client would.
# Usage: bash scripts/integration-test.sh <base-url> <admin-token>
set -uo pipefail

BASE_URL="${1:?usage: integration-test.sh <base-url> <admin-token>}"
TOKEN="${2:?usage: integration-test.sh <base-url> <admin-token>}"
failures=0

status() { curl -s -o /dev/null -w '%{http_code}' "$@"; }

check() { # <name> <expected status> <actual status>
  if [ "$2" = "$3" ]; then
    echo "PASS  $1"
  else
    echo "FAIL  $1 (expected HTTP $2, got HTTP $3)"
    failures=$((failures + 1))
  fi
}

echo "Waiting for $BASE_URL/health ..."
for _ in $(seq 1 30); do
  [ "$(status "$BASE_URL/health")" = "200" ] && break
  sleep 1
done

check "GET /health" 200 "$(status "$BASE_URL/health")"
check "GET /posts" 200 "$(status "$BASE_URL/posts")"
check "POST /posts without token" 401 \
  "$(status -X POST -H 'Content-Type: application/json' -d '{"title":"x"}' "$BASE_URL/posts")"
check "POST /posts with token" 201 \
  "$(status -X POST -H "Authorization: Bearer $TOKEN" -H 'Content-Type: application/json' \
    -d '{"title":"Hello from CI"}' "$BASE_URL/posts")"
    # Verify that a newly created post appears in the posts collection.
integration_title="Integration check $(date +%s)"

curl -s -X POST \
  -H "Authorization: Bearer $TOKEN" \
  -H 'Content-Type: application/json' \
  -d "{\"title\":\"$integration_title\"}" \
  "$BASE_URL/posts" > /dev/null

posts_body="$(curl -s "$BASE_URL/posts")"

if printf '%s' "$posts_body" | grep -Fq "$integration_title"; then
  echo "PASS  GET /posts includes newly created post"
else
  echo "FAIL  GET /posts does not include newly created post"
  failures=$((failures + 1))
fi
check "GET /posts/1" 200 "$(status "$BASE_URL/posts/1")"
check "GET /posts/999" 404 "$(status "$BASE_URL/posts/999")"
check "POST /posts with invalid JSON" 400 \
  "$(status -X POST -H "Authorization: Bearer $TOKEN" -H 'Content-Type: application/json' \
    -d '{not-json' "$BASE_URL/posts")"

if [ "$failures" -gt 0 ]; then
  echo "$failures integration test(s) failed"
  exit 1
fi
echo "All integration tests passed"
