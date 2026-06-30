#!/bin/bash
# pill-counter を GitHub Pages に反映するスクリプト
# このファイルをダブルクリックすると、変更が自動で公開URLに反映されます。
cd "$(dirname "$0")" || exit 1

echo "==== pill-counter デプロイ開始 ===="
git add -A
if git diff --cached --quiet; then
  echo "変更はありませんでした。"
else
  git commit -m "更新: $(date '+%Y-%m-%d %H:%M')"
  git push origin main
  echo ""
  echo "✅ 反映しました。1〜2分後に公開URLが更新されます:"
  echo "   https://pharma2222.github.io/pill-counter/"
fi
echo ""
echo "（このウィンドウは閉じて大丈夫です）"
