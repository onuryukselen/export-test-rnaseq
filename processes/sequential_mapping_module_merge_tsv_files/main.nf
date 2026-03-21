
process Sequential_Mapping_Module_Merge_TSV_Files {

input:
 path tsv
 val outputFileName

output:
 path "${name}.tsv"  ,emit:g256_13_outputFileTSV00_g256_14 

errorStrategy 'retry'
maxRetries 3

script:
name = outputFileName[0]
"""    
awk 'FNR==1 && NR!=1 {  getline; } 1 {print} ' *.tsv > ${name}.tsv
"""
}

