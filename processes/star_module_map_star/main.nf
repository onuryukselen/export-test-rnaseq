//* params.star_index =  ""  //* @input

//* autofill
if ($HOSTNAME == "default"){
    $CPU  = 10
    $MEMORY = 90
}
//* platform
//* platform
//* autofill

process STAR_Module_Map_STAR {

input:
 val mate
 tuple val(name), file(reads)
 path star_index

output:
 tuple val(name), file("${newName}Log.final.out")  ,emit:val_name)_file_{new_name}log_final_out_)_out 
 tuple val(name), file("${newName}.flagstat.txt")  ,emit:val_name)_file_{new_name}_flagstat_txt_)_txt 
 tuple val(name), file("${newName}Log.out")  ,emit:val_name)_file_{new_name}log_out_)_out 
 tuple val(name), file("${newName}.bam")  ,emit:val_name)_file_{new_name}_bam_)_bam 
 tuple val(name), file("${newName}SJ.out.tab")  ,emit:val_name)_file_{new_name}sj_out_tab_)_tab 
 tuple val(name), file("${newName}Log.progress.out")  ,emit:val_name)_file_{new_name}log_progress_out_)_out 
 tuple val(name), file("${newName}Aligned.toTranscriptome.out.bam") ,optional:true  ,emit:val_name)_file_{new_name}aligned_to_transcriptome_out_bam_)_bam 

errorStrategy 'retry'

when:
(params.run_STAR && (params.run_STAR == "yes")) || !params.run_STAR

script:
params_STAR = task.ext.get('params_star') != null ? task.ext.get('params_star') : "--runThreadN 10"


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
$runGzip
STAR ${params_STAR}  --genomeDir ${star_index} --readFilesIn $file --outFileNamePrefix ${newName}
echo "Alignment completed."
if [ ! -e "${newName}Aligned.toTranscriptome.out.bam" -a -e "${newName}Aligned.toTranscriptome.out.sam" ] ; then
    samtools view -S -b ${newName}Aligned.toTranscriptome.out.sam > ${newName}Aligned.toTranscriptome.out.bam
elif [ ! -e "${newName}Aligned.out.bam" -a -e "${newName}Aligned.out.sam" ] ; then
    samtools view -S -b ${newName}Aligned.out.sam > ${newName}Aligned.out.bam
fi
rm -rf *.sam
if [ -e "${newName}Aligned.sortedByCoord.out.bam" ] ; then
    mv ${newName}Aligned.sortedByCoord.out.bam ${newName}.bam
elif [ -e "${newName}Aligned.out.bam" ] ; then
    mv ${newName}Aligned.out.bam ${newName}.bam
fi

samtools flagstat ${newName}.bam > ${newName}.flagstat.txt
"""


}

