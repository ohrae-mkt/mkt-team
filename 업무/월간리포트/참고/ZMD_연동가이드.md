---
type: guide
title: ZMD 대시보드 연동 가이드 (월간 리포트 데이터 소스)
last_updated: 2026-08-06
---

# ZMD 대시보드 연동 가이드

월간 리포트의 **수치는 여기서 만들지 않는다.** ZMD(ZeroEyes 마케팅 대시보드) 레포에서 집계해서 가져온다.

## 왜 안 옮겼나

`scripts/monthly/`는 ZMD 레포의 자산이다. 옮기면 깨지는 것:
- ZMD 루트 `ZMD_SOP.md` §2·§3·§9의 산식·컬럼 인덱스 정의를 상대경로로 참조
- 주간 갱신(`scripts/weekly/`)과 같은 raw·정합 로직 공유
- ZMD는 Vercel 자동배포 레포: 구조 변경 리스크

그래서 **원위치 유지 + 이 문서로 연결**한다.

## 위치

```
projects/marketing-agency/zeroeyes-mkt-dashboard/
├─ ZMD_SOP.md                    ← 산식·컬럼 인덱스·정의 (§2·§3·§9)
├─ scripts/monthly/              ← 월마감 집계 (이 리포트가 쓰는 것)
│   ├─ README.md
│   ├─ jul_close.py              ← ①~⑥ 전 지표, 당월+전월 캘린더 집계
│   ├─ ga_event.py               ← GA 방문 구성 분해
│   └─ ad_wk_chk.py              ← 매체별 주차 광고비/클릭 + 네이버 일자별
└─ public/legacy/ad-channel.html ← 주차별 채널 배열(네이버/구글/당근 cost·cv·cpc·ctr·cpa)
```

## 실행

```bash
cd C:/Users/ohrae/Desktop/projects/marketing-agency/zeroeyes-mkt-dashboard
```

```bash
C:/Users/ohrae/anaconda3/python.exe scripts/monthly/jul_close.py
```

```bash
C:/Users/ohrae/anaconda3/python.exe scripts/monthly/ga_event.py
```

```bash
C:/Users/ohrae/anaconda3/python.exe scripts/monthly/ad_wk_chk.py
```

⚠️ **anaconda python**을 써야 한다 (pandas·openpyxl). 기본 `py -3` 아님.

## 새 달 세팅 (3줄만 고침)

1. `jul_close.py` 상단 `MON` 딕셔너리의 (시작,끝) 날짜를 해당 월로 교체
   - 현재: `MON={'6월':(2026-06-01, 2026-06-30), '7월':(2026-07-01, 2026-07-31)}`
   - 8월판이면 → `{'7월':(7/1,7/31), '8월':(8/1,8/31)}` (당월 + 전월 쌍을 유지)
2. `ga_event.py`·`ad_wk_chk.py`도 같은 날짜로 교체
3. `CSVP`(event05 교체 상담 인입 관리대장 CSV) 경로를 최신 파일로 갱신
   - 현재: `~/Downloads/2026 교체 상담 인입 관리대장_260720.csv`

## ⚠️ 광고 결손 점검: 마감 전 필수

매체 export는 **최근 주차가 통째로 결손**될 수 있다. 특히 네이버.

**반드시 `ad_wk_chk.py`로 네이버 주차·일자별 광고비가 평탄한지 확인**하고, 원본이 재저장되면 재추출한다.

- 결손 신호: 특정 주차 네이버 광고비/클릭만 급락(주변 주 대비), 일자별 특정일 0/누락
- **2026-07 마감 실제 사례**: 10:05 저장본은 네이버 7/20주 이후 결손 → 7월 네이버 132.3만으로 집계. 11:29 재저장본에서 **214.6만으로 정정**. 배포 v2.3의 "네이버 대폭 축소 11.4만"은 결손 오신호였음.
- → **7월 리포트는 정정된 214.6만 기준으로 쓴다.**

## 내부 정합 (자동 검증)

`jul_close.py`는 당월·전월 모두 아래 3개를 만족해야 한다. 불일치 = 추출 오류.

- 폼 합 = Tableau 총계
- 매체 합 = Tableau 총계
- 업종 합 = Tableau 총계

## raw 데이터 원칙

- raw는 **항상 구글드라이브 원본**에서 받는다. 로컬 복사본은 크기가 제각각이라 금지.
- 태블로 연결 데이터: `~/Downloads/26_2_(중요) 태블로 연결 데이터_2.xlsx`

## 리포트로 가져올 때

| 리포트에 필요한 것 | 어디서 |
|---|---|
| 월 마감 풀퍼널(노출·클릭·CTR·CPC·광고비·방문·상담인입·상담희망·CVR·CPA) | `jul_close.py` 출력 |
| GA 방문 구성 분해 | `ga_event.py` 출력 |
| 매체별 월 수치 | `ad_wk_chk.py` + `ad-channel.html` 주차 합산 → **"근사" 라벨 명시** |
| 업종별 상담인입 | `jul_close.py` 업종 집계 |

- **0.7 가망**은 영업 담당자 분류 기준 변경(2026-04-22)으로 연속·전년 비교 불가 → **상담희망을 메인 품질지표**로. 0.7엔 라벨 붙인다.
- ZMD 매체별은 utm 매칭 + 주차 합산이라 월 단위는 근사다. 슬라이드에 명시.
