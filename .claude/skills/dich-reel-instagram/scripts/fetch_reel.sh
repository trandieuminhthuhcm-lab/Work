#!/usr/bin/env bash
# Lấy dữ liệu 1 reel Instagram qua Apify: transcript + video + khung hình (để đọc chữ trên màn hình).
# Dùng: fetch_reel.sh <reel_url> <thư_mục_ra>
# Token Apify do proxy tự gắn khi gọi api.apify.com — KHÔNG đặt token ở đây.
set -euo pipefail
URL="${1:?thiếu reel_url}"; OUT="${2:?thiếu thư mục ra}"
MAXCOST="${MAXCOST:-0.05}"
mkdir -p "$OUT/frames"
API=https://api.apify.com/v2/acts

run() { # run <actor> <json-input> <file-ra>
  curl -sS -m 170 -X POST \
    "$API/$1/run-sync-get-dataset-items?timeout=150&maxTotalChargeUsd=$MAXCOST" \
    -H "Content-Type: application/json" -d "$2" -o "$3"
}

# 1. Transcript + metadata (actor tính phí theo reel; reel đã lấy trước đó được trả lại miễn phí)
run steadyfetch~instagram-reel-transcript-scraper "{\"reelUrls\":[\"$URL\"]}" "$OUT/transcript.json"

# 2. Link video: ưu tiên từ transcript, dự phòng bằng scraper chính chủ
VIDEO=$(python3 -I - "$OUT/transcript.json" <<'PY'
import json,sys
for r in json.load(open(sys.argv[1])):
    if r.get("videoUrl"): print(r["videoUrl"]); break
PY
)
if [ -z "${VIDEO:-}" ]; then
  run apify~instagram-reel-scraper "{\"username\":[\"$URL\"],\"resultsLimit\":1}" "$OUT/scraper.json"
  VIDEO=$(python3 -I - "$OUT/scraper.json" <<'PY'
import json,sys
d=json.load(open(sys.argv[1])); print(d[0].get("videoUrl","") if d else "")
PY
)
fi
[ -n "$VIDEO" ] || { echo "Không có videoUrl — chỉ dùng được transcript.json"; exit 2; }

# 3. Tải video. Nếu 403 từ [agent-proxy]: host CDN chưa được phép → xem SKILL.md
curl -sS -m 90 -o "$OUT/video.mp4" -w "tải video: HTTP %{http_code}, %{size_download} byte\n" "$VIDEO" || {
  echo "KHÔNG TẢI ĐƯỢC VIDEO: host CDN có thể chưa được phép (xem dòng [agent-proxy] / SKILL.md). Vẫn dùng được transcript.json." >&2
  exit 3
}

# 4. Khung hình mỗi 2 giây, ghép 4 khung/ảnh để Read ít lần
ffmpeg -loglevel error -y -i "$OUT/video.mp4" -vf "fps=1/2,scale=540:-1" "$OUT/frames/f%02d.jpg"
cd "$OUT/frames"; n=0; set --
for f in f*.jpg; do
  set -- "$@" "$f"
  if [ $# -eq 4 ]; then n=$((n+1)); ffmpeg -loglevel error -y $(printf -- '-i %s ' "$@") -filter_complex "hstack=4" "sheet$n.jpg"; set --; fi
done
if [ $# -gt 1 ]; then n=$((n+1)); ffmpeg -loglevel error -y $(printf -- '-i %s ' "$@") -filter_complex "hstack=$#" "sheet$n.jpg"
elif [ $# -eq 1 ]; then n=$((n+1)); cp "$1" "sheet$n.jpg"; fi
echo "xong: $OUT/transcript.json, $OUT/video.mp4, $OUT/frames/sheet*.jpg"
