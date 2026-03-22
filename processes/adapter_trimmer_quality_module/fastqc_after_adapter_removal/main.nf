//* autofill
if ($HOSTNAME == "default"){
    $CPU  = 1
    $MEMORY = 10
}
//* platform
//* platform
//* autofill

process Adapter_Trimmer_Quality_Module_FastQC_after_Adapter_Removal {

input:
 tuple val(name), file(reads)

output:
 path '*.{html,zip}'  ,emit:*_{html_zip}_html 

when:
(params.run_FastQC && params.run_FastQC == "yes" && params.run_Adapter_Removal && params.run_Adapter_Removal == "yes")

script:
"""
fastqc ${reads} 
"""
}

