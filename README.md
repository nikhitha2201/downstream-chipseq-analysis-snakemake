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
 

