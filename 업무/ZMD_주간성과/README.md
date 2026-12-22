# ZMD·주간 성과 마감

- 담당: 황일인 (검토·배포 승인: 은진님)
- 업데이트: 2026-12-22
- 주기: 매일(자동 수집·진행중 주차 갱신) / 매주 월(주차 마감·주간회의 수치) / 매월(월마감 집계)

## 한눈에

- ZMD(ZeroEyes Marketing Dashboard): 상담인입·광고·공홈 GA를 주차별로 보는 사내 대시보드. Vercel 배포, ohrae.biz 구글 계정 로그인
- 화면 5개: 상담인입(`consultation`) · 광고 상세(`ad-overview`) · 광고 채널별(`ad-channel`) · 공홈 GA(`ga`) · 랜딩(`index`) + 영업 인사이트(`sales-insight`)
- 규모(12/14주): 상담인입 49건 · 광고비 약 210만 원/주 · 공홈 방문 2,713. 26년 1~11월 월평균 상담인입 250건, 월 광고비 676만
- 27년 목표 [H3] 성과 데이터: 어드민 데이터 주 1회 갱신 (1-1 ZMD 연동, 1-2 주차 마감). 수행 여부로 평가
- 연결 목표: [H1] 상담 CPA 2.7만 이하 · 0.7 비중 11% 이상 / 팀 BASE 월 상담인입 238건 · 0.7 가망 연 315건. 은진님 [J4] 성과관리 어드민 1월 가동(1/25 출국 전)

## 현재 상태

- 12/21: 12/14주(idx49) 마감 완료. 대시보드 v4.4 커밋·push(Vercel 자동 배포). 상세는 `참고/ZMD_상세데이터_1214주.md` (11/23주~12/14주 4주치 팀 저장소에 올림)
  - 상담인입 49(전주 53) · 구글 29 · 네이버 11 · 자연 6 · 당근 0 · 기타 3(ChatGPT 유입) · 0.7↑ 8 · 상담희망 28
  - 상담CPA(광고) 47,597 → 52,410원
- 12/21 마감 때 0.7↑ 재동기화 3건: 11/2주 8→9 · 11/30주 4→2(감소) · 12/7주 2→4. 감소 처리 결과 확인 필요
- 12/7부터 공홈 UTM 이어주기(carry, 페이지 이동 후 처음 광고 utm 유지) 적용. 12/14주는 적용 2주차, UTM 복구 건 15→9
  - 네이버 매체 전환 vs 내부 상담인입 차이(+12건, 적용 전 평균 +3.2건)는 「2~3주 더 측정」 상태. 12/21주 마감이 3주차
- 당근 집행 없음(종료). 채널 탭 자동 감지상 8/7 이후 행 없음
- 자동 작업(은진님 PC, 알림은 은진님 텔레그램): 네이버 수집 매일 09:10 · GA 적재 월 09:10 · 진행중 주차 평일 10:00 · 주간 점검 월 10:00
- 미결
  - `ga.html` GA 전환(`TOT.cv`·`GA_CVT`) 기준: 지난주까지 제품소개서 기준, 패처는 전 페이지 값을 넣음. 통일 기준 확인 필요
  - GA 누계 블록("29주 · 121,008") 오래된 값 그대로 승계 중
  - `scripts/weekly/` 패처 4개에 11/16자 미커밋 수정 잔존
  - 팀 대시보드 `jjh-mkt-dashboard`: 로컬 `index.html` 최종 수정 12/14, 12/14주 반영 여부 확인 필요
  - ZMD와 `jjh-mkt-dashboard` 이중 운영(월요일 입력 두 군데) 정리 여부 미결(12/3 제기). 「성과관리 어드민」이 어느 쪽인지 확인 필요
  - 은진님 기록상 자동 작업 로그인 만료 경고(12/22~12/25 예상)

## 하는 법

### 매일 (자동, 은진님 PC)

1. 09:10 `ZMD-Ingest-Naver`: 네이버 검색광고 API → 관리대장 `네이버` 탭 append (`scripts/ingest/run_daily.ps1`). `Tableau_광고`는 ARRAYFORMULA로 자동 반영
2. 평일 10:00 `ZMD-Daily`: 진행중 주차 참고치를 `consultation.html`의 `const PROG` 한 줄만 바꿔 자동 push (`scripts/zmd-daily.ps1`). 한 줄 외 변경 있으면 멈춤
   - 같은 실행에서 `watch_o7.py`가 마감 주차 0.7↑ 변화(N→M)를 텔레그램으로 알림
