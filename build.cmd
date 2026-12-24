@echo off
setlocal
cd /d "%~dp0"
set "LC_ALL=C"
latexmk -xelatex -halt-on-error -file-line-error -interaction=nonstopmode main.tex
if errorlevel 1 (
  echo Build failed. Review build\main.log for the first error.
  if not defined CI pause
  exit /b 1
)
echo Built "%CD%\main.pdf"
endlocal
