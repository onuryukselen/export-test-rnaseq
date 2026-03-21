build_Kallisto_index = params.Kallisto_module_Check_Build_Kallisto_Index.build_Kallisto_index

//* autofill
if ($HOSTNAME == "default"){
    $CPU  = 1
    $MEMORY = 30
}
//* platform
//* platform
//* autofill

process Kallisto_module_Check_Build_Kallisto_Index {

publishDir params.outdir, mode: 'copy', saveAs: {filename -> if (filename =~ /$index\/.*.idx$/) "kallisto_index/$filename"}
input:
 path genome
 path gtf

output:
 path "$index/*.idx"  ,emit:g248_32_kallisto_index00_g248_31 

when:
build_Kallisto_index == true && ((params.run_Kallisto && (params.run_Kallisto == "yes")) || !params.run_Kallisto)

script:
index_dir = ""
if (params.kallisto_index.indexOf('/') > -1 && params.kallisto_index.indexOf('s3://') < 0){
	index_dir = file(params.kallisto_index).getParent()
}
index = "KallistoIndex" 

"""
if [ ! -e "${index_dir}/transcripts.idx" ] ; then
    echo "${index_dir}/transcripts.idx Kallisto index not found"
    
    mkdir -p $index && mv $genome $gtf $index/. && cd $index
    filter_gtf_for_genes_in_genome.py --gtf ${gtf} --fasta ${genome} -o genome_filtered_genes.gtf
    gawk '( \$3 ~ /gene/ )' genome_filtered_genes.gtf > new.gtf
    gawk '( \$3 ~ /transcript/ )' genome_filtered_genes.gtf >> new.gtf
    gawk '( \$3 ~ /exon/ && \$7 ~ /+/ )' genome_filtered_genes.gtf | sort -k1,1 -k4,4n >> new.gtf
    gawk '( \$3 ~ /exon/ && \$7 ~ /-/ )' genome_filtered_genes.gtf | sort -k1,1 -k4,4nr >> new.gtf

    
    gffread -F -w transcripts_raw.fa -g ${genome} new.gtf
    cut -d ' ' -f1 transcripts_raw.fa > transcripts.fa
    gzip transcripts.fa
    kallisto index --make-unique -i transcripts.idx transcripts.fa.gz
    
else 
	ln -s ${index_dir} $index
fi
"""



}

