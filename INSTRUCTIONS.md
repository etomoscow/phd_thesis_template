# PhD Thesis Template - Comprehensive Guide

This guide provides detailed instructions for setting up, editing, and compiling the PhD thesis template.

## Table of Contents

1. [System Requirements](#system-requirements)
2. [Installation](#installation)
3. [Quick Start](#quick-start)
4. [Project Structure](#project-structure)
5. [Editing the Template](#editing-the-template)
6. [Compilation](#compilation)
7. [Troubleshooting](#troubleshooting)
8. [Advanced Configuration](#advanced-configuration)
9. [Tips and Best Practices](#tips-and-best-practices)

---

## System Requirements

### Required Software

- **TeX Live** (2020 or later) OR **MiKTeX** (complete installation)
  - Download from: https://www.tug.org/texlive/ or https://miktex.org/

- **XeLaTeX** compiler (included with TeX Live/MiKTeX)

- **Biber** (for bibliography processing)
  - **macOS**: `brew install biber`
  - **Linux**: `sudo apt-get install biber` or similar
  - **Windows**: Included with MiKTeX

### Optional but Recommended

- **LaTeX editor** (choose one):
  - **VS Code** with LaTeX Workshop extension
  - **TeXShop** (macOS)
  - **TeXStudio** (cross-platform)
  - **Overleaf** (online, but requires manual configuration)

- **Git** (for version control)

---

## Installation

### Option 1: Clone or Copy the Template

```bash
# Copy the template to your working directory
cp -r /path/to/phd-thesis-template ~/my-thesis/
cd ~/my-thesis
```

### Option 2: Start Fresh

If you want to start from the template files, simply copy the entire `phd-thesis-template` folder to a new location and rename it.

---

## Quick Start

### Step 1: Edit Your Information

Open `common/data.tex` and fill in your personal details:

```latex
% Author Information
\newcommand{\thesisAuthorLastName}{YourLastName}
\newcommand{\thesisAuthorOtherNames}{First Middlename}
\newcommand{\thesisAuthorLastNameEn}{YourLastNameEn}
\newcommand{\thesisAuthorOtherNamesEn}{First MiddlenameEn}

% Thesis Title
\newcommand{\thesisTitle}{Название диссертации}
\newcommand{\thesisTitleEn}{Thesis Title in English}

% Specialty
\newcommand{\thesisSpecialtyNumber}{XX.XX.XX}
\newcommand{\thesisSpecialtyTitle}{Название специальности}

% ... continue with other fields
```

### Step 2: Write Your Content

Edit the chapter files in the `chapters/` directory:
- `01_introduction.tex` - Introduction
- `02_literature_review.tex` - Literature Review
- `03_methodology.tex` - Methodology
- `04_experiments.tex` - Experiments
- `05_results.tex` - Results

### Step 3: Add References

Add your bibliography entries to:
- `biblio/external.bib` - Works by other authors
- `biblio/author.bib` - Your own publications

### Step 4: Compile

```bash
# Compile dissertation
make dissertation

# OR compile synopsis
make synopsis

# OR compile both
make all
```

---

## Project Structure

```
phd-thesis-template/
├── common/                  # Shared configuration
│   ├── data.tex            # YOUR PERSONAL INFO (edit this!)
│   ├── setup.tex           # Template settings
│   ├── packages.tex        # LaTeX packages
│   ├── styles.tex          # Russian styles
│   ├── styles_en.tex       # English styles
│   └── fonts.tex           # Font configuration
│
├── Dissertation/            # Dissertation-specific files
│   ├── title.tex           # Russian title page
│   ├── title_en.tex        # English title page
│   ├── abstract.tex        # Russian abstract
│   ├── abstract_en.tex     # English abstract
│   ├── setup.tex           # Dissertation settings
│   └── ...
│
├── Synopsis/               # Synopsis-specific files
│   ├── title.tex           # Title page
│   ├── title_en.tex        # English title page
│   ├── synopsis_content.tex # Main content
│   └── ...
│
├── chapters/               # YOUR CONTENT
│   ├── 01_introduction.tex
│   ├── 02_literature_review.tex
│   ├── 03_methodology.tex
│   ├── 04_experiments.tex
│   └── 05_results.tex
│
├── appendices/             # Appendices
│   ├── appendix_a.tex
│   └── appendix_b.tex
│
├── biblio/                 # Bibliography
│   ├── external.bib        # External references
│   ├── author.bib          # Your publications
│   └── author_synopsis.bib # Publications for synopsis
│
├── figures/                # Place your figures here
├── images/                 # Place your images here
│
├── dissertation.tex        # Main dissertation file
├── synopsis.tex            # Main synopsis file
├── latexmkrc              # Compilation settings
├── Makefile               # Build automation
├── build.sh               # Quick build script
└── README.md              # This file
```

---

## Editing the Template

### Adding a New Chapter

1. Create a new file in `chapters/`:
   ```bash
   touch chapters/06_discussion.tex
   ```

2. Add the chapter content:
   ```latex
   \chapter{Discussion}

   Your content here...
   ```

3. Include it in `dissertation.tex`:
   ```latex
   \include{chapters/06_discussion}
   ```

### Adding Bibliography Entries

Use BibTeX format in the `.bib` files:

```bibtex
@article{key2024,
  author  = {Smith, John and Doe, Jane},
  title   = {Article Title},
  journal = {Journal Name},
  volume  = {10},
  number  = {2},
  pages   = {123--145},
  year    = {2024},
  doi     = {10.1000/xyz123}
}
```

Cite in your LaTeX files:
```latex
As shown by Smith~\cite{key2024}, the results indicate...
```

### Adding Figures

1. Place your figure files in `figures/` directory

2. Reference them in your LaTeX:
   ```latex
   \begin{figure}[htbp]
       \centering
       \includegraphics[width=0.8\textwidth]{figures/myfigure.pdf}
       \caption{Figure caption}
       \label{fig:myfigure}
   \end{figure}
   ```

3. Reference the figure:
   ```latex
   As shown in Figure~\ref{fig:myfigure}...
   ```

### Adding Tables

```latex
\begin{table}[htbp]
    \centering
    \caption{Table caption}
    \label{tab:mytable}
    \begin{tabular}{lcc}
        \toprule
        Header 1 & Header 2 & Header 3 \\
        \midrule
        Data 1   & 10.5      & 20.3      \\
        Data 2   & 15.2      & 25.1      \\
        \bottomrule
    \end{tabular}
\end{table}
```

### Adding Equations

```latex
% Unnumbered equation
\begin{equation*}
    E = mc^2
\end{equation*}

% Numbered equation
\begin{equation}
    \label{eq:important}
    \int_{-\infty}^{\infty} e^{-x^2} dx = \sqrt{\pi}
\end{equation}

% Referenced: Equation~\ref{eq:important}
```

### Adding Algorithms

```latex
\begin{algorithm}
\caption{Your Algorithm}
\begin{algorithmic}[1]
\State Initialize parameters
\While{condition}
    \State Process data
    \If{special case}
        \State Handle differently
    \EndIf
\EndWhile
\State \Return result
\end{algorithmic}
\end{algorithm}
```

---

## Compilation

### Using Make (Recommended)

```bash
# Build dissertation only
make dissertation

# Build synopsis only
make synopsis

# Build both
make all

# Build drafts (with watermark)
make dissertation-draft
make synopsis-draft

# Clean temporary files
make clean

# Full clean (including PDFs)
make distclean

# Clean specific target
make clean-target TARGET=dissertation
```

### Using the Build Script

```bash
# Make the script executable (first time only)
chmod +x build.sh

# Build dissertation
./build.sh dissertation

# Build synopsis
./build.sh synopsis

# Build both
./build.sh all

# Clean
./build.sh clean

# Show help
./build.sh help
```

### Using latexmk Directly

```bash
# Compile dissertation
latexmk -norc -r latexmkrc -xelatex -jobname=dissertation dissertation.tex

# Compile synopsis
latexmk -norc -r latexmkrc -xelatex -jobname=synopsis synopsis.tex

# Clean
latexmk -norc -r latexmkrc -c
```

### Manual Compilation (Last Resort)

```bash
# Compile dissertation
xelatex dissertation.tex
biber dissertation
xelatex dissertation.tex
xelatex dissertation.tex
xdvipdfmx -o dissertation.pdf dissertation.xdv

# Compile synopsis
xelatex synopsis.tex
biber synopsis
xelatex synopsis.tex
xelatex synopsis.tex
xdvipdfmx -o synopsis.pdf synopsis.xdv
```

---

## Troubleshooting

### Common Issues and Solutions

#### Issue: `File 'common/styles_en.tex' not found`

**Solution**: The template requires `styles_en.tex` for English mode. Make sure it exists:
```bash
ls common/styles_en.tex
```

If missing, copy it from the original or set `englishthesis` to 0 in `common/setup.tex`.

#### Issue: Bibliography not appearing

**Solutions**:
1. Make sure biber is installed:
   ```bash
   which biber
   ```

2. Check that `bibliosel` is set to 1 in `common/setup.tex`

3. Run compilation multiple times (LaTeX → Biber → LaTeX → LaTeX)

4. Check that `.bib` files are properly formatted

#### Issue: Font errors

**Solutions**:
1. Check font family setting in `common/setup.tex`:
   - 0 = CMU (Computer Modern Unicode)
   - 1 = MS fonts (Times New Roman, Arial)
   - 2 = Liberation fonts

2. Make sure fonts are installed on your system

#### Issue: Undefined references

**Solutions**:
1. Run compilation twice - references resolve on second pass
2. Check that labels are unique
3. Use `\label{}` after `\caption{}` or `\section{}`

#### Issue: Compilation is slow

**Solutions**:
1. Use `latexmk` instead of manual compilation
2. Disable draft mode in `common/setup.tex`
3. Reduce number of passes with `-norc` flag

#### Issue: PDF has wrong margins

**Solution**: Check geometry settings in `Dissertation/setup.tex`:
```latex
\geometry{a4paper, top=2cm, bottom=2cm, left=2.5cm, right=1cm}
```

#### Issue: Cyrillic text displays incorrectly

**Solutions**:
1. Make sure files are saved in UTF-8 encoding
2. Use XeLaTeX or LuaLaTeX (not pdflatex)
3. Check font settings in `common/fonts.tex`

#### Issue: "biber: ERROR - Cannot find 'biber'"

**Solution**: Install biber:
```bash
# macOS
brew install biber

# Ubuntu/Debian
sudo apt-get install biber

# Windows (MiKTeX)
# Use MiKTeX Package Manager to install biber
```

---

## Advanced Configuration

### Changing Document Language

Edit `common/setup.tex`:
```latex
% For Russian thesis
\setcounter{englishthesis}{0}

% For English thesis
\setcounter{englishthesis}{1}
```

### Changing Font Family

Edit `common/setup.tex`:
```latex
% CMU fonts (fallback)
\setcounter{fontfamily}{0}

% MS fonts
\setcounter{fontfamily}{1}

% Liberation fonts
\setcounter{fontfamily}{2}
```

### Enabling Draft Mode

Edit `common/setup.tex`:
```latex
\setcounter{draft}{1}  % Adds "DRAFT" watermark
```

Or via environment variable:
```bash
export DRAFTON=1
make dissertation
```

### Changing Bibliography Style

In `Dissertation/references.tex`:
```latex
% Single list
\insertbiblioexternal
\insertbiblioauthor

% Grouped list (by type)
\insertbiblioauthorgrouped

% Full list
\insertbibliofull
```

### Adjusting Figure/Table Numbering

In `Dissertation/setup.tex`:
```latex
% Continuous numbering (1, 2, 3...)
\setcounter{contnumfig}{1}
\setcounter{contnumtab}{1}

% Per-chapter numbering (1.1, 1.2, 2.1, 2.2...)
\setcounter{contnumfig}{0}
\setcounter{contnumtab}{0}
```

### Custom Packages

Add your packages to:
- `Dissertation/userpackages.tex` (dissertation only)
- `Synopsis/userpackages.tex` (synopsis only)
- `common/packages.tex` (both)

Example:
```latex
\usepackage{booktabs}    % Professional tables
\usepackage{subfiles}    % Split compilation
\usepackage{todonotes}   % TODO notes
```

---

## Tips and Best Practices

### Writing Workflow

1. **Use version control** (Git):
   ```bash
   git init
   git add .
   git commit -m "Initial commit"
   ```

2. **Work in small chunks** - one chapter at a time

3. **Compile frequently** to catch errors early

4. **Use TODO comments** for placeholders:
   ```latex
   % TODO: Add more references here
   % FIXME: Verify this equation
   ```

### Bibliography Best Practices

1. **Use a reference manager** (Zotero, Mendeley, EndNote) to generate BibTeX entries

2. **Keep separate `.bib` files**:
   - `external.bib` - papers by others
   - `author.bib` - your own papers

3. **Use consistent keys** - e.g., `author2023journal`

4. **Check your bibliography** before submission

### Figure Best Practices

1. **Use vector formats** when possible (PDF, EPS)
2. **Set appropriate DPI** for raster images (300+ for print)
3. **Keep figures in `figures/` directory**
4. **Use descriptive filenames** (`fig_results_comparison.pdf`)

### Before Submission

1. **Check spelling**:
   ```bash
   aspell --lang=en --mode=tex check dissertation.tex
   ```

2. **Verify all references** are resolved:
   ```bash
   grep -r "undefined" dissertation.log
   ```

3. **Check page numbers** in table of contents

4. **Validate PDF** with your institution's guidelines

5. **Test print** to check margins and layout

### Backup Strategy

```bash
# Create a backup before major changes
tar -czf thesis_backup_$(date +%Y%m%d).tar.gz .

# Or use rsync
rsync -av ~/my-thesis/ ~/backup/thesis-$(date +%Y%m%d)/
```

---

## Getting Help

### Useful Resources

- **TeX Stack Exchange**: https://tex.stackexchange.com/
- **LaTeX Wikibook**: https://en.wikibooks.org/wiki/LaTeX
- **CTAN (Comprehensive TeX Archive Network)**: https://ctan.org/

### Template-Specific Help

For issues specific to this template:
1. Check this guide first
2. Review the error log file (`*.log`)
3. Search for similar issues in TeX Stack Exchange

### Contact

If you find bugs in the template or have suggestions for improvements, please:
1. Document the issue clearly
2. Include minimal reproducible example
3. Share your LaTeX log file

---

## Appendix: Common LaTeX Commands

### Text Formatting

```latex
\textbf{bold}           % Bold text
\textit{italic}         % Italic text
\emph{emphasized}       % Emphasized text
\underline{underline}  % Underlined text
\texttt{monospace}      % Monospace font
```

### Special Characters

```latex
\% \% \% \%  % Percent sign
\& \& \% \%  % Ampersand
\$ \$ \% \%  % Dollar sign
\# \% \% \%  % Hash/pound
\{ \% \% \%  % Left brace
\} \% \% \%  % Right brace
```

### Quotes

```latex
``Left double quotes''  % Proper left double quotes
`Left single quote'      % Proper left single quote
"Right double quotes"    % Proper right double quotes
'Right single quotes'    % Proper right single quotes
```

### Spacing

```latex
\\           % Line break
\newline     % Line break
\vspace{1em} % Vertical space
\hspace{1em} % Horizontal space
\quad        % Small space (1 em)
\qquad       % Larger space (2 em)
```

### Environments

```latex
\begin{itemize}
    \item First item
    \item Second item
\end{itemize}

\begin{enumerate}
    \item First numbered item
    \item Second numbered item
\end{enumerate}

\begin{description}
    \item[Term] Description
    \item[Another] Another description
\end{description}
```

---

**Happy writing! May your thesis compile on the first try!**