3. 일인님 몫: 실패 알림은 은진님에게 감. 일인님은 ZMD 「이번주 진행중」 탭으로 확인. PC 꺼짐으로 밀리면 깨어난 직후 실행됨

### 매주 월: 주차 마감 (월~일 7일)

사전 작업 (사람, 10:00 전)
1. GA4 탐색 `홈페이지 OKR 기준_방문자` 기간을 지난주 월~일로 → Google Sheets로 내보내기 → `ZMD_GA_수집함` 폴더로 드래그. 09:10 `ZMD-Ingest-GA`가 검증 후 `GA_TEST` 탭 적재
   - GA4 방문수(Entrances)는 Data API로 못 뽑아서 이 단계만 사람 몫
2. 구글애즈 저장 보고서 CSV를 받아 관리대장 `구글검색`·`구글DA` 탭에 지난주분 붙여넣기
   - DA 보고서명 `태블로 raw data 실적최대화_251010`(디맨드젠 포함). 검색 보고서명 확인 필요
   - 구글 자동 수집은 보류(구글 사후 수정으로 API·보고서 숫자 불일치, 은진님 11/13 결정)
3. 폼 3탭(탁구장소개서·빠른상담·제품소개서)의 `중복`·`상담미진행` 체크박스를 지난주 범위에 깔기. 영업 입력이 끝났는지 사람이 판단 후. 자동화(Apps Script) 구현 여부 확인 필요
4. 교체(픽코) 상담 CSV가 있으면 Downloads에 최신본 (SOP §10)

자동 점검 (월 10:00 `ZMD-Weekly`, `scripts/zmd-weekly.ps1`)
5. `row_headroom.py`: 시트 행 상한 6주 미만이면 알림
6. `weekly_auto.py --extract`: 시트 수정시각 · 대상 주차 · 중복 공란 점검 → 추출기 3종 실행 → `scripts/weekly/weekly_auto_last.txt`
   - 종료 코드 0 준비됨 / 10 아직 아님(정상) / 1 오류
7. 0이면 Claude 세션이 `week-<idx>-notes.json`(문구 18개 키, `NOTES_CONTRACT.md`) 작성 후 패처 실행, 은진님에게 「배포할까요?」 보고
   - 0.7↑ 드리프트에서 assert로 멈추는 게 정상. 승인은 `ZMD_O7_ACK="43:8->9,..."` 환경변수로 재실행

마감 완료 (사람 + Claude)
8. 패처 순서: `patch_consult6` → `patch_quality6` → `etc_subsplit` → `patch_content6` → (`patch_adchannel6`·`patch_ga6`·`patch_adoverview6`) → 마지막 `sync_channels6`
9. 검증: `node scripts/weekly/validate.js public/legacy/<파일>.html` 4개 + 배열 길이 균일 + 6채널 합 = total
10. `index.html` 정적 문구 갱신, `naver-searchad-mcp/kwi_zmd_page.py`로 `sales-insight.html` 재생성
11. `git diff --stat public/legacy/` 확인 → 은진님 승인 → HTML만 stage, 한글 커밋 → `main` push → 1~2분 뒤 라이브 확인
12. `docs/weekly/ZMD_상세데이터_<MMDD>주.md` 작성(총괄·채널·업종·캠페인·네이버 전환 매칭·GA)
13. `jjh-mkt-dashboard`: `python tools/daily_update.py "<태블로 연결 데이터.xlsx>" "<교체 관리대장 - 신청.csv>"` → SNAP·MON 자동 대조 확인 → push
14. 월 오후 마케팅팀 주간회의: 노션 MKT Sprint보드 주간 회의 페이지에 수치 기입
15. 화 10:00 대표 스크럼(C레벨 주간보고): `clevel-mkt-report` 스킬(은진님 PC `~/.claude/skills/`)로 1페이지 초안. 작성 담당 확인 필요

- Claude가 하는 것: 추출·문구 초안·패처·검증·상세데이터 md·daily_update 실행
- 사람만 하는 것: GA4 export, 구글 보고서 붙여넣기, 체크박스, 0.7 드리프트 승인, 배포 승인, 노션 기입

### 매월 (2~3주차, 월간 리포트용)

1. `scripts/monthly/jul_close.py`·`ga_event.py`·`ad_wk_chk.py` 상단 날짜(`MON`)를 당월+전월로 교체
2. `ad_wk_chk.py`로 네이버 주차·일자별 광고비 평탄한지 결손 점검 → 결손이면 재저장본으로 재추출
3. 폼 합 = 매체 합 = 업종 합 = Tableau 총계 확인 → 월간 리포트 광고 파트로 (`업무/월간리포트/`)

