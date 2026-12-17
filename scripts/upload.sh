#!/usr/bin/env bash
# 팀 저장소에 올리기: bash scripts/upload.sh "[업무명] 한 줄 요약"
# 종료코드: 0 완료, 1 검사에 걸림, 2 충돌, 3 연결 문제
cd "$(dirname "$0")/.." || exit 3
export GIT_TERMINAL_PROMPT=0
[ -n "$1" ] || { echo '사용법: bash scripts/upload.sh "[업무명] 한 줄 요약"'; exit 1; }
[ "$(git config core.hooksPath)" = ".githooks" ] || { echo "PC 세팅 먼저 필요: bash scripts/setup.sh"; exit 1; }
[ "$(git branch --show-current)" = "main" ] || { echo "main 브랜치가 아니거나 정리 중인 충돌이 있음"; exit 2; }
git remote get-url origin >/dev/null 2>&1 || { echo "아직 팀 저장소에 연결되지 않음"; exit 3; }

git add -A
if ! git diff --cached --quiet; then
  git commit -q -m "$1" || { git reset -q; echo "올리지 않음. 파일은 그대로 있음"; exit 1; }
fi

for try in 1 2 3; do
  git fetch -q origin || { echo "팀 저장소에 연결 못 함. 작업은 이 PC에 저장됨"; exit 3; }
  if git rev-parse -q --verify origin/main >/dev/null && ! git rebase -q origin/main >/dev/null 2>&1; then
    echo "충돌: 다른 사람도 같은 부분을 수정함"
    git diff --name-only --diff-filter=U | sed 's/^/  - /'
    git rebase --abort
    echo "올리지 않음. 내 작업은 이 PC에 그대로 있음"
    exit 2
  fi
  if git push -q -u origin main; then
    echo "팀 업로드 완료: $(git log -1 --format='%h %s')"
    exit 0
  fi
done
echo "팀 업로드 실패. 작업은 이 PC에 저장됨"
exit 3
