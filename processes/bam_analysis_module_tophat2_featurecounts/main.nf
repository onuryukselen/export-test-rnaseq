//* params.gtf =  ""  //* @input


process BAM_Analysis_Module_Tophat2_featureCounts {

publishDir params.outdir, mode: 'copy', saveAs: {filename -> if (filename =~ /.*$/) "featureCounts_after_Tophat2/$filename"}
input:
 tuple val(name), file(bam)
 val paired
 each run_params
 path gtf

output:
 path "*"  ,emit:g254_133_outputFileTSV00_g254_117 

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

