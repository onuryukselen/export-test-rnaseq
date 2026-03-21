
process Kallisto_module_check_kallisto_files {

input:
 path kallisto

output:
 path "*/${kallisto2}" ,optional:true  ,emit:g248_31_kallisto_index02_g248_36 

container 'quay.io/viascientific/pipeline_base_image:1.0'
stageInMode 'copy'

when:
(params.run_Kallisto && (params.run_Kallisto == "yes")) || !params.run_Kallisto

script:
(cmd, kallisto2) = pathChecker(kallisto, params.kallisto_index, "file")
"""
$cmd
"""
}

