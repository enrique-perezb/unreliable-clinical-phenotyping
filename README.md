# unreliable-clinical-phenotyping

Code and data supporting "Unreliable Behavioral Assessments Undermine Clinical Phenotyping and Biomarker Specificity for Autism" (Perez-Benavides et al., 2025)

<ins>Available Data:</ins>

Only ABIDE II data is publicly available to replicate results. The available data is the following, all found in the [ABIDEII_data folder](https://github.com/enrique-perezb/unreliable-clinical-phenotyping/tree/main/ABIDEII_data):

- [ABIDEII_Composite_Phenotypic.csv](https://github.com/enrique-perezb/unreliable-clinical-phenotyping/blob/main/ABIDEII_data/ABIDEII_Composite_Phenotypic.csv): Raw data.
- [ABIDE2_clean.csv](https://github.com/enrique-perezb/unreliable-clinical-phenotyping/blob/main/ABIDEII_data/ABIDE2_clean.csv): Cleaned data with removed columns and rows not used, and standardized naming.
- [ABIDEII_rsfMRI_connMat-dict.pkl](https://github.com/enrique-perezb/unreliable-clinical-phenotyping/blob/main/ABIDEII_data/ABIDEII_rsfMRI_connMat-dict.pkl): Dictionary with connectivity matrices for each participant.
- [BN_Atlas_l_thickness.txt](https://github.com/enrique-perezb/unreliable-clinical-phenotyping/blob/main/ABIDEII_data/BN_Atlas_l_thickness.txt) and [BN_Atlas_r_thickness.txt](https://github.com/enrique-perezb/unreliable-clinical-phenotyping/blob/main/ABIDEII_data/BN_Atlas_r_thickness.txt): Cortical thickness data for participants, split into left and right hemisphere.
- [BN_Atlas_l_volume.txt](https://github.com/enrique-perezb/unreliable-clinical-phenotyping/blob/main/ABIDEII_data/BN_Atlas_l_volume.txt) and [BN_Atlas_r_volume.txt](https://github.com/enrique-perezb/unreliable-clinical-phenotyping/blob/main/ABIDEII_data/BN_Atlas_r_volume.txt): Brain volume data for participants, split into left and right hemisphere.

<ins>Instructions to run code:</ins>

**Phenotype Analysis**
  - Inverse Wasserstein distance of embeddings compared with answer correlations (Fig. 1): run [notebook](https://github.com/enrique-perezb/unreliable-clinical-phenotyping/blob/main/phenotype_analysis/embeddings_analysis.ipynb)
  - Analysis of data-driven clustering of participants (Fig. 2): run [notebook](https://github.com/enrique-perezb/unreliable-clinical-phenotyping/blob/main/phenotype_analysis/clustering_analysis.ipynb)
  - Comparison of diagnostic thresholds for the ADI and ADOS (Fig. 3): run [notebook](https://github.com/enrique-perezb/unreliable-clinical-phenotyping/blob/main/phenotype_analysis/diagnostic_comparison.ipynb)

**Genetics Analysis**
  - Correlations of ASD PRS features with phenotype measures (Fig. 4): Data unavailable. Run [notebook](https://github.com/enrique-perezb/unreliable-clinical-phenotyping/blob/main/genetics_analysis/genetics_analysis_binary.ipynb)
  - SSC/ACE genotype preprocessing and ASD PRS pipeline with QC and LD-clumping. Run [script](https://github.com/enrique-perezb/unreliable-clinical-phenotyping/blob/main/genetics_analysis/PRS_SSC_ACE.sh)

**Structural MRI Analysis**
  - Correlations of structural MRI features with phenotype measures (Fig. 5): run [notebook](https://github.com/enrique-perezb/unreliable-clinical-phenotyping/blob/main/struct_mri_analysis/structural_mri_analysis.ipynb)
  - FastSurfer GPU processing of ABIDE II data for creating phenotype measures from structural MRI: see [sMRI_phenotype_extraction.py](https://github.com/enrique-perezb/unreliable-clinical-phenotyping/blob/main/struct_mri_analysis/sMRI_phenotype_extraction.py)

**Resting State fMRI Analysis**
  - Prepare the list of subject for analysis (`abide2_participants.csv`). Ensure all subject data are stored in the BIDS format. 
  - Time series Extraction from the preprocessed BOLD data (in `.nii.gz` format) and connectivity matrix computation: run this [notebook](https://github.com/enrique-perezb/unreliable-clinical-phenotyping/blob/main/rsfmri_analysis/rsfmri_TS_connectivityMatrix.ipynb). The output is a Python dictionary (`subject_name:conn_mat`) and is saved as a [pkl file](https://github.com/enrique-perezb/unreliable-clinical-phenotyping/blob/main/ABIDEII_data/ABIDEII_rsfMRI_connMat-dict.pkl).
  - Correlations of rs-fMRI features with phenotype measures (Fig. 6): run [notebook](https://github.com/enrique-perezb/unreliable-clinical-phenotyping/blob/main/rsfmri_analysis/rs_fMRI_analysis.ipynb)

