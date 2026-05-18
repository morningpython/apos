# Sprint Planning Summary - Season 2

> 작성일: 2026-05-17  
> 범위: Sprint-03 ~ Sprint-06  
> 기준 저장소: APOS Markdown 운영체계 + TypeScript 구현 준비 환경

---

## 1. 전체 Epic 목록

| Epic ID | Epic 명 | 목적 |
| --- | --- | --- |
| EPIC-S2-01 | 실행 루프 정착 | Health/Finance/Learning을 실제 기록 루프로 전환 |
| EPIC-S2-02 | 아키텍처 기준선 수립 | Kickoff 문서 집합과 참조 구조 정의 |
| EPIC-S2-03 | 운영 가시성 강화 | KPI와 Weekly Report 정렬 |
| EPIC-S2-04 | KPI 운영체계 구축 | 핵심 지표 정의 및 리뷰 입력 구조 통일 |
| EPIC-S2-05 | 기술 설계 킥오프 | Executive Summary, Roadmap, Business Model, Tech Architecture 초안 |
| EPIC-S2-06 | 실행 거버넌스 강화 | Decision Log, Issue Log, Evidence 체계 구축 |
| EPIC-S2-07 | TypeScript Product Foundation | workspace, package, 공통 타입 전략 수립 |
| EPIC-S2-08 | API/Application Shell | API 셸과 핵심 도메인 흐름 정의 |
| EPIC-S2-09 | Web Experience Foundation | Web 정보구조와 첫 화면군 설계 |
| EPIC-S2-10 | MVP User Flow Integration | 첫 Web/API 가치 흐름 연결 |
| EPIC-S2-11 | Mobile Capture Strategy | iOS/Android 확장 범위 정의 |
| EPIC-S2-12 | Regression Readiness | 회귀 테스트와 릴리즈 게이트 정의 |

---

## 2. 전체 Story 목록 (요약)

| Story | 요약 | Sprint |
| --- | --- | --- |
| S03-001 | Health 주간 실행 기록 템플릿 추가 | Sprint-03 |
| S03-002 | Finance 월말 리뷰 템플릿 및 첫 리뷰 작성 | Sprint-03 |
| S03-003 | Learning 입력-정리-적용 로그 시작 | Sprint-03 |
| S03-004 | Architecture Index 작성 | Sprint-03 |
| S04-001 | KPI 대시보드 스키마 정의 | Sprint-04 |
| S04-002 | 핵심 Kickoff 문서 4종 초안 작성 | Sprint-04 |
| S04-003 | 도메인/API/DB Story 정의 | Sprint-04 |
| S04-004 | Decision/Issue Log 템플릿 정의 | Sprint-04 |
| S05-001 | TypeScript workspace 경계 설계 | Sprint-05 |
| S05-002 | API 셸 및 핵심 도메인 흐름 정의 | Sprint-05 |
| S05-003 | Web 정보구조 및 첫 3개 화면 정의 | Sprint-05 |
| S05-004 | 초기 테스트 매트릭스 정의 | Sprint-05 |
| S06-001 | MVP 사용자 흐름 최종화 | Sprint-06 |
| S06-002 | 모바일 캡처 전략 정의 | Sprint-06 |
| S06-003 | 회귀 테스트 기준선 정의 | Sprint-06 |
| S06-004 | Season 2 종료 체크리스트 및 PR 규칙 정의 | Sprint-06 |

---

## 3. Sprint별 Story 배치 개요

### Sprint-03
- 목적: 운영 문서를 실행 가능한 루프로 전환
- 핵심 산출물: Health/Finance/Learning 실행 기록, Architecture Index
- 성격: 문서 기반 운영 안정화 + 구조 정렬

### Sprint-04
- 목적: KPI 및 Kickoff 설계 자산 정리
- 핵심 산출물: KPI 스키마, Kickoff 핵심 문서 4종, 도메인/API/DB 초안
- 성격: 구현 착수 전 설계 확정

### Sprint-05
- 목적: TypeScript/Web/API MVP 기반 정렬
- 핵심 산출물: workspace 경계, API 셸, Web IA, 테스트 매트릭스
- 성격: 구현 준비용 기술 설계

