# GitHub Publish Checklist

Use this checklist before pushing the finished project to GitHub.

## Files To Include

- `README.md`
- `.gitignore`
- `requirements.txt`
- `notebooks/`
- `sql/`
- `dashboard/`
- `docs/`
- `data/processed/hospital_patient_experience_modeling_dataset.csv`
- `data/athena_results/`
- `data/raw/README.md`

## Files To Exclude

These are ignored by `.gitignore`:

- `.venv/`
- `.DS_Store`
- `.ipynb_checkpoints/`
- `.env`
- `data/raw/*.csv`

The raw HCAHPS CSV is large and can exceed GitHub's normal file size limit, so it should stay local.

## Suggested Commit Message

```text
Complete healthcare AWS analytics portfolio project
```

## Suggested Commands

If the GitHub repo is already cloned locally, copy the finished files into that clone, then run:

```bash
git status
git add README.md .gitignore requirements.txt notebooks sql dashboard docs data/processed data/athena_results data/raw/README.md
git commit -m "Complete healthcare AWS analytics portfolio project"
git push
```

Before committing, confirm `git status` does not show:

- `.venv/`
- `data/raw/HCAHPS-Hospital.csv`
- any other raw CMS CSV files
