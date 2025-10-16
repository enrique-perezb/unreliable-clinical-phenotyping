# unreliable-clinical-phenotyping

Code and data supporting "Unreliable Behavioral Assessments Undermine Clinical Phenotyping and Biomarker Specificity for Autism" (Perez-Benavides et al., 2025)

Only ABIDE II data is publicly available to replicate results.

Instructions to run code:

- Resting State fMRI Analysis
  - Prepare the list of subject for analysis (`abide2_participants.csv`). Ensure all subject data are stored in the BIDS format. 
  - Time series Extraction from the preprocessed BOLD data (in `.nii.gz` format) and connectivity matrix computation: run this [notebook](https://github.com/enrique-perezb/unreliable-clinical-phenotyping/blob/main/rsfmri_analysis/rsfmri_TS_connectivityMatrix.ipynb). The output is a Python dictionary (`subject_name:conn_mat`) and is saved as a [pkl file](https://github.com/enrique-perezb/unreliable-clinical-phenotyping/blob/main/ABIDEII_data/ABIDEII_rsfMRI_connMat-dict.pkl).

Fig. 1: 
Fig. 2: 
Fig. 3: 
Fig. 4: 
Fig. 5: 
Fig. 6: 
