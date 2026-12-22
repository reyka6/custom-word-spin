# custom-word-spin

> 공통 규칙은 dev 루트의 `../../AGENTS.md`를 먼저 따른다. 사용법은 `README.md`.

## 한 줄 설명
Claude Code 스피너 문구를 테마 팩으로 바꾸는 CLI (bash + jq). **공개 저장소** (reyka6/custom-word-spin).

## 구조
| 경로 | 역할 |
|---|---|
| `bin/custom-word-spin` | CLI 본체 (bash) |
| `themes/` | 테마 팩 JSON |
| `tests/smoke.sh` | 설치·고르기·되돌리기 회귀 시험 |

## 명령
`just list` / `just verify` (모든 테마 JSON 유효성) / `just test` (가짜 HOME에서 설치 시험, jq 필요)

## 주의
- bash 스크립트라 Windows에서는 Git Bash 또는 WSL 필요.
