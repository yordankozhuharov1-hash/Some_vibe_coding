@echo off
setlocal enabledelayedexpansion

:: Вземаме днешна дата (формат YYYY-MM-DD)
for /f "tokens=2 delims==" %%I in ('wmic os get localdatetime /value') do set dt=%%I
set date=%dt:~0,4%-%dt:~4,2%-%dt:~6,2%

:: Desktop path
set desktop=%USERPROFILE%\Desktop
set folder=%desktop%\Report
set newfolder=Report_%date%

:: Проверка дали папката съществува
if not exist "%folder%" (
    echo Folder Report not found on Desktop!
    pause
    exit /b
)

:: Преименуване на файловете
for %%F in ("%folder%\*") do (
    if not "%%~aF"=="d" (
        set name=%%~nF
        set ext=%%~xF
        ren "%%F" "%%~nF_%date%%%~xF"
    )
)

:: Преименуване на папката
ren "%folder%" "%newfolder%"

echo Done! Files and folder renamed with date %date%
pause