### Sprint-06
- 목적: MVP 첫 가치 흐름과 품질 게이트 확정
- 핵심 산출물: 대표 사용자 흐름, 모바일 전략, 회귀 테스트 기준선, 시즌 종료 체크리스트
- 성격: Season 2 closeout + 구현 이행 준비

---

## 4. 브랜치/PR 전략 요약

- Sprint 단위 브랜치 사용:
  - `sprint/03`
  - `sprint/04`
  - `sprint/05`
  - `sprint/06`
- Dev 브랜치는 사용하지 않는다.
- Story 단위 커밋 메시지 규칙:
  - `feat: [Story #] <요약>`
  - `test: [Story #] <요약>`
  - `chore: [Story #] <요약>`
- Sprint 완료 시 `sprint/<번호> -> main` PR 1건 생성
- PR 필수 항목:
  - Sprint Goal 달성 여부
  - Story별 Acceptance Criteria 체크리스트
  - 테스트 및 회귀 결과
  - 다음 Sprint 인계 리스크

---

## 5. TDD 전략 요약

- Season 2는 문서형 TDD에서 구현형 TDD로 넘어가는 전환 구간이다.
- 공통 흐름:
  - **Red**: 누락된 템플릿, 비어 있는 예시 데이터, 연결되지 않은 설계 문서, 테스트 기준 부재
  - **Green**: Story별 Acceptance Criteria 충족, 최소 예시 데이터 확보, 사용자 흐름 연결, 테스트 매트릭스 정의
  - **Refactor**: 용어 통일, 문서 간 중복 제거, 도메인 경계 정리, PR/체크리스트 공통화
- 테스트 우선순위:
  1. 운영 기록이 실제로 남는지
  2. KPI와 리뷰 루프가 연결되는지
  3. Web/API 사용자 흐름이 끊기지 않는지
  4. 모바일 확장 범위가 통제되는지

---

## 6. VSCode 터미널 공개 설정 요약

- 긴 실행 로그와 에이전트 수행 과정을 숨기지 않기 위해 터미널 자동 숨김을 비활성화한다.
- 터미널 탭, 종료 경고, 패널 가시성을 유지해 작업 흔적을 항상 확인할 수 있도록 한다.
- 영구 세션 복원보다는 현재 실행 맥락을 명시적으로 관리하는 방식을 사용한다.
- 이 원칙은 APOS의 운영 철학인 `Evidence First` 와 연결된다.

---

## 7. 팀 에이전트 공개 회의 요약

> 상세 내부 추론 전문 대신, 역할별 결정 로그를 공개 기록으로 남긴다.

- **팀 에이전트**: Season 2를 `운영 루프 정착 → 설계 고정 → TypeScript 준비 → MVP 흐름 확정`의 4스프린트 구조로 정의했다.
- **아키텍트 에이전트**: Architecture Index와 Kickoff 문서 연결이 모든 후속 Story의 기준선이라고 판단했다.
- **Agile/Scrum 에이전트**: 2주 스프린트, Story 4개 내외, 리스크가 큰 설계 Story는 앞 스프린트에 배치했다.
- **백엔드 에이전트**: Sprint-04에서 도메인/API/DB Story를 먼저 고정하고 Sprint-05에서 API 셸로 이어가도록 제안했다.
- **프론트엔드 에이전트**: Sprint-05부터 Web 정보구조와 첫 3화면을 명시해 MVP 시각화를 준비하도록 제안했다.
- **모바일 에이전트**: 모바일은 Sprint-06에서 범위를 정의하고 구현은 후속 시즌으로 넘기는 staged 전략을 제안했다.
- **QA/테스트 에이전트**: Season 2 전 구간에 TDD와 테스트 매트릭스를 삽입해 문서 설계가 실행 검증으로 이어지도록 정리했다.
- **테크 라이터 에이전트**: 모든 Sprint 문서의 구조, 용어, 커밋/PR 규칙을 동일한 형식으로 통일했다.