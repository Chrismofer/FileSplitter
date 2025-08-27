REM Odds & Evens File Splitter by Chrismofer

@echo off
color 06
setlocal enabledelayedexpansion

REM Store this script’s filename
set "scriptName=%~nx0"

REM Create output folders if they don't exist
if not exist "odd"  mkdir "odd"
if not exist "even" mkdir "even"

set count=0

for %%F in (*.*) do (
    REM If the file is this script itself, skip it.
    if /I "%%~nxF" neq "%scriptName%" (
        set /a count+=1
        set /a mod=!count! %% 2

        if !mod! equ 1 (
            move "%%F" "odd\"
        ) else (
            move "%%F" "even\"
        )
    )
)

echo Done! Files have been split into 'odd' and 'even' folders. You may close this window.
pause