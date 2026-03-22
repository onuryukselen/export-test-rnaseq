//* params.gtf =  ""  //* @input


process Bam_Quantify_Module_STAR_featureCounts {

input:
 each run_params

output:
 path "*"  ,emit:process_tsv 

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

