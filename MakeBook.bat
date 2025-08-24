@echo off
setlocal enabledelayedexpansion
cd %~dp0

if not exist Output mkdir Output

set LOGFILE=Output\build.log
echo ==================================================== > "%LOGFILE%"
echo   FormatForge Book Builder Log (Windows, 6x9 Modern) >> "%LOGFILE%"
echo   %date% %time% >> "%LOGFILE%"
echo ==================================================== >> "%LOGFILE%"

echo ====================================================
echo   FormatForge Book Builder (Windows, 6x9 Modern)
echo ====================================================

REM --- Check Pandoc ---
set "PANDOC=pandoc"
where %PANDOC% >nul 2>nul
if %ERRORLEVEL% neq 0 (
    set "PANDOC=C:\Program Files\Pandoc\pandoc.exe"
    if not exist "%PANDOC%" (
        echo ERROR: Pandoc not found.
        echo Install from: https://pandoc.org/installing.html >> "%LOGFILE%"
        pause
        exit /b 1
    )
)

REM --- Check XeLaTeX ---
set "PDFENGINE="
where xelatex >nul 2>nul && set "PDFENGINE=xelatex"

if not defined PDFENGINE (
    echo XeLaTeX not found. PDF build will be skipped.
    echo XeLaTeX not found. >> "%LOGFILE%"
) else (
    echo Using XeLaTeX: %PDFENGINE%
    echo Using XeLaTeX: %PDFENGINE% >> "%LOGFILE%"
)

echo Using Pandoc: %PANDOC%
echo Using Pandoc: %PANDOC% >> "%LOGFILE%"
echo Building book from numbered files...
echo Building book from numbered files... >> "%LOGFILE%"

REM --- Gather all markdown files in order ---
set FILES=
for %%f in (01_Frontmatter\*.md 02_Manuscript\*.md 03_Backmatter\*.md) do (
    echo Found: %%f
    call set FILES=%%FILES%% "%%f"
)

echo Files to process: %FILES%
echo Files to process: %FILES% >> "%LOGFILE%"

REM --- Build EPUB ---
if defined FILES (
    call "%PANDOC%" %FILES% --metadata-file=book.yaml --output=Output\Book.epub --css=theme.css --toc >> "%LOGFILE%" 2>&1
)

REM --- Build PDF ---
if defined PDFENGINE (
    if defined FILES (
        call "%PANDOC%" %FILES% --metadata-file=book.yaml --output=Output\Book.pdf --template=template.tex --pdf-engine=xelatex --toc >> "%LOGFILE%" 2>&1
    )
)

REM --- Build DOCX with reference styles ---
if defined FILES (
    call "%PANDOC%" %FILES% --metadata-file=book.yaml --output=Output\Book.docx --reference-doc=reference.docx --toc >> "%LOGFILE%" 2>&1
)

echo.
echo Build complete! Files are in /Output
echo Build complete! Files are in /Output >> "%LOGFILE%"
pause
