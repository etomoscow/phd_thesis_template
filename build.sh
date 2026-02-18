#!/bin/bash
# Quick build script for the thesis template

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${GREEN}=== PhD Thesis Template Build Script ===${NC}"
echo ""

# Check if latexmk is installed
if ! command -v latexmk &> /dev/null; then
    echo -e "${YELLOW}Warning: latexmk not found. Please install TeX Live or MiKTeX.${NC}"
    exit 1
fi

# Check if biber is installed
if ! command -v biber &> /dev/null; then
    echo -e "${YELLOW}Warning: biber not found. Bibliography may not compile correctly.${NC}"
    echo -e "${YELLOW}Install with: brew install biber (macOS)${NC}"
fi

# Parse arguments
TARGET=${1:-all}

case $TARGET in
    dissertation|d)
        echo -e "${GREEN}Building dissertation...${NC}"
        latexmk -norc -r latexmkrc -xelatex -interaction=nonstopmode -file-line-error -jobname=dissertation dissertation.tex
        ;;
    synopsis|s)
        echo -e "${GREEN}Building synopsis...${NC}"
        latexmk -norc -r latexmkrc -xelatex -interaction=nonstopmode -file-line-error -jobname=synopsis synopsis.tex
        ;;
    all|a)
        echo -e "${GREEN}Building dissertation and synopsis...${NC}"
        latexmk -norc -r latexmkrc -xelatex -interaction=nonstopmode -file-line-error -jobname=synopsis synopsis.tex
        latexmk -norc -r latexmkrc -xelatex -interaction=nonstopmode -file-line-error -jobname=dissertation dissertation.tex
        ;;
    clean|c)
        echo -e "${GREEN}Cleaning temporary files...${NC}"
        latexmk -norc -r latexmkrc -c
        rm -f *.fls *.xdv
        ;;
    help|h)
        echo "Usage: ./build.sh [target]"
        echo ""
        echo "Targets:"
        echo "  dissertation, d  - Build dissertation only"
        echo "  synopsis, s      - Build synopsis only"
        echo "  all, a           - Build both (default)"
        echo "  clean, c         - Clean temporary files"
        echo "  help, h          - Show this help"
        ;;
    *)
        echo -e "${YELLOW}Unknown target: $TARGET${NC}"
        echo "Use './build.sh help' for usage information"
        exit 1
        ;;
esac

echo ""
echo -e "${GREEN}Done!${NC}"
