//If you're using custom genome and gtf please enable build_RSEM_index option.
build_RSEM_index = params.RSEM_module_Check_Build_Rsem_Index.build_RSEM_index

//* autofill
if ($HOSTNAME == "default"){
    $CPU  = 16
    $MEMORY = 100
}
//* platform
//* platform
//* autofill

process RSEM_module_Check_Build_Rsem_Index {

publishDir params.outdir, mode: 'copy', saveAs: {filename -> if (filename =~ /${index}$/) "rsem_index/$filename"}
input:
 path genome
 path gtf

output:
 path "${index}"  ,emit:g250_31_rsemIndex00_g250_32 

when:
build_RSEM_index == true && ((params.run_RSEM && (params.run_RSEM == "yes")) || !params.run_RSEM)

script:
transcript_to_gene_map = params.RSEM_module_Check_Build_Rsem_Index.transcript_to_gene_map
RSEM_build_parameters = params.RSEM_module_Check_Build_Rsem_Index.RSEM_build_parameters

transcript_to_gene_mapText = ""
if (transcript_to_gene_map?.trim()){
    transcript_to_gene_mapText = "--transcript-to-gene-map " + transcript_to_gene_map
}
RSEM_reference_type = params.RSEM_module_RSEM.RSEM_reference_type
basename = genome.baseName

indexType = ""
index = ""
index_dir = ""
if (RSEM_reference_type == 'bowtie'){
	indexType = "--bowtie "
	index = "RSEM_ref_Bowtie" 
	if (params.rsem_ref_using_bowtie_index.indexOf('/') > -1 && params.rsem_ref_using_bowtie_index.indexOf('s3://') < 0){
		index_dir = params.rsem_ref_using_bowtie_index
	}
} else if (RSEM_reference_type == 'bowtie2'){
	indexType = "--bowtie2 "
	index = "RSEM_ref_Bowtie2" 
	if (params.rsem_ref_using_bowtie2_index.indexOf('/') > -1 && params.rsem_ref_using_bowtie2_index.indexOf('s3://') < 0){
		index_dir = params.rsem_ref_using_bowtie2_index
	}
} else if (RSEM_reference_type == 'star'){
	indexType = "--star "
	index = "RSEM_ref_STAR" 
	if (params.rsem_ref_using_star_index.indexOf('/') > -1 && params.rsem_ref_using_star_index.indexOf('s3://') < 0){
		index_dir = params.rsem_ref_using_star_index
	}
}

"""
if [ ! -e "${index_dir}/${basename}.ti" ] ; then
    echo "${index_dir}/${basename}.ti RSEM index not found"
    
    mkdir -p $index && mv $genome $gtf $index/. && cd $index
    rsem-prepare-reference ${RSEM_build_parameters} --gtf ${gtf} ${transcript_to_gene_mapText} ${indexType} ${genome} ${basename}
    cd ..
    if [ "${index_dir}" != "" ] ; then
		mkdir -p ${index_dir}
		cp -R -n $index  ${index_dir}
	fi
else 
	ln -s ${index_dir} $index
fi
"""

}

