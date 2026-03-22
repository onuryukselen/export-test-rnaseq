
process Salmon_module_check_Salmon_files {

input:
 path salmon

output:
 path "*/${salmon2}" ,optional:true  ,emit:{salmon2}_folder 

container 'quay.io/viascientific/pipeline_base_image:1.0'
stageInMode 'copy'

when:
(params.run_Salmon && (params.run_Salmon == "yes")) || !params.run_Salmon

script:
(cmd, salmon2) = pathChecker(salmon, params.salmon_index, "folder")
"""
$cmd
"""
}

