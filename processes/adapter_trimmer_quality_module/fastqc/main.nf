
//* autofill
if ($HOSTNAME == "default"){
    $CPU  = 1
    $MEMORY = 10
}
//* platform
//* platform
//* autofill

process Adapter_Trimmer_Quality_Module_FastQC {

input:
 val mate
 tuple val(name), file(reads)

output:
 path '*.{html,zip}'  ,emit:html_zip_html 

when:
(params.run_FastQC && (params.run_FastQC == "yes"))

script:
"""
fastqc ${reads} 
"""
}

