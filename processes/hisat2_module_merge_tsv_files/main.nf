
process HISAT2_Module_Merge_TSV_Files {

publishDir params.outdir, mode: 'copy', saveAs: {filename -> if (filename =~ /${name}.tsv$/) "hisat2_summary/$filename"}
input:
 path tsv
 val outputFileName

output:
 path "${name}.tsv"  ,emit:{name}_tsv 

errorStrategy 'retry'
maxRetries 3

script:
name = outputFileName[0]
"""    
awk 'FNR==1 && NR!=1 {  getline; } 1 {print} ' *.tsv > ${name}.tsv
"""
}

