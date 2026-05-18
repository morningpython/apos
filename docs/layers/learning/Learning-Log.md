# Learning Log

> **목적**: 학습 입력원을 기록하고, 요약하고, 실제 프로젝트에 적용한 사례를 연결한다.  
> **루프**: Input → Summary → Application → Review  
> **연결 문서**: [Learning-Roadmap.md](./Learning-Roadmap.md)  
> **입력 주기**: 학습 완료 즉시 + 금요일 주간 리뷰 시 Application 업데이트

---

## 기록 템플릿

```
### LOG-XXX | YYYY-MM-DD | [제목]

**입력원 유형**: 책 / 강의 / 아티클 / 팟캐스트 / 실험
**출처**: [URL or 제목]
**소요 시간**: X 시간

#### 핵심 요약 (5줄 이내)
1.
2.
3.
4.
5.

#### 실제 적용 사례
- **적용 위치**: 어디에 적용했는지 (파일명, 프로젝트, 결정 사항)
- **적용 내용**: 무엇을 어떻게 바꿨는지
- **결과/효과**: 적용 후 달라진 점

#### 연결 스토리 / 문서
- 관련 Sprint Story:
- 관련 문서:
```

---

## 학습 로그 아카이브

---

### LOG-001 | 2026-05-14 | Atomic Habits — 습관 설계 원칙

**입력원 유형**: 책  
**출처**: *Atomic Habits*, James Clear (한국어판: 아주 작은 습관의 힘)  
**소요 시간**: 4 시간 (핵심 챕터 선독)

#### 핵심 요약

1. 행동의 변화는 정체성의 변화에서 시작된다: "나는 운동하는 사람이다"가 "운동을 해야 한다"보다 강력하다.
2. 습관은 신호(Cue) → 열망(Craving) → 반응(Response) → 보상(Reward) 4단계 루프로 작동한다.
3. 1% 개선의 복리 효과: 매일 1% 나아지면 1년 후 37배 성장 (0.99^365 ≈ 0.03 vs 1.01^365 ≈ 37.78).
4. 환경 설계가 의지력보다 강하다 — 좋은 습관의 마찰을 줄이고, 나쁜 습관의 마찰을 늘린다.
5. 투-분 규칙: 새 습관의 첫 2분만 실행하도록 설계하면 시작 저항이 사라진다.

#### 실제 적용 사례

- **적용 위치**: `docs/layers/health/Health-Plan.md` — 섹션 8 주간 실행 기록 템플릿
- **적용 내용**: 투-분 규칙 원칙으로 기록 테이블의 첫 번째 행(운동 ✓/✗)만 채워도 루프 시작으로 인정하도록 설계. 목표 숫자를 작게(4회) 설정하여 시작 저항 최소화.
- **결과/효과**: S03-001의 주간 기록 표 설계 결정에 직접 반영됨. "측정 가능한 작은 행동" 중심 구조.

#### 연결 스토리 / 문서

- 관련 Sprint Story: S03-001 (Health execution log template)
- 관련 문서: [Health-Plan.md](../health/Health-Plan.md)

---

### LOG-002 | 2026-05-16 | Single-Branch Git Workflow — 1인 개발자 브랜치 전략

**입력원 유형**: 아티클  
**출처**: GitHub Blog — "How to simplify your git branches" + Trunk-Based Development (trunkbaseddevelopment.com)  
**소요 시간**: 1.5 시간

#### 핵심 요약

1. 1인 개발자에게 복잡한 Git Flow (feature/develop/release)는 오버헤드가 목적보다 크다.
2. Trunk-Based Development(TBD)는 `main` 브랜치 하나를 항상 배포 가능한 상태로 유지하는 전략이다.
3. 단기 브랜치(sprint/N)를 수명 최대 2주로 제한하고 PR로 main에 병합하면 충분하다.
4. 기능 플래그(Feature Flag)나 WIP 커밋 없이도 실험적 변경을 안전하게 분리할 수 있다.
5. 오래된 브랜치는 Merge 여부와 관계없이 정기 스캔하여 정리해야 기술 부채가 되지 않는다.

#### 실제 적용 사례

- **적용 위치**: APOS Git 전략 전환 — `feature/sprint-02/*` 3개 브랜치 정리 (`docs/reports/Branch-Audit-2026-05-17.md`)
- **적용 내용**: Sprint-02 완료 후 모든 feature 브랜치를 Audit → Already Applied 확인 → 삭제. `sprint/N` 단기 브랜치 + `main` 단일 전략으로 전환.
- **결과/효과**: 브랜치 목록에서 3개 제거, 원격 저장소 정리, 이후 Sprint-03부터 `sprint/03` 단일 브랜치 운영 시작.

#### 연결 스토리 / 문서

- 관련 Sprint Story: S03-004 (Architecture Index — Git 섹션 참조)
- 관련 문서: [Branch-Audit-2026-05-17.md](../../reports/Branch-Audit-2026-05-17.md), [Sprint-03.md](../../sprint_paln_s1s2/Sprint-03.md)

---

## KPI

| 지표 | 이번 달 | 목표 | 달성 여부 |
| --- | --- | --- | --- |
| 학습 입력원 기록 건수 | 2 | 2+ | ✅ |
| 실제 적용 사례 연결 건수 | 2 | 1+ | ✅ |
| 요약 완료율 | 100% | 100% | ✅ |
