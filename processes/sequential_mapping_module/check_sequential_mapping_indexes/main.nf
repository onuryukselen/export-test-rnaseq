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
 path "*/${commondb2}" ,optional:true  ,emit:{commondb2}_directory 
 path "*/${bowtieIndex2}" ,optional:true  ,emit:{bowtie_index2}_bowtie_index 
 path "*/${bowtie2Index2}" ,optional:true  ,emit:{bowtie2_index2}_bowtie2index 
 path "*/${starIndex2}" ,optional:true  ,emit:{star_index2}_star_index 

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

