# Quick Reference Card

## Common Commands

### Compilation
```bash
make dissertation    # Build dissertation
make synopsis        # Build synopsis
make all             # Build both
make clean           # Clean temp files
make distclean       # Clean everything including PDFs
```

### Or use the build script:
```bash
./build.sh d         # Dissertation
./build.sh s         # Synopsis
./build.sh a         # All
./build.sh c         # Clean
```

### Quick Reference

| Task | File | Description |
|------|------|-------------|
| **Edit personal info** | `common/data.tex` | Name, title, supervisor, etc. |
| **Introduction** | `chapters/01_introduction.tex` | Chapter 1 |
| **Literature Review** | `chapters/02_literature_review.tex` | Chapter 2 |
| **Methodology** | `chapters/03_methodology.tex` | Chapter 3 |
| **Experiments** | `chapters/04_experiments.tex` | Chapter 4 |
| **Results** | `chapters/05_results.tex` | Chapter 5 |
| **Appendices** | `appendices/*.tex` | Supplementary materials |
| **External refs** | `biblio/external.bib` | Other authors' works |
| **Your publications** | `biblio/author.bib` | Your own papers |

## Quick Fixes

### Problem: Bibliography not showing
```bash
# Run biber manually, then recompile
biber dissertation
latexmk -norc -r latexmkrc -xelatex dissertation.tex
```

### Problem: Font errors
Edit `common/setup.tex`, change fontfamily (0=CMU, 1=MS, 2=Liberation)

### Problem: Encoding issues
- Save files as UTF-8
- Use XeLaTeX compiler

## LaTeX Quick Reference

### Figures
```latex
\begin{figure}[htbp]
    \centering
    \includegraphics[width=0.8\textwidth]{figures/file.pdf}
    \caption{Description}
    \label{fig:label}
\end{figure}
```

### Tables
```latex
\begin{table}[htbp]
    \centering
    \caption{Description}
    \begin{tabular}{lcc}
        \toprule
        A & B & C \\
        \midrule
        1 & 2 & 3 \\
        \bottomrule
    \end{tabular}
\end{table}
```

### Citations
```latex
\cite{key}              # [1]
\cite{key1,key2}        # [1,2]
\cite[p.~123]{key}       # [1, p.123]
```

### References
```latex
\label{sec:intro}        % Set label
\ref{sec:intro}          # Section number
\pageref{sec:intro}      # Page number
```

## File Locations

| Content Type | Directory |
|--------------|-----------|
| Figures | `figures/` |
| Images | `images/` |
| Bibliography | `biblio/` |
| Chapters | `chapters/` |
| Appendices | `appendices/` |

## Need More Help?

- See [INSTRUCTIONS.md](INSTRUCTIONS.md) for detailed guide
- Check `*.log` files for error details
- Visit https://tex.stackexchange.com/ for LaTeX help
