
process HISAT2_Module_check_Hisat2_files {

input:
 path hisat2

output:
 path "*/${hisat2new}" ,optional:true  ,emit:{hisat2new}_index 

container 'quay.io/viascientific/pipeline_base_image:1.0'
stageInMode 'copy'

when:
(params.run_HISAT2 && (params.run_HISAT2 == "yes")) || !params.run_HISAT2

script:
(cmd, hisat2new) = pathChecker(hisat2, params.hisat2_index, "folder")
"""
$cmd
"""
}

