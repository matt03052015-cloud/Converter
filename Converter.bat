::[Bat To Exe Converter]
::
::YAwzoRdxOk+EWAnk
::fBw5plQjdG8=
::YAwzuBVtJxjWCl3EqQJgSA==
::ZR4luwNxJguZRRnk
::Yhs/ulQjdF+5
::cxAkpRVqdFKZSDk=
::cBs/ulQjdF+5
::ZR41oxFsdFKZSDk=
::eBoioBt6dFKZSDk=
::cRo6pxp7LAbNWATEpCI=
::egkzugNsPRvcWATEpCI=
::dAsiuh18IRvcCxnZtBJQ
::cRYluBh/LU+EWAnk
::YxY4rhs+aU+JeA==
::cxY6rQJ7JhzQF1fEqQJQ
::ZQ05rAF9IBncCkqN+0xwdVs0
::ZQ05rAF9IAHYFVzEqQJQ
::eg0/rx1wNQPfEVWB+kM9LVsJDGQ=
::fBEirQZwNQPfEVWB+kM9LVsJDGQ=
::cRolqwZ3JBvQF1fEqQJQ
::dhA7uBVwLU+EWDk=
::YQ03rBFzNR3SWATElA==
::dhAmsQZ3MwfNWATElA==
::ZQ0/vhVqMQ3MEVWAtB9wSA==
::Zg8zqx1/OA3MEVWAtB9wSA==
::dhA7pRFwIByZRRnk
::Zh4grVQjdCuDJFqL+VIlPB5GcCCNK2W2CbQY+9TY4OSRp18JUfBxfZfeug==
::YB416Ek+ZW8=
::
::
::978f952a14a936cc963da21a135fa983
@echo off
REM -----------------------------
REM Automatic Python to EXE Converter (Batch)
REM -----------------------------

REM Safe working folders
set DESKTOP=%USERPROFILE%\Desktop
set WORKDIR=%DESKTOP%\PyConverter
set OUTDIR=%WORKDIR%\Output

mkdir "%WORKDIR%" 2>nul
mkdir "%OUTDIR%" 2>nul

REM Ask user for Python file
set /p PYFILE=Enter full path to Python file: 

REM Check if file exists
if not exist "%PYFILE%" (
    echo File not found!
    pause
    exit /b
)

REM Check if file is in System32
echo %PYFILE% | findstr /I "C:\Windows\System32" >nul
if %errorlevel%==0 (
    echo Cannot convert files in System32!
    pause
    exit /b
)

REM Install PyInstaller if needed
python -m pip show pyinstaller >nul 2>&1
if %errorlevel% neq 0 (
    echo Installing PyInstaller...
    python -m pip install pyinstaller
)

REM Convert to EXE
python -m PyInstaller --onefile --noconsole --distpath "%OUTDIR%" "%PYFILE%"

REM Open output folder
explorer "%OUTDIR%"

echo Conversion finished!
pause