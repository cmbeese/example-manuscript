# Figures

Store publication-ready plots and visualizations.

## Philosophy

All figures are generated reproducibly via R scripts (ggplot2). This ensures:

- **Reproducibility**: Figure code is version-controlled in scripts/
- **Consistency**: Figures use identical styling, fonts, colors across all
  outputs
- **Traceability**: Every plot can be linked to the script that created it
- **Editability**: Modify figure aesthetics (colors, sizes, labels) in one
  place and regenerate

## Files

### cpue_by_habitat.png
**Boxplot showing catch per unit effort by habitat type**

- **Created by**: `scripts/03_make_figures.R`
- **Format**: PNG, 7 inches wide × 5 inches tall, 300 DPI
- **Layers**:
  - Boxplot (quartiles, median)
  - Jittered individual points (raw surveys)
  - Diamond markers (habitat means)
- **Interpretation**: Compare CPUE distributions across three habitats.
  Larger boxes indicate wider spread; diamond position shows average per
  habitat.

## Technical Details

- **Dimensions**: 7×5 inches (standard for journal submissions)
- **Resolution**: 300 DPI (publication quality)
- **Format**: PNG (lossless, compatible with Word/PowerPoint)
- **Font size**: 12pt base (readable at publication size)

## Regenerating Figures

To remake all figures, run:
```r
Rscript scripts/03_make_figures.R
```

Or from the terminal:
```bash
make figures
```
