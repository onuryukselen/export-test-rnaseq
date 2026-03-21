build_Hisat2_index = params.HISAT2_Module_Check_Build_Hisat2_Index.build_Hisat2_index
//* autofill
if ($HOSTNAME == "default"){
    $CPU  = 5
    $MEMORY = 200
}
//* platform
//* platform
//* autofill

process HISAT2_Module_Check_Build_Hisat2_Index {

publishDir params.outdir, mode: 'copy', saveAs: {filename -> if (filename =~ /$index$/) "hisat2_index/$filename"}
input:
 path genome
 path gtf

output:
 path "$index"  ,emit:g249_16_hisat2Index00_g249_15 

when:
build_Hisat2_index == true && ((params.run_HISAT2 && (params.run_HISAT2 == "yes")) || !params.run_HISAT2)

script:
hisat2_build_parameters = params.HISAT2_Module_Check_Build_Hisat2_Index.hisat2_build_parameters
basename = genome.baseName
basenameGTF = gtf.baseName
index_dir = ""
if (params.hisat2_index.indexOf('/') > -1 && params.hisat2_index.indexOf('s3://') < 0){
	index_dir  = file(params.hisat2_index).getParent()
}
index = "Hisat2Index" 

extract_splice_sites = "hisat2_extract_splice_sites.py ${gtf} > ${basenameGTF}.hisat2_splice_sites.txt"
extract_exons = "hisat2_extract_exons.py ${gtf}> ${basenameGTF}.hisat2_exons.txt"
ss = "--ss ${basenameGTF}.hisat2_splice_sites.txt"
exon = "--exon ${basenameGTF}.hisat2_exons.txt"

"""
if [ ! -e "${index_dir}/${basename}.8.ht2" ] ; then
    echo "${index_dir}/${basename}.8.ht2 Hisat2 index not found"
    
    mkdir -p $index && mv $genome $gtf $index/. && cd $index
    $extract_splice_sites
    $extract_exons
    hisat2-build ${hisat2_build_parameters} $ss $exon ${genome} ${basename}
else 
	ln -s ${index_dir} $index
fi
"""




}

