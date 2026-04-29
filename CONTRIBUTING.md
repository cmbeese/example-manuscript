# Contributing

This repository is intended as a teaching example, but the conventions below mirror what is useful in a real manuscript repository.

## Before you contribute

- read the top-level README
- keep raw data in `data/raw/` unchanged
- put derived data in `data/processed/`
- save generated figures in `outputs/figures/`
- document any new variables in `data/metadata/data_dictionary.csv`

## Style expectations

- prefer small, clearly named scripts over one long analysis file
- use informative commit messages
- update the README when the workflow changes
- explain assumptions in code comments only where they are not obvious

## Pull request checklist

- the analysis runs from the repository root
- new outputs are written to the expected folders
- manuscript references to figures and tables still work
- documentation reflects any structural changes

## Data handling

If a real project includes sensitive locations, confidential fishery records, or embargoed data, do not store those files directly in the repository. Replace them with access instructions and a metadata record.
