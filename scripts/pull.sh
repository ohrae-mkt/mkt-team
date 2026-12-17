#!/usr/bin/env bash
# 팀 저장소의 최신 내용 받기. 내 수정은 건드리지 않음
cd "$(dirname "$0")/.." || exit 0
export GIT_TERMINAL_PROMPT=0 GCM_INTERACTIVE=never
[ "$(git config core.hooksPath)" = ".githooks" ] || echo '[팀 싱크] 이 PC는 세팅 전. 인수인계/README.md의 "PC 세팅" 먼저 진행'
git remote get-url origin >/dev/null 2>&1 || { echo "[팀 싱크] 아직 팀 저장소에 연결되지 않음"; exit 0; }
timeout 30 git fetch -q origin main 2>/dev/null || { echo "[팀 싱크] 받기 실패. 지금 보이는 내용은 최신이 아닐 수 있음"; exit 0; }
n=$(git rev-list --count HEAD..origin/main)
[ "$n" -eq 0 ] && { echo "[팀 싱크] 이미 최신"; exit 0; }
old=$(git rev-parse HEAD)
if git merge -q --ff-only origin/main >/dev/null 2>&1; then
  echo "[팀 싱크] 새 변경 ${n}건 받음"
  git log --format='- %cs %an: %s' "$old..HEAD" | head -15
else
  echo "[팀 싱크] 새 변경 ${n}건이 있지만 이 PC에 안 올린 작업이 있어 받지 않음. 올리면 함께 정리됨"
fi
exit 0
