//* params.star_index =  ""  //* @input

//* autofill
if ($HOSTNAME == "default"){
    $CPU  = 10
    $MEMORY = 50
}
//* platform
//* platform
//* autofill

process STAR_Module_Map_STAR {

input:
 tuple val(name), file(reads)
 path star_index

output:
 tuple val(name), file("${name}Log.final.out")  ,emit:{name}log_final_out 
 tuple val(name), file("${name}.flagstat.txt")  ,emit:{name}_flagstat_txt 
 tuple val(name), file("${name}Log.out")  ,emit:{name}log_out 
 tuple val(name), file("${name}.bam")  ,emit:{name}_bam 
 tuple val(name), file("${name}SJ.out.tab")  ,emit:{name}sj_out_tab 
 tuple val(name), file("${name}Log.progress.out")  ,emit:{name}log_progress_out 
 tuple val(name), file("${name}Aligned.toTranscriptome.out.bam") ,optional:true  ,emit:{name}aligned_totranscriptome_out_bam 

when:
(params.run_STAR && (params.run_STAR == "yes")) || !params.run_STAR

script:
params_STAR = task.ext.get("params_star") != null ? task.ext.get("params_star") : "--runThreadN 10"
sense_antisense = task.ext.get("sense_antisense") != null ? task.ext.get("sense_antisense") : "no"
transcriptomeSAM = ""
if (params.run_Salmon_after_STAR && params.run_Salmon_after_STAR == "yes" && params_STAR.indexOf("--quantMode") < 0){
	transcriptomeSAM = " --quantMode TranscriptomeSAM "
}

"""
STAR ${params_STAR} ${transcriptomeSAM} --genomeDir ${star_index} --readFilesCommand zcat --readFilesIn $reads --outFileNamePrefix ${name}
echo "Alignment completed."
if [ ! -e "${name}Aligned.toTranscriptome.out.bam" -a -e "${name}Aligned.toTranscriptome.out.sam" ] ; then
    samtools view -S -b ${name}Aligned.toTranscriptome.out.sam > ${name}Aligned.toTranscriptome.out.bam
elif [ ! -e "${name}Aligned.out.bam" -a -e "${name}Aligned.out.sam" ] ; then
    samtools view -S -b ${name}Aligned.out.sam > ${name}Aligned.out.bam
fi
rm -rf *.sam
if [ -e "${name}Aligned.sortedByCoord.out.bam" ] ; then
    mv ${name}Aligned.sortedByCoord.out.bam ${name}.bam
elif [ -e "${name}Aligned.out.bam" ] ; then
    mv ${name}Aligned.out.bam ${name}.bam
fi

samtools flagstat ${name}.bam > ${name}.flagstat.txt
"""


}

