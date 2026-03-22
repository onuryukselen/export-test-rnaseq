//* params.salmon_index =  ""  //* @input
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


process Salmon_module_salmon_quant {

input:
 val mate
 tuple val(name), file(reads)
 path salmon_index
 path gtf
 path genome_sizes
 path genome

output:
 path "salmon_${name}"  ,emit:salmon_directory 
 tuple val(name), file("*.bam") ,optional:true  ,emit:bam 
 path "*.bam.bai" ,optional:true  ,emit:bam_bai 

container 'quay.io/viascientific/salmon:1.0'

when:
(params.run_Salmon && (params.run_Salmon == "yes")) || !params.run_Salmon

script:
salmon_parameters = task.ext.get("salmon_parameters") != null ? task.ext.get("salmon_parameters") : ""
input_reads = mate == "single" ? "-r $reads" : "-1 ${reads[0]} -2 ${reads[1]}"
libType = task.ext.get("lib_type") != null ? task.ext.get("lib_type") : "A"
//. strandedness = meta.single_end ? 'U' : 'IU'
//     if (meta.strandedness == 'forward') {
//         strandedness = meta.single_end ? 'SF' : 'ISF'
//     } else if (meta.strandedness == 'reverse') {
//         strandedness = meta.single_end ? 'SR' : 'ISR'
"""
# --writeQualities added to support picard CollectMultipleMetrics
salmon quant --geneMap $gtf --threads $task.cpus --libType=$libType --index $salmon_index $input_reads  $salmon_parameters --writeMappings=${name}.sam --writeQualities -o salmon_${name}


if ls ${name}.sam 1> /dev/null 2>&1; then
	samtools view -S -F 4 -b ${name}.sam > ${name}_clean.bam
    samtools sort -o ${name}_sorted.bam ${name}_clean.bam && samtools index ${name}_sorted.bam
    rm ${name}_clean.bam ${name}.sam
fi


if [ -f salmon_${name}/quant.sf ]; then
  mv salmon_${name}/quant.sf  salmon_${name}/abundance_isoforms.tsv
fi


"""

}

