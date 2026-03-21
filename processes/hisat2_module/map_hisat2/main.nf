//* params.hisat2_index =  ""  //* @input


//* autofill
if ($HOSTNAME == "default"){
    $CPU  = 3
    $MEMORY = 32
}
//* platform
//* platform
//* autofill

process HISAT2_Module_Map_HISAT2 {

input:
 val mate
 tuple val(name), file(reads)
 path hisat2index

output:
 tuple val(name), file("${newName}.bam")  ,emit:val_name)_file_{new_name}_bam_)_bam 
 tuple val(name), file("${newName}.align_summary.txt")  ,emit:val_name)_file_{new_name}_align_summary_txt_)_txt 
 tuple val(name), file("${newName}.flagstat.txt")  ,emit:val_name)_file_{new_name}_flagstat_txt_)_out 

when:
(params.run_HISAT2 && (params.run_HISAT2 == "yes")) || !params.run_HISAT2

script:
HISAT2_parameters = task.ext.get("hisat2_parameters") != null ? task.ext.get("hisat2_parameters") : "-p 4"
nameAll = reads.toString()
nameArray = nameAll.split(' ')
file2 = ""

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

"""
basename=\$(basename ${hisat2index}/*.8.ht2 | cut -d. -f1)
$runGzip
if [ "${mate}" == "pair" ]; then
    hisat2 ${HISAT2_parameters} -x ${hisat2index}/\${basename} -1 ${file1} -2 ${file2} -S ${newName}.sam &> ${newName}.align_summary.txt
else
    hisat2 ${HISAT2_parameters} -x ${hisat2index}/\${basename} -U ${file1} -S ${newName}.sam &> ${newName}.align_summary.txt
fi
samtools view -bS ${newName}.sam > ${newName}.bam
samtools flagstat ${newName}.bam > ${newName}.flagstat.txt
"""

}

