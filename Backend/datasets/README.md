# Datasets Directory

## Required Files

This directory should contain the following CSV files for model training:

- `CEAS_08.csv` (64.76 MB)
- `Enron.csv`
- `Ling.csv`
- `Nigerian_Fraud.csv`
- `phishing_email.csv` (101.67 MB)
- `SpamAssasin.csv`

## Why are datasets not included?

These files are excluded from Git due to their large size (exceeding GitHub's file size limits). The total dataset size is approximately 200+ MB.

## How to obtain the datasets

### Option 1: Use Existing Local Data

If you already have the datasets on your local machine, ensure they are placed in this directory (`Backend/datasets/`).

### Option 2: Generate from Jupyter Notebook

Run the model training notebook to download and process the datasets:

```bash
cd Backend
jupyter notebook final_project_for_113.ipynb
```

The notebook contains data download and preprocessing steps.

### Option 3: Contact Repository Owner

Contact the project maintainer for access to the datasets via external storage (Google Drive, Dropbox, etc.).

## Model File

The trained model file `best_phishing_model.joblib` (55.88 MB) is also excluded from Git and should be placed in the `Backend/` directory.

**To generate the model:**

1. Ensure all CSV files are in this directory
2. Run `Backend/final_project_for_113.ipynb`
3. The model will be saved as `Backend/best_phishing_model.joblib`

## File Structure

```
Backend/
├── datasets/
│   ├── README.md (this file)
│   ├── .gitkeep
│   ├── CEAS_08.csv (not in Git)
│   ├── Enron.csv (not in Git)
│   ├── Ling.csv (not in Git)
│   ├── Nigerian_Fraud.csv (not in Git)
│   ├── phishing_email.csv (not in Git)
│   └── SpamAssasin.csv (not in Git)
└── best_phishing_model.joblib (not in Git)
```

## Note for Developers

After cloning the repository, you must:

1. Obtain the datasets (see options above)
2. Place CSV files in this directory
3. Generate or obtain the trained model file
4. Place the model in the `Backend/` directory

The application requires these files to function properly.
