@echo off
chcp 65001 >nul
echo ============================================
echo   APOS - ALAN Personal Operating System
echo   Runner v1.0
echo ============================================
echo.

:: 현재 디렉토리를 스크립트 위치의 상위로 설정 (apos 루트)
cd /d "%~dp0\.."

set "LOG_DIR=runner\logs"
if not exist "%LOG_DIR%" mkdir "%LOG_DIR%"
for /f %%i in ('powershell -NoProfile -Command "Get-Date -Format yyyy-MM-dd"') do set "LOG_STAMP=%%i"
set "LOG_FILE=%LOG_DIR%\runner-%LOG_STAMP%.log"

call :log_event "Runner started"

echo [1] 시스템 상태 확인
echo [2] 문서 목록 조회
echo [3] Git 상태 확인
echo [4] 새 Sprint 생성
echo [5] Kanban 보드 열기
echo [6] Meeting Log 열기
echo [7] 전체 문서 Git 커밋
echo [8] 종료
echo.

set /p choice="선택하세요 (1-8): "

if "%choice%"=="1" goto status
if "%choice%"=="2" goto docs
if "%choice%"=="3" goto git_status
if "%choice%"=="4" goto new_sprint
if "%choice%"=="5" goto kanban
if "%choice%"=="6" goto meeting
if "%choice%"=="7" goto commit
if "%choice%"=="8" goto exit

call :log_event "Invalid menu selection: %choice%"
echo 잘못된 선택입니다.
goto exit

:status
call :log_event "View system status"
echo.
echo === APOS 시스템 상태 ===
echo.
echo [폴더 구조]
dir /s /b docs\*.md 2>nul
echo.
echo [프롬프트 모듈]
dir /s /b prompts\*.md 2>nul
echo.
pause
goto :eof

:docs
call :log_event "View document list"
echo.
echo === APOS 문서 목록 ===
echo.
echo -- Life Core --
dir /b docs\life-core\*.md 2>nul
echo.
echo -- Layers --
dir /s /b docs\layers\*.md 2>nul
echo.
echo -- Boards --
dir /b docs\boards\*.md 2>nul
echo.
echo -- Sprint Plans --
dir /b docs\Sprint-Plan\*.md 2>nul
echo.
echo -- Meetings --
dir /b docs\meetings\*.md 2>nul
echo.
echo -- Governance --
dir /b docs\governance\*.md 2>nul
echo.
pause
goto :eof

:git_status
call :log_event "Check git status"
echo.
echo === Git 상태 ===
echo.
git status
echo.
pause
goto :eof

:new_sprint
call :log_event "Prepare new sprint"
echo.
set /p sprint_num="새 Sprint 번호를 입력하세요 (예: 02): "
set sprint_file=docs\Sprint-Plan\Sprint-%sprint_num%.md
call :log_event "Requested sprint file: %sprint_file%"
echo.
echo Sprint 파일 생성: %sprint_file%
echo (프롬프트 모듈 Sprint-Planner.prompt.md를 참고하여 AI에게 생성을 요청하세요)
echo.
pause
goto :eof

:kanban
call :log_event "Open kanban board"
echo.
echo === Kanban 보드 열기 ===
start "" "docs\boards\Project-Kanban-Board.md"
goto :eof

:meeting
call :log_event "Open meeting log"
echo.
echo === Meeting Log 열기 ===
start "" "docs\meetings\Agent-Meeting-Log.md"
goto :eof

:commit
call :log_event "Start git commit"
echo.
set /p msg="커밋 메시지를 입력하세요 (예: [APOS] update: Vision 수정): "
call :log_event "Commit message entered: %msg%"
git add .
git commit -m "%msg%"
echo.
echo 커밋 완료!
echo.
pause
goto :eof

:exit
call :log_event "Runner exit"
echo.
echo APOS Runner를 종료합니다.
exit /b 0

:log_event
>> "%LOG_FILE%" echo [%date% %time%] %~1
goto :eof
