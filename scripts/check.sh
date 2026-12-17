#!/usr/bin/env bash
# 커밋할 파일에 올리면 안 되는 내용이 있는지 검사. 걸리면 종료코드 1
cd "$(git rev-parse --show-toplevel)" || exit 1
files=(); while IFS= read -r -d '' f; do files+=("$f"); done < <(git diff --cached --name-only -z --diff-filter=ACMR)
[ ${#files[@]} -eq 0 ] && exit 0
bad=0
report() { echo "[차단] $1"; printf '%s\n' "$2" | sed 's/^/  - /'; bad=1; }

ext=$(printf '%s\n' "${files[@]}" | grep -iE '\.(xlsx?|xlsm|csv|tsv|pptx?|twbx?|db|sqlite[0-9]*|pem|key)$|(^|/)\.env($|\.)')
[ -n "$ext" ] && report "원본 데이터나 키 파일. 드라이브에 두고 링크만 기록" "$ext"

phone=$(git grep --cached -lIE '(^|[^0-9.])01[016789][- ]?[0-9]{3,4}[- ]?[0-9]{4}([^0-9]|$)' -- "${files[@]/#/:(literal)}")
[ -n "$phone" ] && report "휴대폰 번호 형식" "$phone"

key=$(git grep --cached -lIiE 'AIza[0-9a-z_-]{35}|-----BEGIN [A-Z ]*PRIVATE KEY|gh[pousr]_[a-z0-9]{30,}|github_pat_[a-z0-9_]{30,}|sk-[a-z0-9_-]{30,}|xox[abp]-[0-9a-z-]{20,}|(api[_-]?key|secret|token|password|비밀번호)["'"'"']?[[:space:]]*[:=][[:space:]]*["'"'"']?[a-z0-9+/=_-]{16,}' -- "${files[@]/#/:(literal)}")
[ -n "$key" ] && report "비밀번호·API 키 형식" "$key"

# GitHub가 경고를 띄우는 기준인 50MB
for f in "${files[@]}"; do
  s=$(git cat-file -s ":$f" 2>/dev/null || echo 0)
  [ "$s" -gt 52428800 ] && report "50MB 초과" "$f"
done
exit $bad
