module load plink/1.90b6.27
module load plink2/alpha21Nov2023

# +--------------------------------------------------+
# | 1. Get the European Subpopulation of each Cohort |
# +--------------------------------------------------+
plink2 --pfile ../ACE_raw/ACE_cohort \
       --keep ../ACE/genetics/prs_analysis/data/ACE/Eur_ACE_FID_IID.txt \
       --make-bed \
       --hard-call-threshold 0.2 \
       --out ../SSC_Pseudo_ACE_onekg_call_0.2/ACE/ACE_Eur

plink2 --pfile ../1kg_new/all_phase3 \
       --keep ../1kg_new/Eur/samples.txt \
       --make-bed \
       --max-alleles 2 \
       --out ../SSC_Pseudo_ACE_onekg/Eur_Pop/one_kg_Eur

# +-----------------------+
# | 2. QC for each Cohort |
# +-----------------------+
# 1. ACE
# mind   # Missingness per individual
# geno   # Missingness per marker
plink --bfile ../SSC_Pseudo_ACE_onekg_call_0.2/ACE/ACE_Eur \
      --hwe 1e-6 \
      --geno 0.01 \
      --mind 0.01 \
      --threads 8 \
      --make-bed \
      --allow-no-sex \
      --write-snplist \
      --out ../SSC_Pseudo_ACE_onekg_call_0.2/ACE/ACE_Eur_QC

plink --bfile ../SSC_Pseudo_ACE_onekg/QC_each_Cohort/ACE/ACE_Eur_QC \
      --indep-pairwise 200 50 0.25 \
      --out ../SSC_Pseudo_ACE_onekg/QC_each_Cohort/ACE/ACE_prune

plink --bfile ../SSC_Pseudo_ACE_onekg/QC_each_Cohort/ACE/ACE_Eur_QC \
      --extract ../SSC_Pseudo_ACE_onekg/QC_each_Cohort/ACE/ACE_prune.prune.in \
      --het \
      --allow-no-sex \
      --out ../SSC_Pseudo_ACE_onekg/QC_each_Cohort/ACE/ACE_Eur_QC

sed 's/"// g' ../SSC_Pseudo_ACE_onekg/QC_each_Cohort/ACE/fail-het-qc.txt | awk '{print$1, $2}'> ../SSC_Pseudo_ACE_onekg/QC_each_Cohort/ACE/het_fail_ind.txt

plink --bfile ../SSC_Pseudo_ACE_onekg/QC_each_Cohort/ACE/ACE_Eur_QC \
      --remove ../SSC_Pseudo_ACE_onekg/QC_each_Cohort/ACE/het_fail_ind.txt \
      --allow-no-sex \
      --make-bed \
      --out ../SSC_Pseudo_ACE_onekg/QC_each_Cohort/ACE/ACE_Eur_QC_after_het

# 2. SSC
plink --bfile ../SSC_ASD_Pseudo_Controls/Binary/SSC_merged_EUR_biallelic \
      --hwe 1e-6 \
      --geno 0.01 \
      --mind 0.01 \
      --threads 8 \
      --make-bed \
      --allow-no-sex \
      --write-snplist \
      --out ../SSC_Pseudo_ACE_onekg/QC_each_Cohort/SSC/SSC_QC

plink --bfile ../SSC_Pseudo_ACE_onekg/QC_each_Cohort/SSC/SSC_QC \
      --indep-pairwise 200 50 0.25 \
      --out ../SSC_Pseudo_ACE_onekg/QC_each_Cohort/SSC/SSC_QC

plink --bfile ../SSC_Pseudo_ACE_onekg/QC_each_Cohort/SSC/SSC_QC \
      --extract ../SSC_Pseudo_ACE_onekg/QC_each_Cohort/SSC/SSC_QC.prune.in \
      --het \
      --allow-no-sex \
      --out ../SSC_Pseudo_ACE_onekg/QC_each_Cohort/SSC/SSC_QC_het
