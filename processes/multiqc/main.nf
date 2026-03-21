//* autofill
//* platform
//* platform
//* autofill

process MultiQC {

publishDir params.outdir, mode: 'copy', saveAs: {filename -> if (filename =~ /multiqc_report.html$/) "multiqc/$filename"}
input:
 path "tophat/*"
 path "rsem/*"
 path "star/*"
 path "fastqc/*"
 path "sequential_mapping/*"
 path "rseqc_tophat/*"
 path "rseqc_rsem/*"
 path "rseqc_star/*"
 path "rseqc_hisat/*"
 path "kallisto/*"
 path "rseqc_kallisto/*"
 path "after_adapter_removal/*"

output:
 path "multiqc_report.html" ,optional:true  ,emit:multiqc_report_html 

errorStrategy 'ignore'

script:
multiqc_parameters = params.MultiQC.multiqc_parameters
"""
multiqc ${multiqc_parameters} -e general_stats -d -dd 2 .
"""

}

