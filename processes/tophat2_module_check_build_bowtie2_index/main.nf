build_Bowtie2_index = task.ext.get('build_bowtie2_index') != null ? task.ext.get('build_bowtie2_index') : false
bowtie2_build_parameters = task.ext.get('bowtie2_build_parameters') != null ? task.ext.get('bowtie2_build_parameters') : ""

//* autofill
if ($HOSTNAME == "default"){
    $CPU  = 1
    $MEMORY = 30
}
//* platform
//* platform
//* autofill

process Tophat2_Module_Check_Build_Bowtie2_Index {

input:
 path genome
 path gtf

output:
 path "$index"  ,emit:index_bowtie2index 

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