sed 's/"// g' ../SSC_Pseudo_ACE_onekg/QC_each_Cohort/SSC/fail-het-qc.txt | awk '{print$1, $2}'> ../SSC_Pseudo_ACE_onekg/QC_each_Cohort/SSC/het_fail_ind.txt

plink --bfile ../SSC_Pseudo_ACE_onekg/QC_each_Cohort/SSC/SSC_QC \
      --remove ../SSC_Pseudo_ACE_onekg/QC_each_Cohort/SSC/het_fail_ind.txt \
      --allow-no-sex \
      --make-bed \
      --out ../SSC_Pseudo_ACE_onekg/QC_each_Cohort/SSC/SSC_QC_after_het

# 3. 1KG
plink --bfile ../SSC_Pseudo_ACE_onekg/Eur_Pop/one_kg_Eur \
      --hwe 1e-6 \
      --geno 0.01 \
      --mind 0.01 \
      --threads 8 \
      --make-bed \
      --allow-no-sex \
      --write-snplist \
      --allow-extra-chr \
      --out ../SSC_Pseudo_ACE_onekg/QC_each_Cohort/one_kg/one_kg_QC

plink --bfile ../SSC_Pseudo_ACE_onekg/QC_each_Cohort/one_kg/one_kg_QC \
      --indep-pairwise 200 50 0.25 \
      --threads 8 \
      --allow-extra-chr \
      --out ../SSC_Pseudo_ACE_onekg/QC_each_Cohort/one_kg/one_kg_prune

plink --bfile ../SSC_Pseudo_ACE_onekg/QC_each_Cohort/one_kg/one_kg_QC \
      --extract ../SSC_Pseudo_ACE_onekg/QC_each_Cohort/one_kg/one_kg_prune.prune.in \
      --het \
      --allow-no-sex \
      --allow-extra-chr \
      --out ../SSC_Pseudo_ACE_onekg/QC_each_Cohort/one_kg/one_kg_QC
sed 's/"// g' ../SSC_Pseudo_ACE_onekg/QC_each_Cohort/one_kg/fail-het-qc.txt | awk '{print$1, $2}'> ../SSC_Pseudo_ACE_onekg/QC_each_Cohort/one_kg/het_fail_ind.txt

plink --bfile ../SSC_Pseudo_ACE_onekg/QC_each_Cohort/one_kg/one_kg_QC \
      --remove ../SSC_Pseudo_ACE_onekg/QC_each_Cohort/one_kg/het_fail_ind.txt \
      --allow-no-sex \
      --make-bed \
      --allow-extra-chr \
      --out ../SSC_Pseudo_ACE_onekg/QC_each_Cohort/one_kg/one_kg_QC_after_het

plink2 --bfile ../SSC_Pseudo_ACE_onekg/QC_each_Cohort/one_kg/one_kg_QC_after_het \
      --set-all-var-ids Chr@_# \
      --chr 1-22 \
      --make-bed \
      --threads 8 \
      --out ../SSC_Pseudo_ACE_onekg/QC_each_Cohort/one_kg/one_kg_QC_after_het_renamed

# +--------------------+
# | 3. Merge SSC + ACE |
# +--------------------+
plink2 --bfile ../SSC_Pseudo_ACE_onekg/QC_each_Cohort/ACE/ACE_Eur_QC_after_het \
       --extract ../SSC_Pseudo_ACE_onekg/ready_to_merge/SSC_ACE_onekg.valid.snp \
       --make-bed \
       --out ../SSC_Pseudo_ACE_onekg/ready_to_merge/ACE/ACE

plink2 --bfile ../SSC_Pseudo_ACE_onekg/QC_each_Cohort/SSC/SSC_QC_after_het \
       --extract ../SSC_Pseudo_ACE_onekg/ready_to_merge/SSC_ACE_onekg.valid.snp \
       --make-bed \
       --out ../SSC_Pseudo_ACE_onekg/ready_to_merge/SSC/SSC

