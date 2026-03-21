//* params.bed =  ""  //* @input
//* autofill
if ($HOSTNAME == "default"){
    $CPU  = 1
    $MEMORY = 32
}
//* platform
//* platform
//* autofill

process BAM_Analysis_Module_Kallisto_RSeQC {

publishDir params.outdir, mode: 'copy', saveAs: {filename -> if (filename =~ /result\/.*.out$/) "rseqc_kallisto/$filename"}
input:
 tuple val(name), file(bam)
 path bed

output:
 path "result/*.out"  ,emit:g255_134_outputFileOut00_g255_95 

when:
(params.run_RSeQC && (params.run_RSeQC == "yes")) || !params.run_RSeQC

script:
"""
mkdir result
read_distribution.py  -i ${bam} -r ${bed}> result/RSeQC.${name}.out
"""
}

