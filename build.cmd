@echo off
setlocal
cd /d "%~dp0"

where xelatex >nul 2>&1
if errorlevel 1 (
  echo ERROR: XeLaTeX was not found. Install MiKTeX or TeX Live and ensure xelatex is on PATH.
  exit /b 1
)

if not exist "build" mkdir "build"

xelatex -interaction=nonstopmode -halt-on-error -file-line-error -output-directory=build engineering_resume_template.tex
if errorlevel 1 (
  echo.
  echo ERROR: The build failed. Check build\engineering_resume_template.log and confirm that Source Sans 3, Roboto and the required LaTeX packages are installed.
  exit /b 1
)

if not exist "build\engineering_resume_template.pdf" (
  echo ERROR: XeLaTeX finished without producing the expected PDF.
  exit /b 1
)

echo.
echo Built build\engineering_resume_template.pdf
endlocal
