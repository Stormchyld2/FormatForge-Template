#!/bin/bash
cd "$(dirname "$0")" || exit

mkdir -p Output
LOGFILE="Output/build.log"

echo "====================================================" > "$LOGFILE"
echo "  FormatForge Book Builder Log (Linux/macOS, 6x9)" >> "$LOGFILE"
date >> "$LOGFILE"
echo "====================================================" >> "$LOGFILE"

# --- Find pandoc ---
if command -v pandoc &> /dev/null; then
    PANDOC="pandoc"
elif [ -x "/usr/local/bin/pandoc" ]; then
    PANDOC="/usr/local/bin/pandoc"
elif [ -x "/opt/pandoc/pandoc" ]; then
    PANDOC="/opt/pandoc/pandoc"
else
    echo "❌ Pandoc not found. 👉 Install from: https://pandoc.org/installing.html"
    echo "❌ Pandoc not found." >> "$LOGFILE"
    exit 1
fi

# --- Find xelatex ---
if command -v xelatex &> /dev/null; then
    PDFENGINE="xelatex"
elif [ -x "/usr/local/texlive/bin/xelatex" ]; then
    PDFENGINE="/usr/local/texlive/bin/xelatex"
else
    echo "⚠️ XeLaTeX not found. PDF build will be skipped."
    echo "⚠️ XeLaTeX not found." >> "$LOGFILE"
    PDFENGINE=""
fi

echo "📚 Using Pandoc at: $PANDOC"
echo "📚 Using Pandoc at: $PANDOC" >> "$LOGFILE"
[ -n "$PDFENGINE" ] && echo "🖨️ Using XeLaTeX: $PDFENGINE" && echo "🖨️ Using XeLaTeX: $PDFENGINE" >> "$LOGFILE"

echo "📖 Building book from numbered files..."
echo "📖 Building book from numbered files..." >> "$LOGFILE"

# Gather all markdown files
FILES=$(ls 01_Frontmatter/*.md 02_Manuscript/*.md 03_Backmatter/*.md 2>/dev/null)

echo "Files to process: $FILES"
echo "Files to process: $FILES" >> "$LOGFILE"

# --- Build EPUB ---
if [ -n "$FILES" ]; then
    "$PANDOC" "$FILES" \
      --metadata-file=book.yaml \
      --output=Output/Book.epub \
      --css=theme.css \
      --toc >> "$LOGFILE" 2>&1
fi

# --- Build PDF ---
if [ -n "$PDFENGINE" ] && [ -n "$FILES" ]; then
    "$PANDOC" "$FILES" \
      --metadata-file=book.yaml \
      --output=Output/Book.pdf \
      --template=template.tex \
      --pdf-engine=$PDFENGINE \
      --toc >> "$LOGFILE" 2>&1
fi

# --- Build DOCX with reference styles ---
if [ -n "$FILES" ]; then
    "$PANDOC" "$FILES" \
      --metadata-file=book.yaml \
      --output=Output/Book.docx \
      --reference-doc=reference.docx \
      --toc >> "$LOGFILE" 2>&1
fi

echo "Build complete! Files are in /Output"
echo "Build complete! Files are in /Output" >> "$LOGFILE"
