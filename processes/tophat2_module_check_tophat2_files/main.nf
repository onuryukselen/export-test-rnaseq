
process Tophat2_Module_check_Tophat2_files {

input:
 path bowtie2

output:
 path "*/${bowtie2}" ,optional:true  ,emit:g247_18_bowtie2index02_g247_14 

when:
(params.run_Tophat && (params.run_Tophat == "yes")) || !params.run_Tophat

script:
(cmd, bowtie2) = pathChecker(bowtie2, params.bowtie2_index, "folder")
"""
$cmd
"""
}

