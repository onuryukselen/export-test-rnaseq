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


process Bam_Quantify_Module_STAR_salmon_bam_quant {

input:
 val mate
 path gtf
 path genome
 tuple val(name), file(bam)
 val runSalmonBamCount

output:
 path "salmon_${name}"  ,emit:salmon_directory 

container 'quay.io/viascientific/salmon:1.0'

when:
runSalmonBamCount == "yes"

script:
salmon_parameters = task.ext.get("salmon_parameters") != null ? task.ext.get("salmon_parameters") : ""
libType = task.ext.get("lib_type") != null ? task.ext.get("lib_type") : "A"
//. strandedness = meta.single_end ? 'U' : 'IU'
//     if (meta.strandedness == 'forward') {
//         strandedness = meta.single_end ? 'SF' : 'ISF'
//     } else if (meta.strandedness == 'reverse') {
//         strandedness = meta.single_end ? 'SR' : 'ISR'
"""
# filter_gtf_for_genes_in_genome.py --gtf ${gtf} --fasta ${genome} -o genome_filtered_genes.gtf
gffread -F -w transcripts_raw.fa -g ${genome} ${gtf}
cut -d ' ' -f1 transcripts_raw.fa > transcripts.fa
salmon quant -t transcripts.fa --threads $task.cpus --libType=$libType -a $bam  $salmon_parameters  -o salmon_${name} 2> ${name}_error.log



if [ -f salmon_${name}/quant.sf ]; then
  mv salmon_${name}/quant.sf  salmon_${name}/abundance_isoforms.tsv
fi


"""

}