plink2 --bfile ../SSC_Pseudo_ACE_onekg/QC_each_Cohort/one_kg/one_kg_QC_after_het_renamed \
       --extract ../SSC_Pseudo_ACE_onekg/ready_to_merge/SSC_ACE_onekg.valid.snp \
       --make-bed \
       --out ../SSC_Pseudo_ACE_onekg/ready_to_merge/one_kg/one_kg

plink --bfile ../SSC_Pseudo_ACE_onekg/ready_to_merge/ACE/ACE \
      --bmerge ../SSC_Pseudo_ACE_onekg/ready_to_merge/SSC/SSC \
      --merge-equal-pos \
      --make-bed \
      --allow-extra-chr \
      --chr 1-22 \
      --allow-no-sex \
      --out ../SSC_Pseudo_ACE_onekg/ready_to_merge/SSC_ACE/SSC_ACE

plink --bfile ../SSC_Pseudo_ACE_onekg/ready_to_merge/SSC_ACE/SSC_ACE \
      --geno 0.01 \
      --make-bed \
      --allow-extra-chr \
      --chr 1-22 \
      --allow-no-sex \
      --out ../SSC_Pseudo_ACE_onekg/ready_to_merge/SSC_ACE/SSC_ACE_QC

plink --bfile ../SSC_Pseudo_ACE_onekg/ready_to_merge/SSC_ACE/SSC_ACE_QC \
      --bmerge ../SSC_Pseudo_ACE_onekg/ready_to_merge/one_kg/one_kg \
      --merge-equal-pos \
      --make-bed \
      --allow-extra-chr \
      --chr 1-22 \
      --allow-no-sex \
      --out ../SSC_Pseudo_ACE_onekg/ready_to_merge/SSC_ACE_one_kg/SSC_ACE_one_kg

plink --bfile ../SSC_Pseudo_ACE_onekg/ready_to_merge/SSC_ACE/SSC_ACE_QC \
      --flip ../SSC_Pseudo_ACE_onekg/ready_to_merge/SSC_ACE_one_kg/SSC_ACE_one_kg-merge.missnp \
      --make-bed \
      --out ../SSC_Pseudo_ACE_onekg/ready_to_merge/SSC_ACE/SSC_ACE_QC_flip

plink --bfile ../SSC_Pseudo_ACE_onekg/ready_to_merge/one_kg/one_kg \
      --flip ../SSC_Pseudo_ACE_onekg/ready_to_merge/SSC_ACE_one_kg/SSC_ACE_one_kg-merge.missnp \
      --make-bed \
      --out ../SSC_Pseudo_ACE_onekg/ready_to_merge/one_kg/one_kg_flip

plink --bfile ../SSC_Pseudo_ACE_onekg/ready_to_merge/one_kg/one_kg \
      --write-snplist \
      --out ../SSC_Pseudo_ACE_onekg/ready_to_merge/one_kg/snplist

cat ../SSC_Pseudo_ACE_onekg/ready_to_merge/one_kg/snplist.snplist | sort | uniq -d > ../SSC_Pseudo_ACE_onekg/ready_to_merge/one_kg/duplicated_snps.snplist

plink --bfile ../SSC_Pseudo_ACE_onekg/ready_to_merge/one_kg/one_kg \
      --exclude ../SSC_Pseudo_ACE_onekg/ready_to_merge/one_kg/duplicated_snps.snplist \
      --make-bed \
      --out ../SSC_Pseudo_ACE_onekg/ready_to_merge/one_kg/one_kg_no_duplicated

plink --bfile ../SSC_Pseudo_ACE_onekg/ready_to_merge/one_kg/one_kg_no_duplicated \
      --flip ../SSC_Pseudo_ACE_onekg/ready_to_merge/SSC_ACE_one_kg/SSC_ACE_one_kg-merge.missnp \
      --make-bed \
      --out ../SSC_Pseudo_ACE_onekg/ready_to_merge/one_kg/one_kg_no_duplicated_flip

