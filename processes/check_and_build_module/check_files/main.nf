
process Check_and_Build_Module_check_files {

input:
 path gtf
 path genome
 path genomeSizes
 path bed

output:
 path "*/${gtf2}" ,optional:true  ,emit:{gtf2}_gtf 
 path "*/${genome2}" ,optional:true  ,emit:{genome2}_fasta 
 path "*/${genomeSizes2}" ,optional:true  ,emit:{genome_sizes2}_sizes 
 path "*/${bed2}" ,optional:true  ,emit:{bed2}_bed 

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

