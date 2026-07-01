configfile: "config.yaml"
SAMPLES = config["samples"]

rule all:
    input:
        expand("results/trimmed/{sample}.fastq.gz", sample=SAMPLES),
        expand("results/fastqc/{sample}_fastqc.html", sample=SAMPLES),
        "results/multiqc_report.html"

rule fastp:
    input:
        "data/{sample}.fastq.gz"
    output:
        "results/trimmed/{sample}.fastq.gz"
    shell:
        """
        mkdir -p results/trimmed
        fastp -i {input} -o {output}
        """

rule fastqc:
    input:
        "results/trimmed/{sample}.fastq.gz"
    output:
        html="results/fastqc/{sample}_fastqc.html",
        zip="results/fastqc/{sample}_fastqc.zip"
    shell:
        """
        mkdir -p results/fastqc
        fastqc {input} -o results/fastqc
        """

rule multiqc:
    input:
        expand("results/fastqc/{sample}_fastqc.html", sample=SAMPLES)
    output:
        "results/multiqc_report.html"
    shell:
        """
        multiqc results/fastqc -o results
        """