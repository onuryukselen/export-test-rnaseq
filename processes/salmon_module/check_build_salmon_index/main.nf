build_Salmon_index = task.ext.get("build_salmon_index") != null ? task.ext.get("build_salmon_index") : false

//* autofill
if ($HOSTNAME == "default"){
    $CPU  = 1
    $MEMORY = 30
}
//* platform
//* platform
//* autofill

process Salmon_module_Check_Build_Salmon_Index {

input:
 path genome
 path gtf

output:
 path "$index"  ,emit:index_folder 

container 'quay.io/viascientific/salmon:1.0'

when:
build_Salmon_index == true && ((params.run_Salmon && (params.run_Salmon == "yes")) || !params.run_Salmon)

script:
index_dir = ""
if (params.salmon_index.indexOf('/') > -1 && params.salmon_index.indexOf('s3://') < 0){
	index_dir = file(params.salmon_index).getParent()
}
index = "SalmonIndex" 
salmon_index_parameters = task.ext.get("salmon_index_parameters") != null ? task.ext.get("salmon_index_parameters") : ""
"""
if [ ! -e "${index_dir}/sa.bin" ] ; then
    echo "${index_dir}/sa.bin Salmon index not found"
    
    # filter_gtf_for_genes_in_genome.py --gtf ${gtf} --fasta ${genome} -o genome_filtered_genes.gtf
    gffread -F -w transcripts_raw.fa -g ${genome} ${gtf}
    cut -d ' ' -f1 transcripts_raw.fa > transcripts.fa

    grep '^>' $genome | cut -d ' ' -f 1 > decoys.txt
    sed -i.bak -e 's/>//g' decoys.txt
    cat transcripts.fa $genome > gentrome.fa
    salmon  index --threads $task.cpus -t gentrome.fa -d decoys.txt $salmon_index_parameters -i ${index}

else 
	ln -s ${index_dir} $index
fi
"""




}

