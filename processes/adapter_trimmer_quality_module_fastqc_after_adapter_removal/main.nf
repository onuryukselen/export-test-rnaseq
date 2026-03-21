
process Adapter_Trimmer_Quality_Module_FastQC_after_Adapter_Removal {

input:
 val mate
 tuple val(name), file(reads)

output:
 path '*.{html,zip}'  ,emit:*_{html_zip}_html 
 tuple val(name), file("reads/*")  ,emit:val_name)_file_reads_fastq 

errorStrategy 'retry'
maxRetries 3

when:
(params.run_FastQC && params.run_FastQC == "yes" && params.run_Adapter_Removal && params.run_Adapter_Removal == "yes")

script:
nameAll = reads.toString()
if (nameAll.contains('.gz')) {
    file =  nameAll - '.gz' - '.gz'
    runGzip = "ls *.gz | xargs -i echo gzip -df {} | sh"
} else {
    file =  nameAll 
    runGzip = ''
}
"""
${runGzip}
fastqc ${file} 
mkdir reads
mv ${file} reads/.
"""
}

