
process Tophat2_Module_check_Tophat2_files {

input:
 path bowtie2

output:
 path "*/${bowtie2}" ,optional:true  ,emit:bowtie2_bowtie2index 

when:
(params.run_Tophat && (params.run_Tophat == "yes")) || !params.run_Tophat

script:
(cmd, bowtie2) = pathChecker(bowtie2, params.bowtie2_index, "folder")
"""
$cmd
"""
}

