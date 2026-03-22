//* @style @condition:{single_or_paired_end_reads="single", barcode_pattern1,remove_duplicates_based_on_UMI}, {single_or_paired_end_reads="pair", barcode_pattern1,barcode_pattern2}


process Adapter_Trimmer_Quality_Module_UMIextract {

input:
 tuple val(name), file(reads)
 val mate

output:
 tuple val(name), file("result/*.fastq.gz")  ,emit:val_name)_file_result_fastq 
 path "${name}.*.log"  ,emit:log_file 

container 'quay.io/viascientific/fastq_preprocessing:1.0'

when:
params.run_UMIextract == "yes" 

script:
readArray = reads.toString().split(' ')
file2 = ""
file1 =  readArray[0]
if (mate == "pair") {file2 =  readArray[1]}


single_or_paired_end_reads = task.ext.get("single_or_paired_end_reads") != null ? task.ext.get("single_or_paired_end_reads") : ""
barcode_pattern1 = task.ext.get("barcode_pattern1") != null ? task.ext.get("barcode_pattern1") : ""
barcode_pattern2 = task.ext.get("barcode_pattern2") != null ? task.ext.get("barcode_pattern2") : ""
UMIqualityFilterThreshold = task.ext.get("um_iquality_filter_threshold") != null ? task.ext.get("um_iquality_filter_threshold") : "13"
phred = task.ext.get("phred") != null ? task.ext.get("phred") : 33
remove_duplicates_based_on_UMI = task.ext.get("remove_duplicates_based_on_umi") != null ? task.ext.get("remove_duplicates_based_on_umi") : "false"

"""
set +e
source activate umi_tools_env 2> /dev/null || true
mkdir result
if [ "${mate}" == "pair" ]; then
umi_tools extract --bc-pattern='${barcode_pattern1}' \
                  --bc-pattern2='${barcode_pattern2}' \
                  --extract-method=regex \
                  --stdin=${file1} \
                  --stdout=result/${name}_R1.fastq.gz \
                  --read2-in=${file2} \
                  --read2-out=result/${name}_R2.fastq.gz\
				  --quality-filter-threshold=${UMIqualityFilterThreshold} \
				  --quality-encoding=phred${phred} \
				  --log=${name}.umitools.log 


else
umi_tools extract --bc-pattern='${barcode_pattern1}' \
                  --log=${name}.umitools.log \
                  --extract-method=regex \
                  --stdin ${file1} \
                  --stdout result/${name}.fastq.gz \
				  --quality-filter-threshold=${UMIqualityFilterThreshold} \
				  --quality-encoding=phred${phred}
	if [ "${remove_duplicates_based_on_UMI}" == "true" ]; then		  
        mv result/${name}.fastq.gz  result/${name}_umitools.fastq.gz && gunzip result/${name}_umitools.fastq.gz
        ## only checks last part of the underscore splitted header for UMI
        awk '(NR%4==1){name=\$1;header=\$0;len=split(name,umiAr,"_");umi=umiAr[len];} (NR%4==2){total++;if(a[umi]!=1){nondup++;a[umi]=1;  print header;print;getline; print; getline; print;}} END{print FILENAME"\\t"total"\\t"nondup > "${name}.dedup.log"}' result/${name}_umitools.fastq > result/${name}.fastq
        rm result/${name}_umitools.fastq
        gzip result/${name}.fastq
	fi			  
fi
"""

}

