
process bamtofastq_samtools_fastq {

input:
 tuple val(name), file(bam)
 tuple val(name2), file(bam2)
 val mate

output:
 tuple val(name),file("reads/*")  ,emit:reads_fastq 

when:
params.bam
script:
"""
samtools sort -n $bam -o ${name}_sorted.bam
rm $bam
mkdir -p reads
count=\$(samtools view -c -f 0x001 "${name}_sorted.bam")
# Check if the file is paired-end or not
if [ "\$count" -eq 0 ]; then
    echo "The BAM file is not paired-end."
    samtools fastq ${name}_sorted.bam > reads/${name}.fastq
else
    echo "The BAM file is paired-end."
    samtools fastq -1 reads/${name}_R1.fastq -2 reads/${name}_R2.fastq -0 /dev/null -s /dev/null -n ${name}_sorted.bam
fi
"""
}

