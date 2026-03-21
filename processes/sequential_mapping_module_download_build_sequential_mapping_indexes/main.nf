download_build_sequential_mapping_indexes = params.Sequential_Mapping_Module_Download_build_sequential_mapping_indexes.download_build_sequential_mapping_indexes

//* autofill
if ($HOSTNAME == "default"){
    $CPU  = 1
    $MEMORY = 50
}
//* platform
//* platform
//* autofill

process Sequential_Mapping_Module_Download_build_sequential_mapping_indexes {

publishDir params.outdir, mode: 'copy', saveAs: {filename -> if (filename =~ /${commondbName}$/) "commondb/$filename"}
input:
 path genome
 path gtf

output:
 path "${commondbName}"  ,emit:g256_47_commondb00_g256_43 
 path "${bowtieIndex}" ,optional:true  ,emit:g256_47_bowtieIndex11_g256_43 
 path "${bowtie2Index}" ,optional:true  ,emit:g256_47_bowtie2index22_g256_43 
 path "${starIndex}" ,optional:true  ,emit:g256_47_starIndex33_g256_43 

when:
download_build_sequential_mapping_indexes == true && params.run_Sequential_Mapping == "yes"

script:
slashCount = params.commondb_source.count("/")
cutDir = slashCount - 3;
commondbSource = !file("${params.commondb}").exists() ? params.commondb_source : params.commondb
commondbName = "commondb"
inputName = file("${params.commondb}").getName().toString()

selectedSeqList = params.Sequential_Mapping_Module_Sequential_Mapping._select_sequence
alignerList = params.Sequential_Mapping_Module_Sequential_Mapping._aligner
genomeIndexes = selectedSeqList.findIndexValues { it ==~ /genome/ }
buildBowtieIndex = alignerList[genomeIndexes].contains("bowtie")
buildBowtie2Index = alignerList[genomeIndexes].contains("bowtie2")
buildSTARIndex = alignerList[genomeIndexes].contains("STAR")

basename = genome.baseName
bowtie2Index = "Bowtie2Index" 
bowtieIndex = "BowtieIndex" 
starIndex = "STARIndex"
bowtie_index_dir = ""
bowtie2_index_dir = ""
star_index_dir = ""
if (params.bowtie_index.indexOf('/') > -1 && params.bowtie_index.indexOf('s3://') < 0){
	bowtie_index_dir  = params.bowtie_index.substring(0, params.bowtie_index.lastIndexOf('/')) 
}
if (params.bowtie2_index.indexOf('/') > -1 && params.bowtie2_index.indexOf('s3://') < 0){
	bowtie2_index_dir  = params.bowtie2_index.substring(0, params.bowtie2_index.lastIndexOf('/')) 
}
if (params.star_index.indexOf('/') > -1 && params.star_index.indexOf('s3://') < 0){
	star_index_dir  = params.star_index.substring(0, params.star_index.lastIndexOf('/')) 
}

"""
if [ ! -e "${params.commondb}" ] ; then
    echo "${params.commondb} not found"
	if [[ "${params.commondb_source}" =~ "s3" ]]; then
		echo "Downloading s3 path from ${params.commondb_source}"
		aws s3 cp --recursive ${params.commondb_source} ${workDir}/${commondbName} && ln -s ${workDir}/${commondbName} ${commondbName}
	elif [[ "${params.commondb_source}" =~ "gs" ]]; then
		echo "Downloading gs path from ${params.commondb_source}"
		gsutil cp -r ${params.commondb_source} ${workDir}/. && ln -s ${workDir}/${commondbName} ${commondbName}
	else
		echo "Downloading commondb with wget"
		wget --no-check-certificate --secure-protocol=TLSv1 -l inf -nc -nH --cut-dirs=$cutDir -R 'index.html*' -r --no-parent --directory-prefix=\$PWD/${commondbName} ${params.commondb_source}
	fi

else 
	ln -s ${params.commondb} ${commondbName}
fi


if [ "${buildBowtie2Index}" == "true" ]; then
	if [ ! -e "${bowtie2_index_dir}/${basename}.rev.1.bt2" ] ; then
    	echo "${bowtie2_index_dir}/${basename}.rev.1.bt2 Bowtie2 index not found"
    	mkdir -p $bowtie2Index && cp $genome $gtf $bowtie2Index/. && cd $bowtie2Index
    	bowtie2-build ${genome} ${basename}
    	cd ..
    	if [ "${bowtie2_index_dir}" != "" ] ; then
			mkdir -p ${bowtie2_index_dir}
			cp -R -n $bowtie2Index  ${bowtie2_index_dir}
		fi
	else 
		ln -s ${bowtie2_index_dir} $bowtie2Index
	fi
fi

if [ "${buildBowtieIndex}" == "true" ]; then
	if [ ! -e "${bowtie_index_dir}/${basename}.rev.2.ebwt" ] ; then
    	echo "${bowtie_index_dir}/${basename}.rev.2.ebwt Bowtie index not found"
    	mkdir -p $bowtieIndex && cp $genome $gtf $bowtieIndex/. && cd $bowtieIndex
    	bowtie-build ${genome} ${basename}
    	cd ..
    	if [ "${bowtie_index_dir}" != "" ] ; then
			mkdir -p ${bowtie_index_dir}
			cp -R -n $bowtieIndex  ${bowtie_index_dir}
		fi
	else 
		ln -s ${bowtie_index_dir} $bowtieIndex
	fi
fi 

if [ "${buildSTARIndex}" == "true" ]; then
	if [ ! -e "${params.star_index}/SA" ] ; then
    	echo "STAR index not found"
    	mkdir -p $starIndex 
    	STAR --runMode genomeGenerate --genomeDir $starIndex --genomeFastaFiles ${genome} --sjdbGTFfile ${gtf}
		if [ "${star_index_dir}" != "" ] ; then
			mkdir -p ${star_index_dir}
			cp -R $starIndex  ${params.star_index}
		fi
	else 
		ln -s ${params.star_index} $starIndex
	fi
fi
"""




}

