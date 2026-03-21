build_Bowtie2_index = params.Tophat2_Module_Check_Build_Bowtie2_Index.build_Bowtie2_index
bowtie2_build_parameters = params.Tophat2_Module_Check_Build_Bowtie2_Index.bowtie2_build_parameters

//* autofill
if ($HOSTNAME == "default"){
    $CPU  = 1
    $MEMORY = 30
}
//* platform
//* platform
//* autofill

process Tophat2_Module_Check_Build_Bowtie2_Index {

publishDir params.outdir, mode: 'copy', saveAs: {filename -> if (filename =~ /$index$/) "tophat2_index/$filename"}
input:
 path genome
 path gtf

output:
 path "$index"  ,emit:g247_16_bowtie2index00_g247_18 

when:
build_Bowtie2_index == true && ((params.run_Tophat && (params.run_Tophat == "yes")) || !params.run_Tophat)

script:
basename = genome.baseName
index_dir = ""
if (params.bowtie2_index.indexOf('/') > -1 && params.bowtie2_index.indexOf('s3://') < 0){
	index_dir  = file(params.bowtie2_index).getParent()
}
index = "Bowtie2Index" 

"""
if [ ! -e "${index_dir}/${basename}.rev.1.bt2" ] ; then
    echo "${index_dir}/${basename}.rev.1.bt2 Bowtie2 index not found"
    
    mkdir -p $index && mv $genome $gtf $index/. && cd $index
    bowtie2-build ${bowtie2_build_parameters} ${genome} ${basename}
    if [ "${index_dir}" != "" ] ; then
    	cd ..
		mkdir -p ${index_dir}
		cp -R -n $index  ${index_dir}
	fi
else 
	ln -s ${index_dir} $index
fi
"""



}

