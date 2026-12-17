#!/bin/bash
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"

pandoc -f "gfm+hard_line_breaks" gabinete-atx.md --pdf-engine=xelatex -o gabinete-atx.html

chromium --headless --print-to-pdf="gabinete-atx.pdf" "file:///$SCRIPT_DIR/gabinete-atx.html"