# GA4·GTM (측정·전환 추적)

- 담당: 황일인 (검토·협업: jinny / 공홈 코드 변경은 저장소 `ohrae-git/ZE_Homepage_Dev` PR로)
- 업데이트: 2026-12-21
- 주기: 매주 월(네이버↔원장 대조 읽기, 격차 판정) / 매월(리포트 전환 정의 점검) / 필요 시(캠페인 링크 utm, 새 페이지·CTA, 배포 후 검증)
- 네이버 광고 운영 자체는 [업무/네이버/README.md](../네이버/README.md), 구글애즈 운영은 [업무/구글애즈/README.md](../구글애즈/README.md)

## 한눈에

- 공홈(www.zero-eyes.com) 방문·버튼 클릭·상담 폼 제출을 GA4·GTM·광고 픽셀로 측정하고, 네이버·구글에 전환 신호를 보내는 일
- 규모: GA4 운영 속성 1개, GTM 컨테이너 1개, 상담 폼 Typeform 3종, 네이버 전환 2유형, 구글애즈 리드 전환 액션 여러 개
- 정답 숫자 = 내부 원장(인입상담 관리대장)의 상담인입. 매체 전환수는 입찰 최적화 신호로만 사용 (2026-12-07 판정 기준 일원화)
- 27년 연결 KPI: [H1] 상담 CPA 2.7만 이하, [H3] 성과 데이터 주 1회 갱신(ZMD 연동·주차 마감). 둘 다 utm 귀속이 맞아야 계산 가능
- 27년 함께 준비 항목: 상담인입 후 리드타임 측정 (27년 방향성 계획 v1)

## 현재 상태

### 측정 설정 (2026-12-21 기준)

