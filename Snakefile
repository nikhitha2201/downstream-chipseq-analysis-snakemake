MysteryFactorX = "https://huggingface.co/datasets/funlab/applied-genomics/resolve/main/chipseq/MysteryFactorX_ChIPseq_mm10.bed"

igv_peaks = ["H3K4me3", "H3K27me3"]


rule all:
    input:
        "scripts/igv.html",
        "results/MysteryFactorX_ChIPseq_mm10_meme",
        "results/overlap_counts.txt",


# dataset download
rule mickelson2007_BigWig:
    output:
        expand("data/ES_{peaks}_IP.bigWig", peaks=igv_peaks),
    shell:
        """
        wget https://huggingface.co/datasets/funlab/mikkelsen_2007/blob/main/bowtie2/mergedLibrary/bigwig/ES_H3K27me3_IP.bigWig &&
        wget https://huggingface.co/datasets/funlab/mikkelsen_2007/blob/main/bowtie2/mergedLibrary/bigwig/ES_H3K4me3_IP.bigWig 
        """


rule mickelson2007_genome:
    output:
        "data/genome.fa",
    shell:
        """
        wget https://huggingface.co/datasets/funlab/mikkelsen_2007/resolve/main/genome/genome.fa
        """


rule mickelson2007_bed:
    output:
        expand("data/{peaks}.consensus_peaks.bed", peaks=igv_peaks),
    shell:
        """
        wget https://huggingface.co/datasets/funlab/mikkelsen_2007/blob/main/bowtie2/mergedLibrary/consensusPeaks/ES_H3K27me3_IP.consensus_peaks.bed &&
        wget https://huggingface.co/datasets/funlab/mikkelsen_2007/blob/main/bowtie2/mergedLibrary/consensusPeaks/ES_H3K4me3_IP.consensus_peaks.bed
        """


rule MysteryFactorX_regions:
    output:
        storage(MysteryFactorX),


# Reproducing Figure 1 from Mikkelsen '07 using IGV


rule igv:
    input:
        bed=storage(MysteryFactorX),
        bigwig=expand("data/ES_{peaks}_IP.bigWig", peaks=igv_peaks),
    output:
        html="scripts/igv.html",
    shell:
        """
        python -c "import webbrowser; webbrowser.open_new_tab('{output.html}')"
        """


# motif analysis on the MysteryFactorX Regions
##the fasta sequences from the MysteryFactorX regions
rule MysteryFactorX_fasta:
    input:
        mysteryFactorX=storage(MysteryFactorX),  # Adjust the path as necessary
        genome="data/genome.fa",
    output:
        fasta="data/MysteryFactorX.fa",
    shell:
        "bedtools getfasta -fi {input.genome} -bed {input.mysteryFactorX} -fo {output.fasta}"


##run meme-chip on the fasta sequences
rule motif_analysis:
    input:
        fasta="data/MysteryFactorX.fa",
    output:
        "results/MysteryFactorX_ChIPseq_mm10_meme",
    shell:
        """
        meme-chip -maxw 10 -minw 5 -o {output} {input.fasta}
        """


# MysteryFactorX regions overlap with H3K4me3 peaks


rule bedtools_overlap_counts:
    input:
        mysteryFactorX=storage(MysteryFactorX),
        bigwig=expand("data/{peaks}.consensus_peaks.bed", peaks=igv_peaks),
    output:
        "results/overlap_counts.txt",
    shell:
        """
        for peak_file in {input.bigwig}; do
            peak_name=$(basename $peak_file .consensus_peaks.bed)
            echo "Overlaps with $peak_name peaks:" >> {output}
            bedtools intersect -a {input.mysteryFactorX} -b $peak_file -wa | wc -l >> {output}
        done

        """


# Generate the DAG


rule generate_dag:
    input:
        "Snakefile",
    output:
        "dag.svg",
    shell:
        "snakemake --dag | dot -Tsvg > {output}"
