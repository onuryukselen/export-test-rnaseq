//* params.gtf =  ""  //* @input
//* params.genome =  ""  //* @input
//* params.commondb =  ""  //* @input

process Sequential_Mapping_Module_Check_Sequential_Mapping_Indexes {

input:
 path commondb
 path bowtieIndex
 path bowtie2Index
 path starIndex

output:
 path "*/${commondb2}" ,optional:true  ,emit:g256_43_commondb02_g256_46 
 path "*/${bowtieIndex2}" ,optional:true  ,emit:g256_43_bowtieIndex13_g256_46 
 path "*/${bowtie2Index2}" ,optional:true  ,emit:g256_43_bowtie2index24_g256_46 
 path "*/${starIndex2}" ,optional:true  ,emit:g256_43_starIndex35_g256_46 

container 'quay.io/viascientific/pipeline_base_image:1.0'
stageInMode 'copy'

when:
params.run_Sequential_Mapping  == "yes"

script:
(cmd1, commondb2) = pathChecker(commondb, params.commondb, "folder")
(cmd2, bowtieIndex2) = pathChecker(bowtieIndex, params.bowtie_index, "folder")
(cmd3, bowtie2Index2) = pathChecker(bowtie2Index, params.bowtie2_index, "folder")
(cmd4, starIndex2) = pathChecker(starIndex, params.star_index, "folder")
"""
$cmd1
$cmd2
$cmd3
$cmd4
"""
}