## 판단 기준

| 항목 | 기준 | 근거 |
|---|---|---|
| 마감 진행 | 대상 주 `중복` 공란 0건 | 공란은 필터에서 빠져 인입이 적게 나옴(9/7 사고) |
| 재현 게이트 | 직전 마감주 재추출 = 배포값 정확 일치 | 불일치가 드리프트면 배포값 보존(Rule 3) |
| 0.7↑ 재동기화 | 증가는 정상, 감소는 원인 확인 | 영업 사후 입력으로 증가가 정상 |
| 네이버 수집 재현 | 비용 외 열 차이 0 + 비용 ±1원 + 차이 행 전부 확장검색(`-`) | ingest README |
| GA 적재 재현 | 방문수 뺀 11열 차이 0 | 방문수는 API 재현 불가 |
| 시트 행 상한 | 가장 가까운 상한 6주 미만이면 조치 | `row_headroom.py` |
| 무효 인입 신호 | 업종 무효 3건↑ AND 무효율 30%↑ (업종 5건 미만 제외) | ZMD CLAUDE.md §1.4 |
| 새 캠페인 카드 | OFF 제외, 기존 캠페인은 최근 120일 전환 0이면 제외 | 은진님 10/28 |
| 부분주 비교 | 일평균으로만, 7일 마감 후 재검 | 월~수 run-rate 과장 실측 |
| 수치 이상 | 맞추지 말고 원인 명시 후 은진님에게 질문 | Rule 1·2 |

## 반복되는 함정

- 채널을 utm_medium까지 섞어 분류 → 자연 오분류. utm_source 단독 기준
- 6채널 vs 5채널 혼동 → consultation은 9/7부터 6번째 채널 「콘텐츠」(medium officialblog·cafe·blog·navercafe). `sync_channels6` 안 돌리면 같은 주 네이버 전환이 화면마다 다름. 상세데이터 md는 「5채널」 표기, 팀 대시보드는 공식블로그·카페·체험단 따로
- 상담희망 정의 → 네 + 빠른상담(v1.6). SOP §3의 「네만」 문구는 옛 정의
- 0.7↑ 집합 → `{0.7, 0.7_CRM, 1.0_CRM, 1}`(스크립트는 1.0까지 소문자 비교). 4/22 영업 분류 변경 전후 비교 주의
- 광고인입 ETC → consultation 포함, ad-overview·ad-channel 제외. 1건 어긋나도 정상
- 12/7 UTM 이어주기 전후 매체별 비교 → 광고 상담 일부가 그 전엔 자연으로 잡힘. 비교 금지
- 구글 광고비 정의 → 11/9주부터 디맨드젠 포함. 이전 주차와 직접 비교 금지
- 디맨드젠 합산 표기 → 탁구장 DG(`simple_pp_D`)·스카 DG(`sc_d`) 항상 분리
- 새 구글 캠페인 → 패처 `gda_key`/`cv_gda` 매핑 + 관리대장 `구글DA` K:L 매핑 둘 다 추가(예: `261204_sc_d_meta`→`sc_d`). 빠지면 채널 합에만 들어가고 카드엔 안 붙음
- 닫힌 주 구글 보고서 재붙여넣기 → DG가 딸려와 과거 광고비 증가. 금지
- 수기 구글 보고서도 늦게 잡힌 행은 영구 누락(11/11 1,917원 사례)
- 네이버 export 결손(7월: 132.3만 → 재저장본 214.6만) · 같은 날 두 번 적재(10/5) → 일자별 행수·광고비 평탄성 확인
- GA `dateGA` `#VALUE!` → 날짜는 원본 col0. 새 행 A열 서식 확인
- PC 꺼짐 → 수집이 깨어난 뒤 몰려 돎. GA 적재가 10:00 점검보다 늦었는지 확인
- `.ps1` UTF-8 BOM 없이 저장 → 한글 깨져 세션 멈춤
- `git add .` → `.bak`·docs·lib 섞임. HTML만 명시 add
- 데이터 배열만 바꾸고 정적 문구 방치 → 「지난주」 카드·라벨이 옛 주차로 남음
- OKR 시트 수치를 그대로 인용 → 0.7은 마감 당시 값, 광고비는 8~10월 DG 누락. `Tableau_전환`·`Tableau_광고`로 재집계
- 시트에 이메일·휴대폰 열 존재 → 출력·커밋·텔레그램·팀 저장소에 절대 넣지 않음

