//* params.kallisto_index =  ""  //* @input
//* params.genome_sizes =  ""  //* @input
//* params.gtf =  ""  //* @input
//* @style @multicolumn:{fragment_length,standard_deviation} @condition:{single_or_paired_end_reads="single", fragment_length,standard_deviation}, {single_or_paired_end_reads="pair"}


//* autofill
if ($HOSTNAME == "default"){
    $CPU  = 4
    $MEMORY = 20 
}
//* platform
//* platform
//* autofill


process Kallisto_module_kallisto_quant {

input:
 val mate
 tuple val(name), file(reads)
 path kallisto_index
 path gtf
 path genome_sizes
 path genome

output:
 path "kallisto_${name}"  ,emit:kallisto_directory 
 tuple val(name), file("*.bam") ,optional:true  ,emit:bam 
 path "*.bam.bai" ,optional:true  ,emit:bam_bai 

when:
(params.run_Kallisto && (params.run_Kallisto == "yes")) || !params.run_Kallisto

script:

single_or_paired_end_reads = task.ext.get("single_or_paired_end_reads") != null ? task.ext.get("single_or_paired_end_reads") : "pair"
fragment_length = task.ext.get("fragment_length") != null ? task.ext.get("fragment_length") : "200"
standard_deviation = task.ext.get("standard_deviation") != null ? task.ext.get("standard_deviation") : "30"

kallisto_parameters = task.ext.get("kallisto_parameters") != null ? task.ext.get("kallisto_parameters") : "--threads 4"
genomebam = task.ext.get("genomebam") != null ? task.ext.get("genomebam") : "true"

genomebamText = (genomebam.toString() != "false") ? "--genomebam --gtf _${gtf} --chromosomes ${genome_sizes}" : ""
fragment_lengthText = (fragment_length.toString() != "" && mate == "single") ? "-l ${fragment_length}" : ""
standard_deviationText = (standard_deviation.toString() != "" && mate == "single") ? "-s ${standard_deviation}" : ""
"""
filter_gtf_for_genes_in_genome.py --gtf ${gtf} --fasta ${genome} -o genome_filtered_genes.gtf	
gawk '( \$3 ~ /gene/ )' genome_filtered_genes.gtf > new.gtf	
gawk '( \$3 ~ /transcript/ )' genome_filtered_genes.gtf >> new.gtf	
gawk '( \$3 ~ /exon/ && \$7 ~ /+/ )' genome_filtered_genes.gtf | sort -k1,1 -k4,4n >> new.gtf	
gawk '( \$3 ~ /exon/ && \$7 ~ /-/ )' genome_filtered_genes.gtf | sort -k1,1 -k4,4nr >> new.gtf

if [[ \$(awk '{print \$3}' new.gtf | grep -c transcript) -le 1 ]]; then
    echo "transcript entries are not found in gtf file. gffread will add transcript entries."
    gffread -E --keep-genes new.gtf -T -o- >_${gtf} 2>gffread.log
else
    ln -s new.gtf _${gtf}
fi


mkdir -p kallisto_${name}
if [ "${mate}" == "pair" ]; then
    kallisto quant ${kallisto_parameters} -i ${kallisto_index} ${genomebamText} -o kallisto_${name} ${reads}  > kallisto_${name}/kallisto.log 2>&1
else
    kallisto quant --single ${kallisto_parameters} ${fragment_lengthText} ${standard_deviationText}  -i ${kallisto_index} ${genomebamText} -o kallisto_${name} ${reads} > kallisto_${name}/kallisto.log 2>&1
fi


if ls kallisto_${name}/*.bam 1> /dev/null 2>&1; then
    mv kallisto_${name}/*.bam  ${name}.bam
    samtools view -b -F 4  ${name}.bam -o  ${name}_clean.bam	
    samtools sort -o ${name}_sorted.bam ${name}_clean.bam && samtools index ${name}_sorted.bam
    rm ${name}_clean.bam ${name}.bam
fi
if ls kallisto_${name}/*.bam.bai 1> /dev/null 2>&1; then
    rm -r kallisto_${name}/*.bam.bai 
fi

if [ -f kallisto_${name}/abundance.tsv ]; then
   mv kallisto_${name}/abundance.tsv  kallisto_${name}/abundance_isoforms.tsv
fi



"""

}

