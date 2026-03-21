//* params.gtf =  ""  //* @input


process BAM_Analysis_Module_HISAT2_featureCounts {

publishDir params.outdir, mode: 'copy', saveAs: {filename -> if (filename =~ /.*$/) "featureCounts_after_hisat2/$filename"}
input:
 tuple val(name), file(bam)
 val paired
 each run_params
 path gtf

output:
 path "*"  ,emit:g252_133_outputFileTSV00_g252_117 

script:
pairText = ""
if (paired == "pair"){
    pairText = "-p"
}

run_name = run_params["run_name"] 
run_parameters = run_params["run_parameters"] 

"""
featureCounts ${pairText} ${run_parameters} -a ${gtf} -o ${name}@${run_name}@fCounts.txt ${bam}
## remove first line
sed -i '1d' ${name}@${run_name}@fCounts.txt

"""
}