| 항목 | 값 | 비고 |
|---|---|---|
| GA4 운영 속성 | [ZE] Homepage / `G-FXJ7HP16EE` / `properties/285200186` | Typeform 3종도 같은 측정 ID. 상담 링크 유입도 여기로 |
| GA4 빈 중복 속성 | zeroeyes-homepage / `G-4SR29BS0HW` (속성 496800330) | 데이터 없음. 조회 금지, 정리 백로그 |
| GA4 개발 속성 | `G-5801FL6J30` (`ga4Dev`) | 미리보기 호스트 차단으로 현재 미사용 (이슈 #217) |
| GTM | `GTM-NCXKML2` | 전 환경(미리보기 포함)에서 로드됨 |
| GA4 설치 방식 | 코드(`src/components/Analytics.astro`)에서 1회 설정 | GTM 안 GA4 구성 태그는 9/17 삭제(중복 집계 해소) |
| 네이버 공통키 | `s_4ab925450c47` | CTA 클릭 = 유형 5(기타), 폼 제출 = 유형 4(신청완료) / 9/10부터 |
| 구글애즈 | `AW-416676538` | 제품소개서 신청 완료·빠른상담 신청 제출·탁구장 견적문의 제출 등 전부 `SUBMIT_LEAD_FORM` |
| Typeform | 빠른상담 `iaQ3LOz1` / 제품소개서 `MGRNaisx` / 탁구장 소개서 `uVtPelPh` | 숨은 필드: utm 5종·page·btn·referrer·landing·cta·location |
| 공홈 코드 | Astro, 저장소 `ohrae-git/ZE_Homepage_Dev` | 2026-11 기준 Webflow 아님. 트래킹 ID는 `src/data/tracking.ts` |

- 구글애즈 전환 발화 경로: 6/18 기준 GTM 안 구글애즈 전환 태그가 Typeform 제출(`form-submit`) 신호로 발화. 현재도 같은 구조인지 확인 필요

### GA4 이벤트 (코드 `src/scripts/cta.ts` 기준)

- `cta_click`: 사이트 전체 단일 규칙. 파라미터 page·location·label (9/17~, 이슈 #228)
- `quick_consult`·`brochure` 등 전용 이벤트: `CtaButton` 클릭 시 `cta_click`과 함께 1건
- `cta_submit`: Typeform `onSubmit`(실제 제출) 시점. `event_label`=위치, `form_key`=폼 ID (9/8~)
- `TypeformSubmit`·`TypeformQuestionPassed`: `event_category`=폼 ID (제품소개서 9월 중순~, 나머지 11/13~)
- 6/18 GTM에 만든 `cta_click` 태그(v50, button_id 기반)가 아직 살아 있는지 확인 필요 (코드 쪽과 중복 가능성)

### 최근 변경 (운영 반영일)

- 11/26 PR #282: 체험 페이지 GA4 이벤트 + 제출 시 네이버 전환(유형 4만)
- 11/30~12/2 PR #285·#286: 빈 `utm_term`을 `n_query`로 채움(`ze_term_src=n_query` 표시), 붙은 utm_campaign/utm_content 분리, 숨은 필드 `btn`·`landing` 부활
- 12/7 11:49 PR #287: 페이지를 옮겨도 utm 유지(sessionStorage `ze_utm_carry`). 이어준 건은 `landing` 끝에 ` |carry:<들어온 경로>`
- 12/7 네이버 전환 재검수 4항목 전부 정상 (체험 페이지 `/experience/studycafe-simple/`·`/experience/pingpong-simple/` 포함)
- 12/16 11:04 PR #294: `?ze_internal=on`으로 연 브라우저는 네이버 전환(4·5) 미전송. GA4·원장·다른 픽셀은 그대로
- 12/16 키워드 인사이트 시트에 `14_네이버_원장_대조` 탭 신설. 매주 월 11:20 자동 갱신 (jinny PC)

### 진행 중 검증·미결

| 항목 | 기한 | 상태 |
|---|---|---|
| 테스트 제외 효과(12/21주) | 12/28(월) | Claude 예약 작업 `naver-internal-exclude-check-1228` (jinny PC → jinny 텔레그램). 12/17 1차: 배포 뒤 네이버 광고 제출 1건 정상, 표본 1건 |
| 네이버↔내부 격차 재측정 12/14주·12/21주 | 12/22·12/29 | 12/7주 네이버 25 vs 내부 13 (+12, 1.92배). 25건 중 테스트 11건. 자동 예약 없음, 수동 |
| 체험 페이지 전환이 네이버 관리 화면에 실집계되는지 | 12/9 예정 | 확인 기록 없음. 확인 필요 |
| 네이버 광고 전환 유형 선택 = 신청완료(lead)인지 | 미정 | 확인 필요 (코드만으로 리포트 기준 안 바뀜) |
| 서치콘솔 색인 4주차(리디렉션 97건 추세) | 12/14 | `zeroeyes-index-check-w2`까지 예약. 4주차 결과 기록 없음, 확인 필요 |
| 신규 프라이싱 주간 모니터링 | 매주 | 예약 작업 `weekly-pricing-monitoring`(시트 갱신). 현재도 도는지 확인 필요 |
| `tracking.ts` 접합 기준일 주석 공란 | 미정 | 실제 값 2026-09-10 (`conv_split.py` CUTOVER). 코드 주석만 비어 있음 |
| 6/18 정리 백로그 | 미정 | GTM 레거시 `TypeformSubmit` 규칙 16개, 빈 GA4 속성, cta_click 값 분포 점검 |

## 하는 법

### 매주 (월)

1. 11:20 자동 갱신된 `14_네이버_원장_대조` 탭 읽기 (갱신은 jinny PC 작업 스케줄러 `NaverSA_LeadReconcile_Mon`)
   - 볼 칸: 네이버 폼제출 / 원장 네이버 광고 / 실제 네이버 상담 / 테스트 / 광고 표시 없음 / 중복
2. 격차 판정 (아래 판단 기준). 급증 주는 테스트 제출부터 의심
3. carry 효과 세기: 원장 `Tableau_전환` 탭 landing 열에서 ` |carry:` 포함 건수(주별, 매체별)
4. GA4 `cta_submit` 주간 건수와 원장 상담인입 대략 비교 (급감이면 계측 회귀 의심 → 라이브에서 버튼 눌러 확인)
5. 결과는 `업무/GA4_GTM/기록/`에 한 줄씩 누적
- Claude로 하려면: 시트·GA4 API 읽기에 서비스계정 키 필요. 키는 jinny PC에만 있음 → 이관 전까지 시트 UI로 확인
- jinny PC 명령(참고): `naver-searchad-mcp`에서 `python -W ignore lead_reconcile.py --dry` (시트 안 씀), 격차는 `conv_split.py 2026-09-08`
- GA4 방문수 export(ZMD용 매주 사람 몫)는 [ZMD_주간성과](../ZMD_주간성과/) 쪽 절차 참고

### 매월

1. 월간 리포트 광고 파트에 전환 정의 주석 확인
   - 네이버 전환: 세션당 1건(빠른상담 폼 공통), 간접전환 포함
   - 12/7 이전 채널별 상담은 광고 일부가 자연으로 잡혀 있어 전후 비교 금지
2. GA4 조회 속성이 [ZE] Homepage(`G-FXJ7HP16EE`)인지 매번 확인

### 필요 시

- 캠페인 링크 만들기
  - 제로아이즈 UTM 규칙표(구글시트) 토큰 재사용. 새 토큰 만들기 전 규칙표 먼저 확인 (시트 ID 확인 필요)
  - utm_source = 소문자 매체명. 네이버 검색광고는 `utm_term={keyword}`
  - 운영팀 인입: `kakao` / `channel_message` / `op_{new|ex}_{업종}` / `op_{new|ex}` ([참고](참고/20260708_운영팀인입UTM.md))
- 사이트 안 링크: 코드에서 `src/data/utm.ts`의 `withUtm()` 사용 (source 기본값 `Homepage`, carry 대상 아님)
- Typeform 링크에는 utm 다시 붙이지 않음: `transitiveSearchParams: true`가 현재 주소 쿼리를 자동 전달
- 새 페이지·CTA: 반드시 `components/CtaButton.astro` 사용. 직접 만든 버튼은 GA4·네이버 전환 0건
  - 새 랜딩 측정 기획안: 공유드라이브 「[26Q4] 홈페이지_GA/GTM 테스트」의 2604 양식으로 작성
- 공홈 코드 변경 절차
  1. GitHub 이슈 작성(`@claude` 봇 처리) 또는 로컬 Claude로 브랜치 작업
  2. PR 생성 → 미리보기 확인 → 머지 → 운영 반영 (main 직접 커밋·force push 금지)
  3. `tracking.ts`는 마케팅 소관이라 승인 없이 변경 가능. `.github/`·`site.ts`·매장 데이터는 `needs-human-review` 라벨 필요
  4. 운영 HTML에 바뀐 코드가 실렸는지 확인 (예: 12/7 `ze_utm_carry` 문자열 확인)
  - 저장소 공동 작업자: ohrae-mkt(마케팅 계정), hjkim-ohrae(개발). 서버·인프라 문의 창구는 내부 개발팀. 리뷰 담당 지정 여부 확인 필요
- 배포 후 검증
  - PR 미리보기(`ohrae-git.github.io`)는 GA4가 안 켜짐 → DebugView 비어 있는 게 정상. 브라우저 콘솔 `[gtag:dev]` 줄로 확인
  - 운영은 GA4 실시간 보고서 + 원장으로 확인. 실제 폼 제출 테스트 전 그 브라우저에서 `?ze_internal=on` 먼저
- 팀 테스트 브라우저 등록: PC·휴대폰 각 브라우저에서 `https://www.zero-eyes.com/?ze_internal=on` 1회 접속. 해제는 `=off`
- GTM 수정: GTM 콘솔 UI 작업 (Claude in Chrome 가능). 게시 전 미리보기 검증, jinny 확인 후 게시
  - GTM에 GA4 구성 태그 추가 금지. 광고 태그는 운영 도메인(Page Hostname)에서만 발화하게 잠글 것

## 판단 기준

| 상황 | 기준 | 근거 |
|---|---|---|
| 네이버 폼제출 − 내부 네이버(중복 FALSE) | 주 +3~5건이면 평상 | 배포 전 13주(9/8~12/6) 178 vs 136, +42건, 1.31배 |
| 격차가 0~1건으로 줄면 | utm 승계 효과로 판정 | naver-conv-gap-recheck 판정 규칙 |
| 단정 시점 | 한 주로 단정 금지, 2~3주 추가 관찰 | 12/7주 +12건은 테스트 11건 섞임 |
| 원장 "test" | 중복 칸·상담결과 모두 빈 행. 최근 건은 영업 미기재일 수 있어 단정 금지 | lead_reconcile 분류 규칙 |
| 테스트 0건 주 | "효과 입증" 아니라 "섞인 테스트 없음"으로 표현 | 팀 테스트 자체가 없었을 수 있음 |
| 네이버 CTA 클릭 전환(유형 5) | 성과 판단에 쓰지 않음 | 8/31~9/6 클릭 전환 90건 vs 실제 상담 8건(약 11배) |
| 네이버 상담의 utm_term 빈값 | 25% 안팎이면 정상(확장검색) | studycafe 상담 26% vs 확장검색 클릭 24% (11/30) |
| 구글애즈 전환 액션 침묵 | 주평균 10건 이상 액션이 7일 0건 = 태그 고장 의심, 3~10건 = 확인 | google-ads-watch 규칙. 감시 알림은 jinny 수신 |
| 구글 전환 급감 | 최근 D-3 이내는 판단 보류 | 클릭 시점 소급 기록 |
| 페이지 전환율 | 주간 방문 100회 미만이면 전환율 미기재 | weekly-pricing-monitoring 규칙 |

## 반복되는 함정

- 빈 GA4 속성(`G-4SR29BS0HW`)을 보고 "이벤트 안 잡힌다" 오인 (6/18) → 항상 [ZE] Homepage(`G-FXJ7HP16EE`)에서 확인
- GTM에 GA4 구성 태그를 넣어 page_view 2배 (9/17 해결, PV/세션 3.18 → 1.15) → GTM 쪽 재시도 금지
- 폼을 열기만 해도 전환 집계 (6/18 GTM v51 수정, 9/9 네이버 클릭·제출 분리) → 새 폼은 제출 성공 자리에서만 `trackFormSubmit`
- 네이버 빈 utm_term을 링크 누락으로 오해 → 확장검색. 실제 검색어는 `landing` 열의 `n_query`
- 브랜드검색 링크의 `utm_term={query}`는 네이버가 치환 안 함 → 리터럴로 들어옴. 수정은 네이버 UI 전용
- 네이버 전환과 원장을 같게 맞추려 함 → 구조적으로 불가(간접전환, 세션 vs 중복 기준). 원장이 정답
- 네이버 전환은 세션당 최대 1건(빠른상담 폼 공통 키) → 체험 페이지 전환 = 그 세션 첫 제출 위치일 때만
- 팀 테스트 제출이 전환에 섞임 (12/7주 25건 중 11건) → 테스트 전 `?ze_internal=on`
- Typeform에 숨은 필드를 추가해도 원장 시트 미러에 칸이 자동으로 안 생김 (`cta`·`location`은 버려짐) → 쓸 수 있는 칸은 `btn`·`landing`
- `Tableau_전환`은 빠른상담·제품소개서·탁구장소개서 3탭만 읽음(단일 ARRAYFORMULA) → 칸 추가 시 원천 3탭+연동+수식 동시 수정
- `btn` 값 모양이 2026-09 전후로 다름 → 직접 비교 금지
- 원장 `중복` 열은 `FALSE`/`TRUE` 문자, Date는 UTC(0~9시 제출이 하루 전) → ZMD 주차와 몇 건 차이 가능
- GTM 레거시 `TypeformSubmit` 규칙 16개는 지금 죽어 있음 → `/to/` 전체화면 폼 도입 시 오집계 위험, 도입 전 정리
- 운영팀·MMS 링크의 `?utm_` 뒤가 잘리면 집계 누락 → "통째로 복사" 안내 필수
- 네이버 광고 관리 UI는 Claude 브라우저 둘 다 차단 → 사람이 직접 확인·수정

## 자료 위치

| 자료 | 위치 | 비고 |
|---|---|---|
| 공홈 코드 | GitHub `ohrae-git/ZE_Homepage_Dev` | 트래킹 `src/data/tracking.ts`, 전송 `src/scripts/cta.ts`, utm 보정 `src/components/UtmTermFallback.astro`, utm 생성 `src/data/utm.ts` |
| 공홈 운영 문서 | 같은 저장소 `docs/06_운영가이드.md`, `docs/07_운영전환.md`, `CLAUDE.md` | PR·라벨·배포 규칙 |
| GA4 | analytics.google.com [ZE] Homepage `285200186` | 권한 인수 필요 |
| GTM | tagmanager.google.com `GTM-NCXKML2` | 6/18 게시 계정 mkt 공용 계정 |
| 인입상담 관리대장(원장) | 구글시트 `1ZKjYSbUyKR5UBD2NJbCe3SItgatPZ2qu4yUvaJZQm_o` | 탭 `상담내역`·폼 미러 3탭·`Tableau_전환`. 개인정보 포함, 열 골라 읽기 |
| 네이버↔원장 대조 | 구글시트 `1o2SWwSBcVq-bb0rNeY8b-milWyZdAXwca-K3_oEC0vk` 탭 `14_네이버_원장_대조` | 매주 월 11:20 자동 (jinny PC) |
| 태블로 연결 데이터 | 구글시트 `1l47MsVoGdimKzidYMDNVIxS7h4ecz1yPeyXqYULh9Pw` 탭 `GA_TEST` | ZMD GA 적재 대상 |
| GA 지표별 모니터링 | 구글시트 `1s1QAct3SeNDx1gFzDZLr208zlBDSbzc7xPYgHUTr3N4` 탭 `신규프라이싱` | 다른 탭 손대지 않음 |
| GA/GTM 기획안 양식(2604) | 구글 슬라이드 `1x73pxw16IZgXLEIrzhdzo6Lc6wa_n5LfPyCa6hh8Czk` | 2611 체험 매장·2612 공유창고 기획안은 공유드라이브 「[26Q4] 홈페이지_GA/GTM 테스트」 |
| 제로아이즈 UTM 규칙표 | 구글시트 | 위치 확인 필요 |
| 대조·격차 스크립트 | `naver-searchad-mcp/lead_reconcile.py`, `conv_split.py` | jinny PC |
| ZMD GA 적재 | `marketing-agency/zeroeyes-mkt-dashboard/scripts/ingest/ga_test.py` (README 동봉) | jinny PC, 매주 월 09:10 `ZMD-Ingest-GA` |
| GA4 읽기 서비스계정 | `ga4-reader@zero-eyes-seo-audit` (키 `~/.config/ga4/ga4-reader.json`) | jinny PC. 키 파일 공유는 jinny와 결정 |
| 예약 점검 작업 | `~/.claude/scheduled-tasks/` 아래 `naver-internal-exclude-check-1228`, `naver-conv-gap-recheck`, `weekly-pricing-monitoring`, `zeroeyes-index-check-w1·w2` | jinny PC, 결과는 jinny 텔레그램 |
| 상담인입 진단 기존 자료 | `zeroeyes_webpage/docs/study-cafe-cro/TYPEFORM-DIAG.md`, `naver-searchad-mcp/상담인입검토_20261113.html` | jinny PC. 새로 파기 전 먼저 읽기 |
| 참고 사본 | [운영팀 인입 UTM](참고/20260708_운영팀인입UTM.md), [네이버 전환 검수·격차 분석](참고/20261207_네이버전환검수_격차분석.md), [6/18 GTM 점검 결과](참고/20260618_공홈GTM_결과보고.md) | 이 폴더 |

## 넘겨받은 뒤 첫 할 일

- 1/25 출국 전 권한 인수: GA4 [ZE] Homepage, GTM `GTM-NCXKML2`, Typeform 관리자, GitHub `ohrae-git/ZE_Homepage_Dev`, 원장·대조 시트. 서비스계정 키 이관 여부 jinny와 결정
- 본인 PC·휴대폰 브라우저에서 `https://www.zero-eyes.com/?ze_internal=on` 1회 접속
- 12/28 테스트 제외 결과(jinny 수신) 공유받고, 12/14주·12/21주 격차를 같은 방식으로 재측정해 `기록/`에 남기기
- 확인 필요 3건 처리: 네이버 전환 유형 선택(신청완료), 체험 페이지 전환 실집계, GTM `cta_click` 태그와 코드 이벤트 중복 여부
- 6/18 백로그(레거시 규칙 16개·빈 GA4 속성) 정리 여부 jinny와 결정
