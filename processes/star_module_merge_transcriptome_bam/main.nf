
//* autofill
//* platform
//* platform
//* autofill

process STAR_Module_merge_transcriptome_bam {

input:
 tuple val(oldname), file(bamfiles)

output:
 tuple val(oldname), file("${oldname}.bam")  ,emit:g264_15_merged_bams00 
 tuple val(oldname), file("*_sorted*bai")  ,emit:g264_15_bam_index11 
 tuple val(oldname), file("*_sorted*bam")  ,emit:g264_15_sorted_bam22 

shell:
'''
num=$(echo "!{bamfiles.join(" ")}" | awk -F" " '{print NF-1}')
if [ "${num}" -gt 0 ]; then
    samtools merge !{oldname}.bam !{bamfiles.join(" ")} && samtools sort -o !{oldname}_sorted.bam !{oldname}.bam && samtools index !{oldname}_sorted.bam
else
    mv !{bamfiles.join(" ")} !{oldname}.bam 2>/dev/null || true
    samtools sort  -o !{oldname}_sorted.bam !{oldname}.bam && samtools index !{oldname}_sorted.bam
fi
'''
}

