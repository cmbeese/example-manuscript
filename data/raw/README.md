# Raw Data

Store the original, untouched source data here.

## Principles

- **Immutable**: Raw files are read-only. Never edit or overwrite them.
- **Documented**: Include metadata about data source, collection date, units,
  and any known quality issues.
- **Version-controlled**: Git tracks raw data so you can recover historical
  versions if needed.

## Files in this folder

- `fish_surveys.csv`: Synthetic reef-fish survey data (12 surveys across
  3 habitat types, 2 years). Used for demonstration only.

## Data Dictionary

See `data/metadata/data_dictionary.csv` for variable definitions.

## Best Practice

Following Wilson et al. (2017) and Lowndes et al. (2017), we preserve raw
data unchanged and create a separate "processed" dataset with all
transformations applied. This ensures we can always audit how data was
modified and revert to the original if errors are discovered.