plink --bfile ../SSC_Pseudo_ACE_onekg/ready_to_merge/SSC_ACE/SSC_ACE_QC_flip \
      --bmerge ../SSC_Pseudo_ACE_onekg/ready_to_merge/one_kg/one_kg_no_duplicated_flip \
      --make-bed \
      --out ../SSC_Pseudo_ACE_onekg/ready_to_merge/SSC_ACE_one_kgSSC_ACE_one_kg

plink --bfile ../SSC_Pseudo_ACE_onekg/ready_to_merge/SSC_ACE/SSC_ACE_QC_flip \
      --exclude ../SSC_Pseudo_ACE_onekg/ready_to_merge/SSC_ACE_one_kgSSC_ACE_one_kg-merge.missnp \
      --make-bed \
      --out ../SSC_Pseudo_ACE_onekg/ready_to_merge/SSC_ACE/SSC_ACE_QC_flip_exclude

plink --bfile ../SSC_Pseudo_ACE_onekg/ready_to_merge/one_kg/one_kg_no_duplicated_flip \
      --exclude ../SSC_Pseudo_ACE_onekg/ready_to_merge/SSC_ACE_one_kgSSC_ACE_one_kg-merge.missnp \
      --make-bed \
      --allow-no-sex \
      --out ../SSC_Pseudo_ACE_onekg/ready_to_merge/one_kg/one_kg_no_duplicated_flip_exclude

plink --bfile ../SSC_Pseudo_ACE_onekg/ready_to_merge/SSC_ACE/SSC_ACE_QC_flip_exclude \
      --bmerge ../SSC_Pseudo_ACE_onekg/ready_to_merge/one_kg/one_kg_no_duplicated_flip_exclude \
      --merge-equal-pos \
      --allow-no-sex \
      --make-bed \
      --out ../SSC_Pseudo_ACE_onekg/ready_to_merge/SSC_ACE_one_kg/SSC_ACE_one_kg

rm -rf ../SSC_Pseudo_ACE_onekg/ready_to_merge/one_kg/one_kg_no_duplicated_flip.*
rm -rf ../SSC_Pseudo_ACE_onekg/ready_to_merge/SSC_ACE/SSC_ACE_QC_flip.*

plink --bfile ../SSC_Pseudo_ACE_onekg/ready_to_merge/SSC_ACE_one_kg/SSC_ACE_one_kg \
      --write-snplist \
      --out ../SSC_Pseudo_ACE_onekg/ready_to_merge/SSC_ACE_one_kg/SSC_ACE_one_kg_snp_list

plink --bfile ../SSC_Pseudo_ACE_onekg/ready_to_merge/SSC_ACE/SSC_ACE_QC_flip_exclude \
      --extract ../SSC_Pseudo_ACE_onekg/ready_to_merge/SSC_ACE_one_kg/SSC_ACE_one_kg_snp_list.snplist \
      --make-bed \
      --out ../SSC_Pseudo_ACE_onekg/ready_to_merge/SSC_ACE/SSC_ACE_QC_flip_intersect

plink --bfile ../SSC_Pseudo_ACE_onekg/ready_to_merge/one_kg/one_kg_no_duplicated_flip_exclude \
      --extract ../SSC_Pseudo_ACE_onekg/ready_to_merge/SSC_ACE_one_kg/SSC_ACE_one_kg_snp_list.snplist \
      --make-bed \
      --out ../SSC_Pseudo_ACE_onekg/ready_to_merge/one_kg/one_kg_flip_intersect

# +-----------------------+
# | 4. delete relatedness |
# +-----------------------+
plink --bfile ../SSC_Pseudo_ACE_onekg/ready_to_merge/SSC_ACE/SSC_ACE_QC_flip_intersect \
      --indep-pairwise 200 50 0.25 \
      --out ../SSC_Pseudo_ACE_onekg/ready_to_merge/SSC_ACE/SSC_ACE_QC_flip_intersect

