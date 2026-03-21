//If you're using custom genome and gtf please enable build_STAR_index option.
build_STAR_index = params.STAR_Module_Check_Build_STAR_Index.build_STAR_index

//* autofill
if ($HOSTNAME == "default"){
    $CPU  = 16
    $MEMORY = 64
}
//* platform
//* platform
//* autofill

process STAR_Module_Check_Build_STAR_Index {

publishDir params.outdir, mode: 'copy', saveAs: {filename -> if (filename =~ /STARIndex$/) "star_index/$filename"}
input:
 path genome
 path gtf

output:
 path "STARIndex"  ,emit:g264_21_starIndex00_g264_26 

when:
build_STAR_index == true && ((params.run_STAR && (params.run_STAR == "yes")) || !params.run_STAR)

script:
star_build_parameters = params.STAR_Module_Check_Build_STAR_Index.star_build_parameters
index_dir = ""
if (params.star_index.indexOf('/') > -1 && params.star_index.indexOf('s3://') < 0){
	index_dir  = file(params.star_index).getParent()
}
newDirName = "STARIndex" 

// custom parameter defined in conf/base.config file
STAR_custom_build_parameter = params.STAR_custom_build_parameter ?  params.STAR_custom_build_parameter : ""
"""
if [ ! -e "${params.star_index}/SA" ] ; then
    echo "STAR index not found"
    mkdir -p $newDirName 
    STAR --runMode genomeGenerate ${star_build_parameters} ${STAR_custom_build_parameter} --genomeDir $newDirName --genomeFastaFiles ${genome} --sjdbGTFfile ${gtf}
	if [ "${index_dir}" != "" ] ; then
		mkdir -p ${index_dir}
		cp -R $newDirName  ${params.star_index}
	fi
else 
	ln -s ${params.star_index} STARIndex
fi

"""





}

