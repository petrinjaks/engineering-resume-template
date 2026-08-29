#!/usr/bin/env sh
set -eu

cd "$(dirname "$0")"

if ! command -v xelatex >/dev/null 2>&1; then
  echo "ERROR: XeLaTeX was not found. Install MiKTeX or TeX Live and ensure xelatex is on PATH." >&2
  exit 1
fi

mkdir -p build

if ! xelatex -interaction=nonstopmode -halt-on-error -file-line-error -output-directory=build engineering_resume_template.tex; then
  echo "ERROR: The build failed. Check build/engineering_resume_template.log and confirm that Source Sans 3, Roboto and the required LaTeX packages are installed." >&2
  exit 1
fi

if [ ! -f build/engineering_resume_template.pdf ]; then
  echo "ERROR: XeLaTeX finished without producing the expected PDF." >&2
  exit 1
fi

echo "Built build/engineering_resume_template.pdf"
