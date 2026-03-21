
//* autofill
//* platform
//* platform
//* autofill

process HISAT2_Module_Merge_Bam {

input:
 tuple val(oldname), file(bamfiles)

output:
 tuple val(oldname), file("${oldname}.bam")  ,emit:{oldname}_bam 
 tuple val(oldname), file("*_sorted*bai")  ,emit:*_sorted*bai_bai 
 tuple val(oldname), file("*_sorted*bam")  ,emit:*_sorted*bam_bam 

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

