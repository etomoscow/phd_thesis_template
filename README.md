# PhD Thesis Template

A LaTeX template for PhD dissertations and synopses (автореферат) compliant with Russian ГОСТ Р 7.0.11-2011 standards.

## Features

- Support for both Russian and English languages
- Separate files for dissertation and synopsis
- Automatic bibliography management with biblatex/biber
- Configurable via simple counter settings
- Includes chapter templates with examples
- Compliance with Russian academic standards

## Requirements

- TeX Live (2020 or later recommended) or MiKTeX
- XeLaTeX or LuaLaTeX compiler
- Biber (for bibliography)
- Recommended: Use Homebrew biber on macOS: `brew install biber`

## Directory Structure

```
phd-thesis-template/
├── common/              # Common configuration files
│   ├── data.tex        # EDIT THIS: Your personal information
│   ├── setup.tex       # Template setup
│   ├── packages.tex    # LaTeX packages
│   ├── styles.tex      # Style definitions
│   └── fonts.tex       # Font configuration
├── Dissertation/        # Dissertation-specific files
│   ├── title.tex       # Title page (Russian)
│   ├── title_en.tex    # Title page (English)
│   ├── abstract.tex    # Abstract (Russian)
│   ├── abstract_en.tex # Abstract (English)
│   └── ...
├── Synopsis/           # Synopsis-specific files
│   ├── title.tex       # Synopsis title
│   ├── synopsis_content.tex
│   └── ...
├── chapters/           # Your dissertation chapters
│   ├── 01_introduction.tex
│   ├── 02_literature_review.tex
│   ├── 03_methodology.tex
│   ├── 04_experiments.tex
│   └── 05_results.tex
├── appendices/         # Appendices
│   ├── appendix_a.tex
│   └── appendix_b.tex
├── biblio/             # Bibliography files
│   ├── external.bib    # External references
│   └── author.bib      # Your publications
├── figures/            # Place your figures here
├── images/             # Place your images here
├── dissertation.tex    # Main dissertation file
├── synopsis.tex        # Main synopsis file
├── latexmkrc           # latexmk configuration
├── Makefile            # Build automation
└── README.md           # This file
```

## Quick Start

1. **Read the instructions**
   See [INSTRUCTIONS.md](INSTRUCTIONS.md) for comprehensive documentation.

2. **Edit your information**
   Edit `common/data.tex` and fill in your personal details:
   - Name, organization, degree
   - Thesis title (Russian and English)
   - Supervisor information
   - Defense details

3. **Add your content**
   - Edit chapter files in `chapters/` directory
   - Add your references to `biblio/external.bib` and `biblio/author.bib`
   - Place figures in `figures/` directory

4. **Build**
   ```bash
   # Build dissertation
   make dissertation

   # Build synopsis
   make synopsis

   # Build both
   make all

   # Clean temporary files
   make clean
   ```

## Configuration

### Main Options (in `common/setup.tex`)

- `draft`: 0 = final version, 1 = draft mode (with watermark)
- `englishthesis`: 0 = Russian thesis, 1 = English thesis
- `fontfamily`: 0 = CMU, 1 = MS fonts, 2 = Liberation
- `bibliosel`: 0 = bibtex8, 1 = biber (recommended)

### Dissertation Options (in `Dissertation/setup.tex`)

- `contnumfig`: Figure numbering (0 = by chapter, 1 = continuous)
- `contnumtab`: Table numbering (0 = by chapter, 1 = continuous)
- `headingdelim`: Heading delimiter style (0, 1, or 2)

## Adding Chapters

To add a new chapter:

1. Create a new file in `chapters/`, e.g., `06_new_chapter.tex`
2. Add it to `dissertation.tex`:
   ```latex
   \include{chapters/06_new_chapter}
   ```

## Adding Bibliography Entries

Add entries to `biblio/external.bib` (external works) or `biblio/author.bib` (your publications):

```bibtex
@article{key2024,
  author  = {Author, A. and Buthor, B.},
  title   = {Article Title},
  journal = {Journal Name},
  volume  = {10},
  pages   = {1--10},
  year    = {2024}
}
```

Cite in your LaTeX files: `\cite{key2024}`.

## Customization

### Additional Packages

Add packages to:
- `Dissertation/userpackages.tex` (for dissertation only)
- `Synopsis/userpackages.tex` (for synopsis only)
- `common/packages.tex` (for both)

### Custom Styles

Add custom styles to:
- `Dissertation/userstyles.tex`
- `Synopsis/userstyles.tex`
- `common/styles.tex`

## Troubleshooting

### Compilation Issues

1. Ensure all files are in UTF-8 encoding
2. Delete auxiliary files: `make distclean`
3. Check that biber is installed and in PATH
4. Try using XeLaTeX directly: `xelatex dissertation.tex`

### Bibliography Issues

1. Ensure bibliography backend is set correctly (`bibliosel` counter)
2. Check that `.bib` files are properly formatted
3. Run: `biber dissertation` then recompile

## License

This template is based on the original dissertation of Daniil Moskovskiy and is provided as-is for educational purposes.

## Acknowledgments

This template was created from the dissertation of Daniil Moskovskiy and is based on the Russian GOST-compliant dissertation template.
