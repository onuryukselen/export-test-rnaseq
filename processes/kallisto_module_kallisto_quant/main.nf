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

output:
 path "kallisto_${name}"  ,emit:kallisto_{name}_directory 
 tuple val(name), file("*.bam") ,optional:true  ,emit:val_name)_file_*_bam_)_bam 
 path "*.bam.bai" ,optional:true  ,emit:bam_bai 

when:
(params.run_Kallisto && (params.run_Kallisto == "yes")) || !params.run_Kallisto

script:
nameAll = reads.toString()
nameArray = nameAll.split(' ')
def file2;

if (nameAll.contains('.gz')) {
    newName =  nameArray[0] - ~/(\.fastq.gz)?(\.fq.gz)?$/
    file1 =  nameArray[0] - '.gz' 
    if (mate == "pair") {file2 =  nameArray[1] - '.gz'}
    runGzip = "ls *.gz | xargs -i echo gzip -df {} | sh"
} else {
    newName =  nameArray[0] - ~/(\.fastq)?(\.fq)?$/
    file1 =  nameArray[0]
    if (mate == "pair") {file2 =  nameArray[1]}
    runGzip = ''
}
single_or_paired_end_reads = task.ext.get('single_or_paired_end_reads') != null ? task.ext.get('single_or_paired_end_reads') : "pair"
fragment_length = task.ext.get('fragment_length') != null ? task.ext.get('fragment_length') : "200"
standard_deviation = task.ext.get('standard_deviation') != null ? task.ext.get('standard_deviation') : "30"

kallisto_parameters = task.ext.get('kallisto_parameters') != null ? task.ext.get('kallisto_parameters') : "--threads 4"
genomebam = task.ext.get('genomebam') != null ? task.ext.get('genomebam') : "true"

genomebamText = (genomebam.toString() != "false") ? "--genomebam --gtf _${gtf} --chromosomes ${genome_sizes}" : ""
fragment_lengthText = (fragment_length.toString() != "" && single_or_paired_end_reads.toString() == "single") ? "-l ${fragment_length}" : ""
standard_deviationText = (standard_deviation.toString() != "" && single_or_paired_end_reads.toString() == "single") ? "-s ${standard_deviation}" : ""
"""
$runGzip
if [[ \$(awk '{print \$3}' ${gtf} | grep -c transcript) -le 1 ]]; then
    echo "transcript entries are not found in gtf file. gffread will add transcript entries."
    gffread -E --keep-genes ${gtf} -T -o- >_${gtf} 2>gffread.log
else
    ln -s ${gtf} _${gtf}
fi


mkdir -p kallisto_${name}
if [ "${mate}" == "pair" ]; then
    kallisto quant ${kallisto_parameters} -i ${kallisto_index} ${genomebamText} -o kallisto_${name} ${file1} ${file2} > kallisto_${name}/kallisto.log 2>&1
else
    kallisto quant --single ${kallisto_parameters} ${fragment_lengthText} ${standard_deviationText}  -i ${kallisto_index} ${genomebamText} -o kallisto_${name} ${file1} > kallisto_${name}/kallisto.log 2>&1
fi


if ls kallisto_${name}/*.bam 1> /dev/null 2>&1; then
    mv kallisto_${name}/*.bam  ${name}.bam
fi
if ls kallisto_${name}/*.bam.bai 1> /dev/null 2>&1; then
    mv kallisto_${name}/*.bam.bai  ${name}.bam.bai
fi

if [ -f kallisto_${name}/abundance.tsv ]; then
   mv kallisto_${name}/abundance.tsv  kallisto_${name}/abundance_isoforms.tsv
fi



"""

}

