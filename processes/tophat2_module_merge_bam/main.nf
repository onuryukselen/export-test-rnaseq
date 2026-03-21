
//* autofill
//* platform
//* platform
//* autofill

process Tophat2_Module_Merge_Bam {

publishDir params.outdir, mode: 'copy', saveAs: {filename -> if (filename =~ /.*_sorted.*bai$/) "tophat2/$filename"}
publishDir params.outdir, mode: 'copy', saveAs: {filename -> if (filename =~ /.*_sorted.*bam$/) "tophat2/$filename"}
input:
 tuple val(oldname), file(bamfiles)

output:
 tuple val(oldname), file("${oldname}.bam")  ,emit:val_oldname)_file_{oldname}_bam_)_bam 
 tuple val(oldname), file("*_sorted*bai")  ,emit:val_oldname)_file_*_sorted*bai_)_bai 
 tuple val(oldname), file("*_sorted*bam")  ,emit:val_oldname)_file_*_sorted*bam_)_bam 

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

