//* autofill
if ($HOSTNAME == "default"){
    $CPU  = 1
    $MEMORY = 12
}
//* platform
//* platform
//* autofill

process MultiQC {

input:
 path "tophat/*"
 path "rsem/*"
 path "star/*"
 path "hisat/*"
 path "fastqc/*"
 path "sequential_mapping/*"
 path "rseqc_tophat/*"
 path "rseqc_rsem/*"
 path "rseqc_star/*"
 path "rseqc_hisat/*"
 path "macs/*"
 path "rseqc_bowtie/*"
 path "bowtie/*"
 path "kallisto/*"
 path "rseqc_kallisto/*"
 path "after_adapter_removal/*"
 path "salmon/*"
 path "salmon_bam_count/*"

output:
 path "multiqc_report.html" ,optional:true  ,emit:multiqc_report_html 

container 'quay.io/biocontainers/multiqc:1.21--pyhdfd78af_0'

script:
multiqc_parameters = task.ext.get("multiqc_parameters") != null ? task.ext.get("multiqc_parameters") : "-e general_stats"
"""
multiqc ${multiqc_parameters}  -d -dd 2 .
"""

}

