# Feature Backlog - 2026-05-16

> 목적: Sprint-01 감사 결과를 반영한 신규/이월 Backlog  
> 규칙: 기존 `docs/boards/Project-Kanban-Board.md`의 Backlog는 유지하고, 본 문서는 별도 추가 Backlog로 관리한다.

---

## Backlog Summary

| ID | 유형 | 제목 | 우선순위 | 포인트 | 상태 |
|----|------|------|---------|--------|------|
| FB-011 | Carry-over | Vision 문서 실체화 | Critical | 3 | Ready |
| FB-012 | Carry-over | 핵심 가치 및 정체성 맵 완성 | Critical | 2 | Ready |
| FB-013 | Carry-over | Life-OS 루틴 실행 규칙 구체화 | High | 3 | Ready |
| FB-014 | Carry-over | Career Roadmap As-Is/To-Be 작성 | High | 3 | Ready |
| FB-015 | New | Git/README/Runner Logs 운영 기반 구축 | High | 5 | Ready |
| FB-016 | New | Architecture Index 및 14개 문서 계획 수립 | Medium | 5 | Ready |
| FB-017 | New | Health/Finance/Learning layer 초안 생성 | Medium | 5 | Icebox |
| FB-018 | New | KPI/Weekly Report 운영 루프 시작 | Medium | 3 | Ready |

---

## 상세 항목

### FB-011 - Vision 문서 실체화

**As a** APOS 운영자  
**I want** `Vision.md`의 10년/5년/1년 비전과 우선순위를 실제 내용으로 작성하고  
**So that** 전체 시스템의 방향성과 backlog 우선순위가 고정되도록 한다.

**Acceptance Criteria**

- 10년/5년/1년 비전 섹션이 모두 채워진다.
- 핵심 가치 최소 5개가 정의된다.
- 우선순위 Top 10이 작성된다.

### FB-012 - 핵심 가치 및 정체성 맵 완성

**As a** APOS 운영자  
**I want** 정체성 맵과 세상에 주는 가치를 명시하고  
**So that** 의사결정 기준이 문서로 고정되게 한다.

**Acceptance Criteria**

- 핵심 역할, 강점, 개선점, 성향이 작성된다.
- 가치 문장이 최소 1개 작성된다.

### FB-013 - Life-OS 루틴 실행 규칙 구체화

**As a** APOS 운영자  
**I want** 모닝/이브닝 루틴 시간표와 주간 리뷰 리듬을 구체화하고  
**So that** Sprint 운영을 실제 일상 루프에 연결한다.

**Acceptance Criteria**

- 모닝/이브닝 루틴에 실제 시간이 기입된다.
- 주간 리뷰 규칙과 기록 주기가 정의된다.
- 최소 1회의 실행 기록 방식이 정의된다.

### FB-014 - Career Roadmap As-Is/To-Be 작성

**As a** APOS 운영자  
**I want** 커리어 현재 위치와 단기 목표를 문서화하고  
**So that** 이후 Sprint backlog가 경력 목표에 정렬되도록 한다.

**Acceptance Criteria**

- As-Is 표가 모두 채워진다.
- 1년 목표 3개 이상이 작성된다.
- 스킬 로드맵의 현재/목표가 각각 최소 3개씩 채워진다.

### FB-015 - Git/README/Runner Logs 운영 기반 구축

**As a** APOS 운영자  
**I want** 저장소 추적성과 실행 로그 규칙을 도입하고  
**So that** 향후 감사 시 실제 진행률을 증거로 설명할 수 있다.

**Acceptance Criteria**

- Git 저장소가 초기화된다.
- 루트 `README.md`가 생성된다.
- `runner/logs/` 경로와 로그 규칙이 정의된다.

### FB-016 - Architecture Index 및 14개 문서 계획 수립

**As a** Chief Architect  
**I want** 필요한 14개 Architecture 문서의 목록과 목차를 정의하고  
**So that** 구현 상태 감사 기준을 명확히 한다.

**Acceptance Criteria**

- Architecture Index 문서가 생성된다.
- 14개 문서명과 목적이 표로 정리된다.

### FB-018 - KPI/Weekly Report 운영 루프 시작

**As a** Product Manager  
**I want** 주간 KPI 리포트 작성 루프를 시작하고  
**So that** Sprint 진행률과 습관 실행률을 정량 추적한다.

**Acceptance Criteria**

- 첫 번째 Weekly Report 템플릿 복제본이 생성된다.
- 측정할 KPI 3개 이상이 확정된다.