plink --bfile ../SSC_Pseudo_ACE_onekg/ready_to_merge/SSC_ACE/SSC_ACE_QC_flip_intersect \
      --extract ../SSC_Pseudo_ACE_onekg/ready_to_merge/SSC_ACE/SSC_ACE_QC_flip_intersect.prune.in \
      --threads 8 \
      --allow-no-sex \
      --genome

plink --bfile ../SSC_Pseudo_ACE_onekg/ready_to_merge/SSC_ACE/SSC_ACE_QC_flip_intersect \
      --remove ../SSC_Pseudo_ACE_onekg/ready_to_merge/SSC_ACE/remove_relatedness_SSC \
      --allow-no-sex \
      --make-bed \
      --out ../SSC_Pseudo_ACE_onekg/ready_to_merge/SSC_ACE/SSC_ACE_no_relatedness

# +-----------------------+
# | 5. GWAS Matching in R |
# +-----------------------+

# +---------------+
# | 6. LD on 1kg  |
# +---------------+
plink --bfile ../SSC_Pseudo_ACE_onekg/ready_to_merge/one_kg/one_kg_flip_intersect \
      --maf 0.01 \
      --make-bed \
      --out ../SSC_Pseudo_ACE_onekg/ready_to_merge/one_kg/one_kg_flip_intersect_maf

plink --bfile ../SSC_Pseudo_ACE_onekg/ready_to_merge/one_kg/one_kg_flip_intersect_maf \
      --clump-p1 1 \
      --clump-r2 0.1 \
      --clump-kb 250 \
      --clump ../ACE/genetics/prs_analysis/data/GWAS_without_SSC/SSC_ACE.gwas \
      --clump-snp-field CHR_BP \
      --clump-field P \
      --out ../SSC_Pseudo_ACE_onekg/ready_to_merge/one_kg_clump

# +----------------+
# | 9. Compute PRS |
# +----------------+
awk 'NR!=1{print $3}' ../SSC_Pseudo_ACE_onekg/ready_to_merge/one_kg_clump.clumped >  ../SSC_Pseudo_ACE_onekg/ready_to_merge/one_kg_LD.valid.snp
awk '{print $3,$9}' ../ACE/genetics/prs_analysis/data/GWAS_without_SSC/SSC_ACE.gwas > ../SSC_Pseudo_ACE_onekg/ready_to_merge/SSC_ACE.SNP.pvalue

echo "0.0005 0 0.0005" >> range_list
echo "0.001 0 0.001" >> range_list
echo "0.0425 0 0.0425" >> range_list
echo "0.05 0 0.05" >> range_list
echo "0.0589 0 0.0589" >> range_list
echo "0.06 0 0.06" >> range_list
echo "0.1 0 0.1" >> range_list
echo "0.2 0 0.2" >> range_list
echo "0.3 0 0.3" >> range_list
echo "0.4 0 0.4" >> range_list
echo "0.5 0 0.5" >> range_list

plink --bfile ../SSC_Pseudo_ACE_onekg/ready_to_merge/SSC_ACE/SSC_ACE_no_relatedness \
      --q-score-range range_list ../SSC_Pseudo_ACE_onekg/ready_to_merge/SSC_ACE.SNP.pvalue \
      --allow-no-sex \
      --score ../ACE/genetics/prs_analysis/data/GWAS_without_SSC/SSC_ACE.gwas 3 4 6 header sum\
      --extract ../SSC_Pseudo_ACE_onekg/ready_to_merge/one_kg_LD.valid.snp \
      --threads 8 \
      --out ../SSC_Pseudo_ACE_onekg/ready_to_merge/PRS/SSC_ACE_PRS

