# FormatForge-Template

A lightweight Atticus-style formatting template for authors.
Built to pair with the Writer-Template for full book creation workflow.

## 📂 Structure

- **/Manuscript** → Final draft chapters (Markdown files).
- **/Frontmatter** → Title page, copyright, dedication, etc.
- **/Backmatter** → Acknowledgements, about the author, notes.
- **book.yaml** → Book metadata (title, author, ISBN, trim size).
- **theme.css** → EPUB styling (fonts, drop caps, margins).
- **template.tex** → LaTeX template for print PDFs (trim size, font, layout).
- **MakeBook.bat / MakeBook.sh** → One-click export scripts.
- **/Output** → Where your finished EPUB, PDF, DOCX files land.

## 🚀 Usage

1. Write in the **Writer-Template** vault (brainstorm → draft → edit).
2. Copy the *final manuscript* into `/Manuscript` here.
3. Update `book.yaml` with metadata (title, ISBN, author, trim size).
4. Run `MakeBook.bat` (Windows) or `MakeBook.sh` (Mac/Linux).
5. Your **EPUB, PDF, DOCX** will appear in `/Output`.

## ✨ Dependencies

- [Pandoc](https://pandoc.org/installing.html)
- [XeLaTeX or TeX Live](https://tug.org/texlive/) (for print PDF builds)

## 💡 Notes

- This repo is **formatting only**. Drafting and revisions live in the Writer-Template.
- You can customize `theme.css` and `template.tex` to create your own house styles.
