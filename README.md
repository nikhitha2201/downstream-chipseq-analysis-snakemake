[![Review Assignment Due Date](https://classroom.github.com/assets/deadline-readme-button-22041afd0340ce965d47ae6ef1cefeee28c7c493a6346c4f15d667ab976d596c.svg)](https://classroom.github.com/a/poR--rLb)

# Downstream ChIP-Seq Analysis

[Assignment Docs](https://applied-genomics.dev/course/week_07/assignment/)

## Questions

### Reproduction of Figure 1 in Mikkelsen '07

![alt text](image-2.png)

### Motif analysis on the MysteryFactorX Regions

![alt text](image-3.png)

### What TF might the MysteryFactorX be?

CTCF transcription-factor

### How many MysteryFactorX regions overlap with H3K4me3 peaks?

7543

### How many MysteryFactorX regions overlap with H3K27me3 peaks?

28

##steps to reproduce analysis

## Steps to Reproduce Analysis

1. Clone the repository:
    ```
    git clone https://github.com/Applied-Genomics-UTD/downstream-chip-seq-analysis-nikhitha2201
    ```
2. install tools:
    ```
   conda env update --file environment.yml --prune
   ```
3. Activate the environment:
   ```
   conda activate chipseq-smk
   ```

2. Navigate to the project directory:
    ```
    cd snakefile
    ```

3. Run snakemake:
    ```
    snakemake --cores <num-cores> all
    ```

4. workflow steps:
    ![alt text](dag.svg)
 