# +--------------------------+
# | 10. Search the threshold |
# +--------------------------+
plink --bfile ../SSC_Pseudo_ACE_onekg/QC_each_Cohort/SSC/SSC_QC_after_het \
      --remove ../SSC_Pseudo_ACE_onekg/ready_to_merge/SSC_ACE/remove_relatedness_SSC \
      --allow-no-sex \
      --make-bed \
      --out ../SSC_Pseudo_ACE_onekg/ready_to_merge/SSC/SSC_no_relatedness

module load R/4.3.1

plink2 --bfile ../SSC_Pseudo_ACE_onekg/ready_to_merge/SSC/SSC_no_relatedness \
      --extract ../SSC_Pseudo_ACE_onekg/ready_to_merge/one_kg_LD.valid.snp \
      --threads 8 \
      --make-bed \
      --out ../SSC_Pseudo_ACE_onekg/ready_to_merge/SSC/SSC_LD

Rscript ../software/PRSice_linux/PRSice.R \
    --prsice ../software/PRSice_linux/PRSice_linux \
    --base ../ACE/genetics/prs_analysis/data/GWAS_without_SSC/SSC.gwas \
    --target ../SSC_Pseudo_ACE_onekg/ready_to_merge/SSC/SSC_LD \
    --binary-target T \
    --snp CHR_BP \
    --stat Beta \
    --thread 8 \
    --beta \
    --out ../SSC_Pseudo_ACE_onekg/ready_to_merge/SSC/SSC_pseudo_threshold

# +----------------------------------------+
# | 10. Search for previous SSC pseudo ASD |
# +----------------------------------------+

Rscript ../software/PRSice_linux/PRSice.R \
    --prsice ../software/PRSice_linux/PRSice_linux \
    --base ../ACE/genetics/prs_analysis/data/GWAS_without_SSC/SSC.gwas \
    --target ../SSC_Pseudo_ACE_onekg/ready_to_merge/SSC/SSC_LD \
    --binary-target T \
    --snp CHR_BP \
    --stat Beta \
    --thread 8 \
    --beta \
    --out ../SSC_Pseudo_ACE_onekg/ready_to_merge/SSC/SSC_pseudo_threshold

Rscript ../software/PRSice_linux/PRSice.R \
    --prsice ../software/PRSice_linux/PRSice_linux \
    --base ../ACE/genetics/prs_analysis/data/GWAS_without_SSC/SSC.gwas \
    --target ../ACE/genetics/prs_analysis/data/SSC/SSC_bed_hard_call_threshold_0.499 \
    --binary-target T \
    --snp CHR_BP \
    --stat Beta \
    --thread 8 \
    --beta \
    --out ../merged_new/PRS/prsice

# +-------------------------------+
# | 9. Compute PRS on dosage file |
# +-------------------------------+
awk '{print $3,$9}' ../SSC_Pseudo_ACE_onekg/ready_to_merge/PRS_pgen/SSC.gwas > ../SSC_Pseudo_ACE_onekg/ready_to_merge/PRS_pgen/SSC.SNP.pvalue

plink2 --pfile ../SSC_ASD_Pseudo_Controls/RAW/cohorts \
      --q-score-range range_list ../SSC_Pseudo_ACE_onekg/ready_to_merge/PRS_pgen/SSC.SNP.pvalue \
      --allow-no-sex \
      --score ../ACE/genetics/prs_analysis/data/GWAS_without_SSC/SSC_ACE.gwas 3 4 6 header \
      --extract ../SSC_Pseudo_ACE_onekg/ready_to_merge/one_kg_LD.valid.snp \
      --threads 8 \
      --out ../SSC_Pseudo_ACE_onekg/ready_to_merge/PRS_pgen/SSC

plink2 --pfile ../SSC_ASD_Pseudo_Controls/RAW/cohorts \
       --extract ../SSC_Pseudo_ACE_onekg/ready_to_merge/one_kg_LD.valid.snp \
       --threads 8 \
       --make-pgen \
       --out ../SSC_Pseudo_ACE_onekg/ready_to_merge/PRS_pgen/SSC_LD

