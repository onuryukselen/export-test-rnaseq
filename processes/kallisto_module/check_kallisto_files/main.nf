
process Kallisto_module_check_kallisto_files {

input:
 path kallisto

output:
 path "*/${kallisto2}" ,optional:true  ,emit:{kallisto2}_idx 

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

