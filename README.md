# APOS

APOS는 ALAN Personal Operating System의 약자로, 개인의 비전, 운영 루틴, 커리어, 스프린트, 리뷰를 Markdown 문서와 프롬프트로 관리하는 문서형 운영체계 저장소입니다.

## 현재 상태

- 구조 설계: 완료
- 핵심 문서 실체화: 진행 중
- Sprint 기준: 현재 Sprint-02 준비 완료
- 최신 감사: `docs/reports/Project-Audit-2026-05-16.md`

## 시작 순서

1. `docs/life-core/Vision.md`를 읽고 방향성을 점검합니다.
2. `docs/layers/productivity/Life-OS.md`로 주간 운영 리듬을 확인합니다.
3. `docs/layers/career/Career-Roadmap.md`로 커리어 목표를 연결합니다.
4. `docs/Sprint-Plan/Sprint-02.md`를 기준으로 이번 Sprint 작업을 진행합니다.
5. 작업 후 `docs/boards/Project-Kanban-Board.md`, `docs/meetings/Agent-Meeting-Log.md`, `runner/logs/`를 업데이트합니다.

## 주요 경로

- 개요: `docs/APOS-Overview.md`
- 비전: `docs/life-core/Vision.md`
- 운영체계: `docs/layers/productivity/Life-OS.md`
- 커리어: `docs/layers/career/Career-Roadmap.md`
- 백로그: `docs/backlog/Feature-Backlog-2026-05-16.md`
- 스프린트: `docs/Sprint-Plan/`
- 감사 리포트: `docs/reports/Project-Audit-2026-05-16.md`
- 실행 로그: `runner/logs/`

## Git 운영 규칙

- 브랜치 전략: Sprint 문서에 정의된 Story 단위 브랜치 사용
- 커밋 메시지: `[APOS] feat|update|chore|review: 설명`
- 민감 정보는 Markdown 본문이 아니라 별도 비공개 문서 또는 외부 안전한 저장소에 보관

## 로그 규칙

- Runner 실행 시 `runner/logs/runner-YYYY-MM-DD.log`에 실행 흔적을 남깁니다.
- 수동 작업 후에도 중요한 변경은 같은 날짜 로그 또는 회의록에 남깁니다.
- 감사 시점에는 로그, Sprint 문서, 보드, 회의록, Git 이력을 함께 검토합니다.