echo "0.0005 0 0.0005" >> range_list
echo "0.001 0 0.001" >> range_list
echo "0.0425 0 0.0425" >> range_list
echo "0.05 0 0.05" >> range_list
echo "0.0589 0 0.0589" >> range_list
echo "0.06 0 0.06" >> range_list
echo "0.1 0 0.1" >> range_list
echo "0.2 0 0.2" >> range_list
echo "0.3 0 0.3" >> range_list
echo "0.4 0 0.4" >> range_list
echo "0.5 0 0.5" >> range_list

plink2 --pfile ../SSC_Pseudo_ACE_onekg/ready_to_merge/PRS_pgen/SSC_LD \
      --q-score-range range_list ../SSC_Pseudo_ACE_onekg/ready_to_merge/PRS_pgen/SSC.SNP.pvalue \
      --allow-no-sex \
      --score ../ACE/genetics/prs_analysis/data/GWAS_without_SSC/SSC_ACE.gwas 3 4 6 header \
      --extract ../SSC_Pseudo_ACE_onekg/ready_to_merge/one_kg_LD.valid.snp \
      --threads 8 \
      --out ../SSC_Pseudo_ACE_onekg/ready_to_merge/PRS_pgen/SSC_LD_extract/SSC

plink2 --pfile ../SSC_Pseudo_ACE_onekg/ready_to_merge/PRS_pgen/SSC_LD \
      --q-score-range range_list ../SSC_Pseudo_ACE_onekg/ready_to_merge/PRS_pgen/SSC.SNP.pvalue \
      --allow-no-sex \
      --score ../ACE/genetics/prs_analysis/data/GWAS_without_SSC/SSC_ACE.gwas 3 4 6 header \
      --extract ../SSC_Pseudo_ACE_onekg/ready_to_merge/one_kg_LD.valid.snp \
      --threads 8 \
      --out ../SSC_Pseudo_ACE_onekg/ready_to_merge/PRS_pgen/SSC_LD_extract/SSC

awk 'NR!=1{print $3}' ../SSC_Pseudo_ACE_onekg/ready_to_merge/one_kg_clump.clumped >  ../SSC_Pseudo_ACE_onekg/ready_to_merge/one_kg_LD.valid.snp

#########################################
# Do not work when do not flip the GWAS #
#########################################
plink2 --pfile ../SSC_ASD_Pseudo_Controls/RAW/cohorts \
       --extract ../SSC_Pseudo_ACE_onekg/ready_to_merge/one_kg_LD.valid.snp \
       --exclude ../SSC_Pseudo_ACE_onekg/ready_to_merge/PRS_pgen/SSC_ACE.mismatch \
       --a1-allele ../SSC_Pseudo_ACE_onekg/ready_to_merge/PRS_pgen/SSC_ACE.a1 \
       --keep ../SSC_Pseudo_ACE_onekg/ready_to_merge/PRS_pgen/SSC_FID_IID.txt \
       --make-pgen \
       --out ../SSC_Pseudo_ACE_onekg/ready_to_merge/PRS_pgen/SSC_final

plink2 --pfile ../SSC_Pseudo_ACE_onekg/ready_to_merge/PRS_pgen/SSC_final \
      --q-score-range range_list ../SSC_Pseudo_ACE_onekg/ready_to_merge/PRS_pgen/SSC.SNP.pvalue \
      --allow-no-sex \
      --score ../SSC_Pseudo_ACE_onekg/ready_to_merge/PRS_pgen/SSC_ACE.gwas 3 4 6 header \
      --extract ../SSC_Pseudo_ACE_onekg/ready_to_merge/one_kg_LD.valid.snp \
      --threads 8 \
      --out ../SSC_Pseudo_ACE_onekg/ready_to_merge/PRS_pgen/SSC_final

