//* autofill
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

errorStrategy 'ignore'

script:
multiqc_parameters = task.ext.get("multiqc_parameters") != null ? task.ext.get("multiqc_parameters") : ""
"""
multiqc ${multiqc_parameters} -e general_stats -d -dd 2 .
"""

}

