//* params.rsem_ref_using_star_index =  ""  //* @input
//* params.rsem_ref_using_bowtie2_index =  ""  //* @input
//* params.rsem_ref_using_bowtie_index =  ""  //* @input
//* @style @condition:{no_bam_output="false", output_genome_bam}, {no_bam_output="true"} @multicolumn:{no_bam_output, output_genome_bam}

//* autofill
if ($HOSTNAME == "default"){
    $CPU  = 4
    $MEMORY = 120
}
//* platform
if ($HOSTNAME == "ghpcc06.umassrc.org"){
    $TIME = 3000
    $CPU  = 4
    $MEMORY = 20
    $QUEUE = "long"
}
//* platform
//* autofill


process RSEM_module_RSEM {

input:
 val mate
 tuple val(name), file(reads)
 path rsemIndex

output:
 path "pipe.rsem.${name}"  ,emit:pipe_rsem_{name}_rsem_out 
 tuple val(name), file("pipe.rsem.*/*.genome.bam") ,optional:true  ,emit:*_genome_bam_)_bam 
 tuple val(name), file("pipe.rsem.*/*.bam") ,optional:true  ,emit:*_bam_)_bam 
 path "pipe.rsem.*/*.genome.bam" ,optional:true  ,emit:genome_bam 



when:
(params.run_RSEM && (params.run_RSEM == "yes")) || !params.run_RSEM

script:
RSEM_reference_type = task.ext.get('rsem_reference_type') != null ? task.ext.get('rsem_reference_type') : "star"
RSEM_parameters = task.ext.get('rsem_parameters') != null ? task.ext.get('rsem_parameters') : "-p 4"
no_bam_output = task.ext.get('no_bam_output') != null ? task.ext.get('no_bam_output') : "true"
output_genome_bam = task.ext.get('output_genome_bam') != null ? task.ext.get('output_genome_bam') : "true"
sense_antisense = task.ext.get('sense_antisense') != null ? task.ext.get('sense_antisense') : "No"

nameAll = reads.toString()
nameArray = nameAll.split(' ')
def file2;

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
genome_BamText = (output_genome_bam.toString() != "false") ? "--output-genome-bam" : ""
if (no_bam_output.toString() != "false"){
    noBamText = "--no-bam-output"
    genome_BamText = ""
} else {
    noBamText = ""
}


refType = ""
if (RSEM_reference_type == "star"){
    refType = "--star"
} else if (RSEM_reference_type == "bowtie2"){
    refType = "--bowtie2"
} else if (RSEM_reference_type == "bowtie"){
    refType = ""
}
"""
basename=\$(basename ${rsemIndex}/*.ti | cut -d. -f1)
rsemRef=${rsemIndex}/\${basename}
$runGzip
mkdir -p pipe.rsem.${name}

if [ "${mate}" == "pair" ]; then
    echo "rsem-calculate-expression ${refType} ${RSEM_parameters} ${genome_BamText} ${noBamText} --paired-end ${file1} ${file2} \${rsemRef} pipe.rsem.${name}/rsem.out.${name}"
    rsem-calculate-expression ${refType} ${RSEM_parameters} ${genome_BamText} ${noBamText} --paired-end ${file1} ${file2} \${rsemRef} pipe.rsem.${name}/rsem.out.${name}
	if [ "${sense_antisense}" == "Yes" ]; then
		 rsem-calculate-expression ${refType} ${RSEM_parameters} ${genome_BamText} ${noBamText} --forward-prob 1 --paired-end ${file1} ${file2} \${rsemRef} pipe.rsem.${name}/rsem.out.forward.${name}
		 rsem-calculate-expression ${refType} ${RSEM_parameters} ${genome_BamText} ${noBamText} --forward-prob 0 --paired-end ${file1} ${file2} \${rsemRef} pipe.rsem.${name}/rsem.out.reverse.${name}
	fi
else
    echo "rsem-calculate-expression ${refType} ${RSEM_parameters} ${genome_BamText} ${noBamText} --calc-ci ${file1} \${rsemRef} pipe.rsem.${name}/rsem.out.${name}"
    rsem-calculate-expression ${refType} ${RSEM_parameters} ${genome_BamText} ${noBamText} --calc-ci ${file1} \${rsemRef} pipe.rsem.${name}/rsem.out.${name}
	if [ "${sense_antisense}" == "Yes" ]; then
	    rsem-calculate-expression ${refType} ${RSEM_parameters} ${genome_BamText} ${noBamText} --forward-prob 1 --calc-ci ${file1} \${rsemRef} pipe.rsem.${name}/rsem.out.forward.${name}
    	rsem-calculate-expression ${refType} ${RSEM_parameters} ${genome_BamText} ${noBamText} --forward-prob 0 --calc-ci ${file1} \${rsemRef} pipe.rsem.${name}/rsem.out.reverse.${name}
	fi
fi

if [ -e "pipe.rsem.${name}/rsem.out.${name}.genome.bam" ] ; then
    mv pipe.rsem.${name}/rsem.out.${name}.genome.bam pipe.rsem.${name}/rsem.out.${name}.genome.unsorted.bam
    samtools sort -o pipe.rsem.${name}/rsem.out.${name}.genome.bam pipe.rsem.${name}/rsem.out.${name}.genome.unsorted.bam
    rm pipe.rsem.${name}/rsem.out.${name}.genome.unsorted.bam
fi
"""

}

