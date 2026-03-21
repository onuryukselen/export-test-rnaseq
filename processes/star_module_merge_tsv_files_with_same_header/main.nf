
process STAR_Module_merge_tsv_files_with_same_header {

input:
 path tsv
 val outputFileName

output:
 path "${name}.tsv"  ,emit:g264_11_outputFileTSV00_g_198 

errorStrategy 'retry'
maxRetries 3

script:
name = outputFileName[0]
"""    
awk 'FNR==1 && NR!=1 {  getline; } 1 {print} ' *.tsv > ${name}.tsv
"""
}

