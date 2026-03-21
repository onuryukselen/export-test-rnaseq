//* params.bowtie2_index =  ""  //* @input
//* params.gtf =  ""  //* @input


//* autofill
if ($HOSTNAME == "default"){
    $CPU  = 3
    $MEMORY = 24
}
//* platform
//* platform
//* autofill

process Tophat2_Module_Map_Tophat2 {

input:
 val mate
 tuple val(name), file(reads)
 path bowtie2_index
 path gtf

output:
 tuple val(name), file("${newName}.bam")  ,emit:val_name)_file_{new_name}_bam_)_bam 
 tuple val(name), file("${newName}_unmapped.bam")  ,emit:val_name)_file_{new_name}_unmapped_bam_)_bam 
 tuple val(name), file("${newName}_align_summary.txt")  ,emit:val_name)_file_{new_name}_align_summary_txt_)_txt 

errorStrategy 'retry'

when:
(params.run_Tophat && (params.run_Tophat == "yes")) || !params.run_Tophat

script:
tophat2_parameters = task.ext.get("tophat2_parameters") != null ? task.ext.get("tophat2_parameters") : "-p 4"
nameAll = reads.toString()
nameArray = nameAll.split(' ')

if (nameAll.contains('.gz')) {
    newName =  nameArray[0] - ~/(\.fastq.gz)?(\.fq.gz)?$/
    file =  nameAll - '.gz' - '.gz'
    runGzip = "ls *.gz | xargs -i echo gzip -df {} | sh"
} else {
    newName =  nameArray[0] - ~/(\.fastq)?(\.fq)?$/
    file =  nameAll 
    runGzip = ''
}

"""
basename=\$(basename ${bowtie2_index}/*.rev.1.bt2 | cut -d. -f1)
$runGzip
if [ "${mate}" == "pair" ]; then
    tophat2 ${tophat2_parameters}  --keep-tmp -G ${gtf} -o . ${bowtie2_index}/\${basename} $file
else
    tophat2 ${tophat2_parameters}  --keep-tmp -G ${gtf} -o . ${bowtie2_index}/\${basename} $file
fi

if [ -f unmapped.bam ]; then
    mv unmapped.bam ${newName}_unmapped.bam
else
    touch ${newName}_unmapped.bam
fi

mv accepted_hits.bam ${newName}.bam
mv align_summary.txt ${newName}_align_summary.txt
"""

}

