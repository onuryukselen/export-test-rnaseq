
process Check_and_Build_Module_check_files {

input:
 path gtf
 path genome
 path genomeSizes
 path bed

output:
 path "*/${gtf2}" ,optional:true  ,emit:g245_54_gtfFile01_g247_16 
 path "*/${genome2}" ,optional:true  ,emit:g245_54_genome10_g247_16 
 path "*/${genomeSizes2}" ,optional:true  ,emit:g245_54_genomeSizes24_g248_36 
 path "*/${bed2}" ,optional:true  ,emit:g245_54_bed31_g251_134 

container 'quay.io/viascientific/pipeline_base_image:1.0'
stageInMode 'copy'

script:
(cmd1, gtf2) = pathChecker(gtf, params.gtf, "file")
(cmd2, genome2) = pathChecker(genome, params.genome, "file")
(cmd3, genomeSizes2) = pathChecker(genomeSizes, params.genome_sizes, "file")
(cmd4, bed2) = pathChecker(bed, params.bed, "file")
"""
$cmd1
$cmd2
$cmd3
$cmd4
"""
}

