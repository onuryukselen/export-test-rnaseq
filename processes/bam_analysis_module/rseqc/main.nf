//* params.bed =  ""  //* @input
//* autofill
if ($HOSTNAME == "default"){
    $CPU  = 1
    $MEMORY = 4
}
//* platform
//* platform
//* autofill

process BAM_Analysis_Module_RSEM_RSeQC {

input:
 tuple val(name), file(bam)
 path bed

output:
 path "result/*.out"  ,emit:result_out 

label 'rseqc'

when:
(params.run_RSeQC && (params.run_RSeQC == "yes")) || !params.run_RSeQC

script:
"""
mkdir result
# samtools index ${bam}
read_distribution.py  -i ${bam} -r ${bed}> result/RSeQC.${name}.out
infer_experiment.py -i $bam  -r $bed > result/${name}.infer_experiment.out
"""
}

