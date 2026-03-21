
process RSEM_module_check_RSEM_files {

input:
 path rsem

output:
 path "*/${rsem2}" ,optional:true  ,emit:g250_32_rsemIndex02_g250_26 

container 'quay.io/viascientific/pipeline_base_image:1.0'
stageInMode 'copy'

when:
(params.run_RSEM && (params.run_RSEM == "yes")) || !params.run_RSEM

script:
RSEM_reference_type = ''
if (params.RSEM && params.RSEM.RSEM_reference_type){
	RSEM_reference_type = params.RSEM.RSEM_reference_type		
} else if (params.RSEM_module_RSEM && params.RSEM_module_RSEM.RSEM_reference_type){
	RSEM_reference_type = params.RSEM_module_RSEM.RSEM_reference_type
}

if (RSEM_reference_type == 'bowtie'){
	systemInput = params.rsem_ref_using_bowtie_index
} else if (RSEM_reference_type == 'bowtie2'){
	systemInput = params.rsem_ref_using_bowtie2_index
} else if (RSEM_reference_type == 'star'){
	systemInput = params.rsem_ref_using_star_index
}	

	
(cmd, rsem2) = pathChecker(rsem, systemInput, "folder")
"""
$cmd
"""
}