## 자료 위치

| 자료 | 위치 | 비고 |
|---|---|---|
| ZMD 저장소 | 은진님 저장소 `zeroeyes-mkt-dashboard` (로컬 `marketing-agency/zeroeyes-mkt-dashboard/`) | main push = Vercel 자동 배포 |
| ZMD 라이브 | `https://zeroeyes-mkt-dashboard.vercel.app/consultation` 외 | ohrae.biz 도메인 로그인 허용 |
| 주간 절차·정의 | `ZMD_SOP.md`, `CLAUDE.md`(§1 정의·§2 Rule) | 최종 갱신 7/28, 이후 변경은 §12 |
| 주간 파이프라인 | `scripts/weekly/` (README, `NOTES_CONTRACT.md`) | 파이썬 `anaconda3/python.exe` |
| 수집 자동화 | `scripts/ingest/README.md`, 설계 `docs/superpowers/specs/2026-11-12-zmd-weekly-ingest-automation-design.md` | 사람 몫·복구 명령 |
| 주간 상세데이터 | 팀 저장소 `참고/ZMD_상세데이터_<MMDD>주.md` (원본: ZMD 저장소 `docs/weekly/`) | 최신 1214주. 마감 후 팀 저장소에도 복사 |
| 월마감 | `scripts/monthly/`, `docs/monthly_close_2026-07.md`, `mkt_monthly_report/ZMD_연동가이드.md` | |
| 점검 결과·로그 | `scripts/weekly/weekly_auto_last.txt`, `scripts/logs/` | 은진님 PC |
| 스케줄러 | `zmd-weekly.ps1`·`zmd-daily.ps1`·`ingest/run_*.ps1` | 은진님 PC 작업 스케줄러 |
| 태블로 연결 데이터 | 구글시트 `26_2_(중요) 태블로 연결 데이터` `1l47MsVoGdimKzidYMDNVIxS7h4ecz1yPeyXqYULh9Pw` | `Tableau_전환`·`Tableau_광고`·`GA_TEST`·`계약` |
| 인입상담 관리대장 | 구글시트 `Zeroeyes MKT-Sales 인입상담 관리대장` `1ZKjYSbUyKR5UBD2NJbCe3SItgatPZ2qu4yUvaJZQm_o` | 폼 3탭·매체 탭(네이버·구글검색·구글DA). 유관부서 공용 |
| GA 수집함 | 드라이브 `ZMD_GA_수집함` `1rpbNwdfpDuc0GsbVTR0XhgAKCF460_EX` | GA4 속성 285200186 |
| 교체 상담 관리대장 | `2026 교체 상담 인입 관리대장 - 신청.csv` | Downloads, 고객정보 포함 |
| 팀 대시보드 | `jjhkorea/mkt-dashboard` (로컬 `projects/jjh-mkt-dashboard/`) | `tools/daily_update.py`, SNAP은 `tools/build.js`. 호스팅 확인 필요 |
| 주간회의 | 노션 마케팅팀 MKT Sprint보드 · 주간 회의 | 편집 권한 필요 |
| C레벨 주간보고 | `~/.claude/skills/clevel-mkt-report/SKILL.md` | 은진님 PC |
| 서비스계정 키 | 시트 읽기 `ga4-reader`, 쓰기 `naver-sa-report` | 은진님 PC, 파일 전달 방식 은진님과 협의 |

## 넘겨받은 뒤 첫 할 일

- 권한 확인: ZMD 로그인(ohrae.biz) · 저장소 쓰기 · Vercel · 두 시트 편집 · GA4 · 노션 (`인수인계/계정권한_체크리스트.md` §3·§5)
- 1/25 전 월요일 마감 1회 이상 은진님과 동행(사전 작업 1~4 직접 수행 → 승인 → push까지)
- 마감 실행 위치 결정: 은진님 PC 자동 점검 결과를 받아 진행 vs 일인님 PC에 저장소·키 세팅 후 직접 실행. 알림 수신자 변경 여부 포함
- 미결 정리: 11/30주 0.7↑ 감소 처리 · `ga.html` GA 전환 기준 · 패처 미커밋 수정 · 구글검색 보고서명
- 「성과관리 어드민」(1월 가동)이 ZMD인지 `jjh-mkt-dashboard`인지 은진님과 확정, 주 1회 갱신 대상 하나로 정리
