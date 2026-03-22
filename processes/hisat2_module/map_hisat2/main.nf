//* params.hisat2_index =  ""  //* @input


//* autofill
if ($HOSTNAME == "default"){
    $CPU  = 4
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
 tuple val(name), file("*.bam")  ,emit:*_bam 
 tuple val(name), file("*.align_summary.txt")  ,emit:*_align_summary_txt 
 tuple val(name), file("*.flagstat.txt")  ,emit:*_flagstat_txt_out 

when:
(params.run_HISAT2 && (params.run_HISAT2 == "yes")) || !params.run_HISAT2

script:
HISAT2_parameters = task.ext.get("hisat2_parameters") != null ? task.ext.get("hisat2_parameters") : "-p 4"
nameAll = reads.toString()
nameArray = nameAll.split(' ')
file2 = ""
if (nameAll.contains('.gz')) {
    file1 =  nameArray[0]
    if (mate == "pair") {file2 =  nameArray[1] }
} 

"""
basename=\$(basename ${hisat2index}/*.8.ht2 | cut -d. -f1)
if [ "${mate}" == "pair" ]; then
    hisat2 ${HISAT2_parameters} -x ${hisat2index}/\${basename} -1 ${file1} -2 ${file2} -S ${name}.sam &> ${name}.align_summary.txt
else
    hisat2 ${HISAT2_parameters} -x ${hisat2index}/\${basename} -U ${file1} -S ${name}.sam &> ${name}.align_summary.txt
fi
samtools view -bS ${name}.sam > ${name}.bam
rm ${name}.sam
samtools flagstat ${name}.bam > ${name}.flagstat.txt
"""

}