#############
# Works ACE #
#############
plink2 --pfile ../ACE_raw/ACE_cohort \
       --extract ../SSC_Pseudo_ACE_onekg/ready_to_merge/one_kg_LD.valid.snp \
       --exclude ../SSC_Pseudo_ACE_onekg/ready_to_merge/PRS_pgen/SSC_ACE.mismatch \
       --a1-allele ../SSC_Pseudo_ACE_onekg/ready_to_merge/PRS_pgen/SSC_ACE.a1 \
       --keep ../SSC_Pseudo_ACE_onekg/ready_to_merge/PRS_pgen/ACE_FID_IID.txt \
       --make-pgen \
       --out ../SSC_Pseudo_ACE_onekg/ready_to_merge/PRS_pgen/ACE_final

plink2 --pfile ../SSC_Pseudo_ACE_onekg/ready_to_merge/PRS_pgen/ACE_final \
      --q-score-range range_list ../SSC_Pseudo_ACE_onekg/ready_to_merge/PRS_pgen/SSC_ACE.SNP.pvalue \
      --allow-no-sex \
      --score ../SSC_Pseudo_ACE_onekg/ready_to_merge/PRS_pgen/SSC_ACE.gwas 3 4 6 header \
      --extract ../SSC_Pseudo_ACE_onekg/ready_to_merge/one_kg_LD.valid.snp \
      --threads 8 \
      --out ../SSC_Pseudo_ACE_onekg/ready_to_merge/PRS_pgen/ACE_final

###############
# Export data #
###############
plink2 --pfile ../SSC_Pseudo_ACE_onekg/ready_to_merge/PRS_pgen/SSC_final \
       --recode Av \
       --threads 8 \
       --extract ../SSC_Pseudo_ACE_onekg/ready_to_merge/one_kg_LD.valid.snp \
       --recode-allele ../SSC_Pseudo_ACE_onekg/ready_to_merge/PRS_pgen/SSC_ACE.a1 \
       --keep ../SSC_Pseudo_ACE_onekg/ready_to_merge/PRS_pgen/SSC_FID_IID.txt \
       --out ../CrossModalityLearning/SSC/SSC_newest_LD_50kb

plink2 --pfile ../SSC_Pseudo_ACE_onekg/ready_to_merge/PRS_pgen/ACE_final \
       --extract ../SSC_Pseudo_ACE_onekg/ready_to_merge/one_kg_LD.valid.snp \
       --recode Av \
       --recode-allele ../SSC_Pseudo_ACE_onekg/ready_to_merge/PRS_pgen/SSC_ACE.a1 \
       --threads 8 \
       --out ../CrossModalityLearning/ACE/ACE_newest_LD_50kb

plink2 --pfile ../SSC_Pseudo_ACE_onekg_call_0.2/merge/ACE_final \
       --remove ../SSC_Pseudo_ACE_onekg_call_0.2/ACE/remove_related_samples_new.txt \
       --recode Av \
       --threads 8 \
       --recode-allele ../SSC_Pseudo_ACE_onekg_call_0.2/merge/SSC_ACE.a1 \
       --extract ../SSC_Pseudo_ACE_onekg_call_0.2/merge/one_kg_LD.valid.snp \
       --out ../SSC_Pseudo_ACE_onekg_call_0.2/deep_learning_input/ACE_remove_related_samples_genetics_newest

plink2 --pfile ../SSC_Pseudo_ACE_onekg_call_0.2/merge/ACE_final \
       --recode Av \
       --threads 8 \
       --recode-allele ../SSC_Pseudo_ACE_onekg_call_0.2/merge/SSC_ACE.a1 \
       --extract ../SSC_Pseudo_ACE_onekg_call_0.2/merge/one_kg_LD.valid.snp \
       --out ../SSC_Pseudo_ACE_onekg_call_0.2/deep_learning_input/ACE_with_related_samples_genetics_newest

