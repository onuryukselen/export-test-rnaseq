
process Sequential_Mapping_Module_Merge_TSV_Files {

input:
 path tsv
 val outputFileName

output:
 path "${name}.tsv"  ,emit:outputfiletsv 

errorStrategy 'retry'
maxRetries 3

script:
name = outputFileName[0]
"""    
awk 'FNR==1 && NR!=1 {  getline; } 1 {print} ' *.tsv > ${name}.tsv
"""
}

