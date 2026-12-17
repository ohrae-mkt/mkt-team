#!/usr/bin/env bash
# PC마다 한 번 실행: bash scripts/setup.sh "이름" "GitHub 이메일"
cd "$(dirname "$0")/.." || exit 1
[ -n "$1" ] && [ -n "$2" ] || { echo '사용법: bash scripts/setup.sh "이름" "GitHub 이메일"'; exit 1; }
git config user.name "$1"
git config user.email "$2"
git config core.hooksPath .githooks
git config core.quotepath false
git config pull.rebase true
echo "세팅 완료: 작성자 $1, 올리기 전 검사 켜짐"
