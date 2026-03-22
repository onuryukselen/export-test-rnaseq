$HOSTNAME = ""
params.outdir = 'results'  

// enable required indexes to build them

params.use_Bowtie2_Index = (params.run_Sequential_Mapping == "yes" || params.run_Tophat == "yes") ? "yes" : ""
params.use_Bowtie_Index  = (params.run_Sequential_Mapping == "yes") ? "yes" : ""
params.use_STAR_Index    = (params.run_Sequential_Mapping == "yes" || params.run_STAR == "yes") ? "yes" : ""
params.use_Hisat2_Index  = (params.run_HISAT2 == "yes") ? "yes" : ""
params.use_RSEM_Index = (params.run_RSEM == "yes") ? "yes" : ""
params.use_Kallisto_Index = (params.run_Kallisto == "yes") ? "yes" : ""
params.nucleicAcidType = "rna"



def pathChecker(input, path, type){
	recursive = (type == "folder") ? "--recursive" : ""
	cmd = "mkdir -p check && mv ${input} check/. "
	if (!input || input.empty()){
		input = file(path).getName().toString()
		cmd = "mkdir -p check && cd check && ln -s ${path} ${input} && cd .."
		if (path.indexOf('s3:') > -1 || path.indexOf('S3:') >-1){
			cmd = "mkdir -p check && cd check && aws s3 cp ${recursive} ${path} ${workDir}/${input} && ln -s ${workDir}/${input} . && cd .."
		} else if (path.indexOf('/') == -1){
			cmd = ""
		}
}
	return [cmd,input]
}
if (!params.run_FeatureCounts_after_STAR){params.run_FeatureCounts_after_STAR = ""} 
if (!params.run_FeatureCounts_after_Hisat2){params.run_FeatureCounts_after_Hisat2 = ""} 
if (!params.run_FeatureCounts_after_Tophat2){params.run_FeatureCounts_after_Tophat2 = ""} 
if (!params.run_FeatureCounts_after_RSEM){params.run_FeatureCounts_after_RSEM = ""} 
if (!params.run_FeatureCounts_after_Kallisto){params.run_FeatureCounts_after_Kallisto = ""} 
if (!params.mate){params.mate = ""} 
if (!params.reads){params.reads = ""} 
// Stage empty file to be used as an optional input where required
ch_empty_file_1 = file("$baseDir/.emptyfiles/NO_FILE_1", hidden:true)
ch_empty_file_2 = file("$baseDir/.emptyfiles/NO_FILE_2", hidden:true)
ch_empty_file_3 = file("$baseDir/.emptyfiles/NO_FILE_3", hidden:true)
ch_empty_file_4 = file("$baseDir/.emptyfiles/NO_FILE_4", hidden:true)
ch_empty_file_5 = file("$baseDir/.emptyfiles/NO_FILE_5", hidden:true)
ch_empty_file_6 = file("$baseDir/.emptyfiles/NO_FILE_6", hidden:true)
ch_empty_file_7 = file("$baseDir/.emptyfiles/NO_FILE_7", hidden:true)
ch_empty_file_8 = file("$baseDir/.emptyfiles/NO_FILE_8", hidden:true)
ch_empty_file_9 = file("$baseDir/.emptyfiles/NO_FILE_9", hidden:true)
ch_empty_file_10 = file("$baseDir/.emptyfiles/NO_FILE_10", hidden:true)
ch_empty_file_11 = file("$baseDir/.emptyfiles/NO_FILE_11", hidden:true)
ch_empty_file_12 = file("$baseDir/.emptyfiles/NO_FILE_12", hidden:true)

Channel.value(params.run_FeatureCounts_after_STAR).set{ch_input__run_featurecounts_after_star}
Channel.value(params.run_FeatureCounts_after_Hisat2).set{ch_input__run_featurecounts_after_hisat2}
Channel.value(params.run_FeatureCounts_after_Tophat2).set{ch_input__run_featurecounts_after_tophat2}
Channel.value(params.run_FeatureCounts_after_RSEM).set{ch_input__run_featurecounts_after_rsem}
Channel.value(params.run_FeatureCounts_after_Kallisto).set{ch_input__run_featurecounts_after_kallisto}
Channel.value(params.mate).set{ch_input__mate}
if (params.reads){
Channel
	.fromFilePairs( params.reads,checkExists:true , size: params.mate == "single" ? 1 : params.mate == "pair" ? 2 : params.mate == "triple" ? 3 : params.mate == "quadruple" ? 4 : -1 ) 
	.set{ch_input__reads}
  } else {  
	ch_input__reads = Channel.empty()
 }



// Unresolved workflow inputs:
// - Overall_Summary.outFileTSV
// - MultiQC.outputFileTSV
// - MultiQC.resultsdir
// - MultiQC.outputFileOut
// - MultiQC.bowout
// - MultiQC.outputDir

ch_unresolved__overall_summary__outfiletsv = Channel.value(ch_empty_file_13)
ch_unresolved__multiqc__outputfiletsv = Channel.value(ch_empty_file_15)
ch_unresolved__multiqc__resultsdir = Channel.value(ch_empty_file_16)
ch_unresolved__multiqc__outputfileout = Channel.value(ch_empty_file_17)
ch_unresolved__multiqc__bowout = Channel.value(ch_empty_file_18)
ch_unresolved__multiqc__outputdir = Channel.value(ch_empty_file_19)

include { Check_and_Build_Module_Check_Genome_GTF } from './processes/check_and_build_module/check_genome_gtf/main'
include { Check_and_Build_Module_Check_chrom_sizes_and_index } from './processes/check_and_build_module/check_chrom_sizes_and_index/main'
include { Check_and_Build_Module_Check_BED12 } from './processes/check_and_build_module/check_bed12/main'
include { Check_and_Build_Module_check_files } from './processes/check_and_build_module/check_files/main'
include { Tophat2_Module_Check_Build_Bowtie2_Index } from './processes/tophat2_module/check_build_bowtie2_index/main'
include { Tophat2_Module_check_Tophat2_files } from './processes/tophat2_module/check_tophat2_files/main'
include { Kallisto_module_Check_Build_Kallisto_Index } from './processes/kallisto_module/check_build_kallisto_index/main'
include { Kallisto_module_check_kallisto_files } from './processes/kallisto_module/check_kallisto_files/main'
include { HISAT2_Module_Check_Build_Hisat2_Index } from './processes/hisat2_module/check_build_hisat2_index/main'
include { HISAT2_Module_check_Hisat2_files } from './processes/hisat2_module/check_hisat2_files/main'
include { RSEM_module_Check_Build_Rsem_Index } from './processes/rsem_module/check_build_rsem_index/main'
include { RSEM_module_check_RSEM_files } from './processes/rsem_module/check_rsem_files/main'
include { BAM_Analysis_Module_RSEM_featureCounts_Prep } from './processes/bam_analysis_module/featurecounts_prep/main'
include { BAM_Analysis_Module_RSEM_featureCounts_Prep as BAM_Analysis_Module_HISAT2_featureCounts_Prep } from './processes/bam_analysis_module/featurecounts_prep/main'
include { BAM_Analysis_Module_RSEM_featureCounts_Prep as BAM_Analysis_Module_STAR_featureCounts_Prep } from './processes/bam_analysis_module/featurecounts_prep/main'
include { BAM_Analysis_Module_RSEM_featureCounts_Prep as BAM_Analysis_Module_Tophat2_featureCounts_Prep } from './processes/bam_analysis_module/featurecounts_prep/main'
include { BAM_Analysis_Module_RSEM_featureCounts_Prep as BAM_Analysis_Module_Kallisto_featureCounts_Prep } from './processes/bam_analysis_module/featurecounts_prep/main'
include { Sequential_Mapping_Module_Download_build_sequential_mapping_indexes } from './processes/sequential_mapping_module/download_build_sequential_mapping_indexes/main'
include { Sequential_Mapping_Module_Check_Sequential_Mapping_Indexes } from './processes/sequential_mapping_module/check_sequential_mapping_indexes/main'
include { Adapter_Trimmer_Quality_Module_FastQC } from './processes/adapter_trimmer_quality_module/fastqc/main'
include { Adapter_Trimmer_Quality_Module_Adapter_Removal } from './processes/adapter_trimmer_quality_module/adapter_removal/main'
include { Adapter_Trimmer_Quality_Module_UMIextract } from './processes/adapter_trimmer_quality_module/umiextract/main'
include { Adapter_Trimmer_Quality_Module_Trimmer } from './processes/adapter_trimmer_quality_module/trimmer/main'
include { Adapter_Trimmer_Quality_Module_Trimmer_Removal_Summary } from './processes/adapter_trimmer_quality_module/trimmer_removal_summary/main'
include { Adapter_Trimmer_Quality_Module_Quality_Filtering } from './processes/adapter_trimmer_quality_module/quality_filtering/main'
include { Sequential_Mapping_Module_Sequential_Mapping } from './processes/sequential_mapping_module/sequential_mapping/main'
include { RSEM_module_RSEM } from './processes/rsem_module/rsem/main'
include { RSEM_module_file_to_set_conversion_for_bam } from './processes/file_to_set_conversion_for_bam/main'
include { RSEM_module_file_to_set_conversion_for_bam as STAR_Module_file_to_set_conversion_for_bam } from './processes/file_to_set_conversion_for_bam/main'
include { BAM_Analysis_Module_RSEM_UCSC_BAM2BigWig_converter } from './processes/bam_analysis_module/ucsc_bam2bigwig_converter/main'
include { BAM_Analysis_Module_RSEM_UCSC_BAM2BigWig_converter as BAM_Analysis_Module_Kallisto_UCSC_BAM2BigWig_converter } from './processes/bam_analysis_module/ucsc_bam2bigwig_converter/main'
include { BAM_Analysis_Module_RSEM_UCSC_BAM2BigWig_converter as BAM_Analysis_Module_HISAT2_UCSC_BAM2BigWig_converter } from './processes/bam_analysis_module/ucsc_bam2bigwig_converter/main'
include { BAM_Analysis_Module_RSEM_UCSC_BAM2BigWig_converter as BAM_Analysis_Module_Tophat2_UCSC_BAM2BigWig_converter } from './processes/bam_analysis_module/ucsc_bam2bigwig_converter/main'
include { BAM_Analysis_Module_RSEM_UCSC_BAM2BigWig_converter as BAM_Analysis_Module_STAR_UCSC_BAM2BigWig_converter } from './processes/bam_analysis_module/ucsc_bam2bigwig_converter/main'
include { BAM_Analysis_Module_RSEM_RSeQC } from './processes/bam_analysis_module/rseqc/main'
include { BAM_Analysis_Module_RSEM_RSeQC as BAM_Analysis_Module_Kallisto_RSeQC } from './processes/bam_analysis_module/rseqc/main'
include { BAM_Analysis_Module_RSEM_RSeQC as BAM_Analysis_Module_HISAT2_RSeQC } from './processes/bam_analysis_module/rseqc/main'
include { BAM_Analysis_Module_RSEM_RSeQC as BAM_Analysis_Module_Tophat2_RSeQC } from './processes/bam_analysis_module/rseqc/main'
include { BAM_Analysis_Module_RSEM_RSeQC as BAM_Analysis_Module_STAR_RSeQC } from './processes/bam_analysis_module/rseqc/main'
include { BAM_Analysis_Module_RSEM_RSeQC_Summary } from './processes/bam_analysis_module/rseqc_summary/main'
include { BAM_Analysis_Module_RSEM_RSeQC_Summary as BAM_Analysis_Module_Kallisto_RSeQC_Summary } from './processes/bam_analysis_module/rseqc_summary/main'
include { BAM_Analysis_Module_RSEM_RSeQC_Summary as BAM_Analysis_Module_HISAT2_RSeQC_Summary } from './processes/bam_analysis_module/rseqc_summary/main'
include { BAM_Analysis_Module_RSEM_RSeQC_Summary as BAM_Analysis_Module_Tophat2_RSeQC_Summary } from './processes/bam_analysis_module/rseqc_summary/main'
include { BAM_Analysis_Module_RSEM_RSeQC_Summary as BAM_Analysis_Module_STAR_RSeQC_Summary } from './processes/bam_analysis_module/rseqc_summary/main'
include { BAM_Analysis_Module_RSEM_featureCounts } from './processes/bam_analysis_module/featurecounts/main'
include { BAM_Analysis_Module_RSEM_featureCounts as BAM_Analysis_Module_Kallisto_featureCounts } from './processes/bam_analysis_module/featurecounts/main'
include { BAM_Analysis_Module_RSEM_featureCounts as BAM_Analysis_Module_HISAT2_featureCounts } from './processes/bam_analysis_module/featurecounts/main'
include { BAM_Analysis_Module_RSEM_featureCounts as BAM_Analysis_Module_Tophat2_featureCounts } from './processes/bam_analysis_module/featurecounts/main'
include { BAM_Analysis_Module_RSEM_featureCounts as BAM_Analysis_Module_STAR_featureCounts } from './processes/bam_analysis_module/featurecounts/main'
include { BAM_Analysis_Module_RSEM_summary_featureCounts } from './processes/bam_analysis_module/summary_featurecounts/main'
include { BAM_Analysis_Module_RSEM_summary_featureCounts as BAM_Analysis_Module_Kallisto_summary_featureCounts } from './processes/bam_analysis_module/summary_featurecounts/main'
include { BAM_Analysis_Module_RSEM_summary_featureCounts as BAM_Analysis_Module_HISAT2_summary_featureCounts } from './processes/bam_analysis_module/summary_featurecounts/main'
include { BAM_Analysis_Module_RSEM_summary_featureCounts as BAM_Analysis_Module_Tophat2_summary_featureCounts } from './processes/bam_analysis_module/summary_featurecounts/main'
include { BAM_Analysis_Module_RSEM_summary_featureCounts as BAM_Analysis_Module_STAR_summary_featureCounts } from './processes/bam_analysis_module/summary_featurecounts/main'
include { BAM_Analysis_Module_RSEM_IGV_BAM2TDF_converter } from './processes/bam_analysis_module/igv_bam2tdf_converter/main'
include { BAM_Analysis_Module_RSEM_IGV_BAM2TDF_converter as BAM_Analysis_Module_Kallisto_IGV_BAM2TDF_converter } from './processes/bam_analysis_module/igv_bam2tdf_converter/main'
include { BAM_Analysis_Module_RSEM_IGV_BAM2TDF_converter as BAM_Analysis_Module_HISAT2_IGV_BAM2TDF_converter } from './processes/bam_analysis_module/igv_bam2tdf_converter/main'
include { BAM_Analysis_Module_RSEM_IGV_BAM2TDF_converter as BAM_Analysis_Module_Tophat2_IGV_BAM2TDF_converter } from './processes/bam_analysis_module/igv_bam2tdf_converter/main'
include { BAM_Analysis_Module_RSEM_IGV_BAM2TDF_converter as BAM_Analysis_Module_STAR_IGV_BAM2TDF_converter } from './processes/bam_analysis_module/igv_bam2tdf_converter/main'
include { BAM_Analysis_Module_RSEM_Picard2 } from './processes/bam_analysis_module/picard2/main'
include { BAM_Analysis_Module_RSEM_Picard2 as BAM_Analysis_Module_Kallisto_Picard2 } from './processes/bam_analysis_module/picard2/main'
include { BAM_Analysis_Module_RSEM_Picard2 as BAM_Analysis_Module_HISAT2_Picard2 } from './processes/bam_analysis_module/picard2/main'
include { BAM_Analysis_Module_RSEM_Picard2 as BAM_Analysis_Module_Tophat2_Picard2 } from './processes/bam_analysis_module/picard2/main'
include { BAM_Analysis_Module_RSEM_Picard2 as BAM_Analysis_Module_STAR_Picard2 } from './processes/bam_analysis_module/picard2/main'
include { BAM_Analysis_Module_RSEM_Picard_Summary } from './processes/bam_analysis_module/picard_summary/main'
include { BAM_Analysis_Module_RSEM_Picard_Summary as BAM_Analysis_Module_Kallisto_Picard_Summary } from './processes/bam_analysis_module/picard_summary/main'
include { BAM_Analysis_Module_RSEM_Picard_Summary as BAM_Analysis_Module_HISAT2_Picard_Summary } from './processes/bam_analysis_module/picard_summary/main'
include { BAM_Analysis_Module_RSEM_Picard_Summary as BAM_Analysis_Module_Tophat2_Picard_Summary } from './processes/bam_analysis_module/picard_summary/main'
include { BAM_Analysis_Module_RSEM_Picard_Summary as BAM_Analysis_Module_STAR_Picard_Summary } from './processes/bam_analysis_module/picard_summary/main'
include { RSEM_module_RSEM_Count } from './processes/rsem_module/rsem_count/main'
include { RSEM_module_CountData_DE } from './processes/rsem_module/countdata_de/main'
include { RSEM_module_RSEM_Alignment_Summary } from './processes/rsem_module/rsem_alignment_summary/main'
include { Kallisto_module_kallisto_quant } from './processes/kallisto_module/kallisto_quant/main'
include { Kallisto_module_Kallisto_transcript_to_gene_count } from './processes/kallisto_module/kallisto_transcript_to_gene_count/main'
include { Kallisto_module_Kallisto_Summary } from './processes/kallisto_module/kallisto_summary/main'
include { Kallisto_module_Kallisto_Alignment_Summary } from './processes/kallisto_module/kallisto_alignment_summary/main'
include { SplitFastq } from './processes/splitfastq/main'
include { HISAT2_Module_Map_HISAT2 } from './processes/hisat2_module/map_hisat2/main'
include { HISAT2_Module_Merge_Bam } from './processes/bam/main'
include { HISAT2_Module_Merge_Bam as Tophat2_Module_Merge_Bam } from './processes/bam/main'
include { HISAT2_Module_Merge_Bam as STAR_Module_merge_transcriptome_bam } from './processes/bam/main'
include { HISAT2_Module_HISAT2_Summary } from './processes/hisat2_module/hisat2_summary/main'
include { HISAT2_Module_Merge_TSV_Files } from './processes/merge_tsv_files/main'
include { HISAT2_Module_Merge_TSV_Files as Tophat2_Module_Merge_TSV_Files } from './processes/merge_tsv_files/main'
include { HISAT2_Module_Merge_TSV_Files as Sequential_Mapping_Module_Merge_TSV_Files } from './processes/merge_tsv_files/main'
include { HISAT2_Module_Merge_TSV_Files as STAR_Module_merge_tsv_files_with_same_header } from './processes/merge_tsv_files/main'
include { Tophat2_Module_Map_Tophat2 } from './processes/tophat2_module/map_tophat2/main'
include { Tophat2_Module_Merge_Tophat_Summary } from './processes/tophat2_module/merge_tophat_summary/main'
include { Sequential_Mapping_Module_Sequential_Mapping_Bam_Dedup_count } from './processes/sequential_mapping_module/count/main'
include { Sequential_Mapping_Module_Sequential_Mapping_Bam_Dedup_count as Sequential_Mapping_Module_Sequential_Mapping_Bam_count } from './processes/sequential_mapping_module/count/main'
include { Sequential_Mapping_Module_Deduplication_Summary } from './processes/sequential_mapping_module/deduplication_summary/main'
include { Sequential_Mapping_Module_Sequential_Mapping_Summary } from './processes/sequential_mapping_module/sequential_mapping_summary/main'
include { Sequential_Mapping_Module_Sequential_Mapping_Short_Summary } from './processes/sequential_mapping_module/sequential_mapping_short_summary/main'
include { Adapter_Trimmer_Quality_Module_Quality_Filtering_Summary } from './processes/adapter_trimmer_quality_module/quality_filtering_summary/main'
include { Adapter_Trimmer_Quality_Module_Umitools_Summary } from './processes/adapter_trimmer_quality_module/umitools_summary/main'
include { Adapter_Trimmer_Quality_Module_Adapter_Removal_Summary } from './processes/adapter_trimmer_quality_module/adapter_removal_summary/main'
include { Adapter_Trimmer_Quality_Module_FastQC_after_Adapter_Removal } from './processes/adapter_trimmer_quality_module/fastqc_after_adapter_removal/main'
include { STAR_Module_Check_Build_STAR_Index } from './processes/star_module/check_build_star_index/main'
include { STAR_Module_check_STAR_files } from './processes/star_module/check_star_files/main'
include { STAR_Module_Map_STAR } from './processes/star_module/map_star/main'
include { STAR_Module_Merge_Bam_and_create_sense_antisense } from './processes/star_module/merge_bam_and_create_sense_antisense/main'
include { STAR_Module_STAR_Summary } from './processes/star_module/star_summary/main'
include { Overall_Summary } from './processes/overall_summary/main'
include { MultiQC } from './processes/multiqc/main'

workflow {


Check_and_Build_Module_Check_Genome_GTF()
ch_check_genome_gtf__newnamefasta_fasta = Check_and_Build_Module_Check_Genome_GTF.out.newnamefasta_fasta
ch_check_genome_gtf__newnamegtf_gtf = Check_and_Build_Module_Check_Genome_GTF.out.newnamegtf_gtf


Check_and_Build_Module_Check_chrom_sizes_and_index(ch_check_genome_gtf__newnamefasta_fasta)
ch_check_chrom_sizes_and_index__genomesizes = Check_and_Build_Module_Check_chrom_sizes_and_index.out.genomesizes


Check_and_Build_Module_Check_BED12(ch_check_genome_gtf__newnamegtf_gtf)
ch_check_bed12__bed = Check_and_Build_Module_Check_BED12.out.bed

ch_check_genome_gtf__newnamegtf_gtf= ch_check_genome_gtf__newnamegtf_gtf.ifEmpty(ch_empty_file_1) 
ch_check_genome_gtf__newnamefasta_fasta= ch_check_genome_gtf__newnamefasta_fasta.ifEmpty(ch_empty_file_2) 
ch_check_chrom_sizes_and_index__genomesizes= ch_check_chrom_sizes_and_index__genomesizes.ifEmpty(ch_empty_file_3) 
ch_check_bed12__bed= ch_check_bed12__bed.ifEmpty(ch_empty_file_4) 


Check_and_Build_Module_check_files(ch_check_genome_gtf__newnamegtf_gtf,ch_check_genome_gtf__newnamefasta_fasta,ch_check_chrom_sizes_and_index__genomesizes,ch_check_bed12__bed)
ch_check_files__gtf2_gtf = Check_and_Build_Module_check_files.out.gtf2_gtf
ch_check_files__genome2_fasta = Check_and_Build_Module_check_files.out.genome2_fasta
ch_check_files__genomesizes2_sizes = Check_and_Build_Module_check_files.out.genomesizes2_sizes
ch_check_files__bed2_bed = Check_and_Build_Module_check_files.out.bed2_bed


Tophat2_Module_Check_Build_Bowtie2_Index(ch_check_files__genome2_fasta,ch_check_files__gtf2_gtf)
ch_check_build_bowtie2_index__index_bowtie2index = Tophat2_Module_Check_Build_Bowtie2_Index.out.index_bowtie2index

ch_check_build_bowtie2_index__index_bowtie2index= ch_check_build_bowtie2_index__index_bowtie2index.ifEmpty(ch_empty_file_1) 


if (!((params.run_Tophat && (params.run_Tophat == "yes")) || !params.run_Tophat)){
ch_check_build_bowtie2_index__index_bowtie2index.set{ch_check_tophat2_files__bowtie2_bowtie2index}
} else {

Tophat2_Module_check_Tophat2_files(ch_check_build_bowtie2_index__index_bowtie2index)
ch_check_tophat2_files__bowtie2_bowtie2index = Tophat2_Module_check_Tophat2_files.out.bowtie2_bowtie2index
}


Kallisto_module_Check_Build_Kallisto_Index(ch_check_files__genome2_fasta,ch_check_files__gtf2_gtf)
ch_check_build_kallisto_index__index_idx = Kallisto_module_Check_Build_Kallisto_Index.out.index_idx

ch_check_build_kallisto_index__index_idx= ch_check_build_kallisto_index__index_idx.ifEmpty(ch_empty_file_1) 


if (!((params.run_Kallisto && (params.run_Kallisto == "yes")) || !params.run_Kallisto)){
ch_check_build_kallisto_index__index_idx.set{ch_check_kallisto_files__kallisto2_idx}
} else {

Kallisto_module_check_kallisto_files(ch_check_build_kallisto_index__index_idx)
ch_check_kallisto_files__kallisto2_idx = Kallisto_module_check_kallisto_files.out.kallisto2_idx
}


HISAT2_Module_Check_Build_Hisat2_Index(ch_check_files__genome2_fasta,ch_check_files__gtf2_gtf)
ch_check_build_hisat2_index__hisat2index = HISAT2_Module_Check_Build_Hisat2_Index.out.hisat2index

ch_check_build_hisat2_index__hisat2index= ch_check_build_hisat2_index__hisat2index.ifEmpty(ch_empty_file_1) 


if (!((params.run_HISAT2 && (params.run_HISAT2 == "yes")) || !params.run_HISAT2)){
ch_check_build_hisat2_index__hisat2index.set{ch_check_hisat2_files__hisat2new_index}
} else {

HISAT2_Module_check_Hisat2_files(ch_check_build_hisat2_index__hisat2index)
ch_check_hisat2_files__hisat2new_index = HISAT2_Module_check_Hisat2_files.out.hisat2new_index
}


RSEM_module_Check_Build_Rsem_Index(ch_check_files__genome2_fasta,ch_check_files__gtf2_gtf)
ch_check_build_rsem_index__index_rsemindex = RSEM_module_Check_Build_Rsem_Index.out.index_rsemindex

ch_check_build_rsem_index__index_rsemindex= ch_check_build_rsem_index__index_rsemindex.ifEmpty(ch_empty_file_1) 


if (!((params.run_RSEM && (params.run_RSEM == "yes")) || !params.run_RSEM)){
ch_check_build_rsem_index__index_rsemindex.set{ch_check_rsem_files__rsem2_rsemindex}
} else {

RSEM_module_check_RSEM_files(ch_check_build_rsem_index__index_rsemindex)
ch_check_rsem_files__rsem2_rsemindex = RSEM_module_check_RSEM_files.out.rsem2_rsemindex
}


BAM_Analysis_Module_RSEM_featureCounts_Prep(ch_input__run_featurecounts_after_rsem)
ch_rsem_featurecounts_prep__run_params_run_parameters = BAM_Analysis_Module_RSEM_featureCounts_Prep.out.run_params_run_parameters


BAM_Analysis_Module_HISAT2_featureCounts_Prep(ch_input__run_featurecounts_after_hisat2)
ch_hisat2_featurecounts_prep__run_params_run_parameters = BAM_Analysis_Module_HISAT2_featureCounts_Prep.out.run_params_run_parameters


BAM_Analysis_Module_STAR_featureCounts_Prep(ch_input__run_featurecounts_after_star)
ch_star_featurecounts_prep__run_params_run_parameters = BAM_Analysis_Module_STAR_featureCounts_Prep.out.run_params_run_parameters


BAM_Analysis_Module_Tophat2_featureCounts_Prep(ch_input__run_featurecounts_after_tophat2)
ch_tophat2_featurecounts_prep__run_params_run_parameters = BAM_Analysis_Module_Tophat2_featureCounts_Prep.out.run_params_run_parameters


BAM_Analysis_Module_Kallisto_featureCounts_Prep(ch_input__run_featurecounts_after_kallisto)
ch_kallisto_featurecounts_prep__run_params_run_parameters = BAM_Analysis_Module_Kallisto_featureCounts_Prep.out.run_params_run_parameters


Sequential_Mapping_Module_Download_build_sequential_mapping_indexes(ch_check_files__genome2_fasta,ch_check_files__gtf2_gtf)
ch_download_build_sequential_mapping_indexes__commondbname_directory = Sequential_Mapping_Module_Download_build_sequential_mapping_indexes.out.commondbname_directory
ch_download_build_sequential_mapping_indexes__bowtieindex = Sequential_Mapping_Module_Download_build_sequential_mapping_indexes.out.bowtieindex
ch_download_build_sequential_mapping_indexes__bowtie2index = Sequential_Mapping_Module_Download_build_sequential_mapping_indexes.out.bowtie2index
ch_download_build_sequential_mapping_indexes__starindex = Sequential_Mapping_Module_Download_build_sequential_mapping_indexes.out.starindex

ch_download_build_sequential_mapping_indexes__commondbname_directory= ch_download_build_sequential_mapping_indexes__commondbname_directory.ifEmpty(ch_empty_file_1) 
ch_download_build_sequential_mapping_indexes__bowtieindex= ch_download_build_sequential_mapping_indexes__bowtieindex.ifEmpty(ch_empty_file_2) 
ch_download_build_sequential_mapping_indexes__bowtie2index= ch_download_build_sequential_mapping_indexes__bowtie2index.ifEmpty(ch_empty_file_3) 
ch_download_build_sequential_mapping_indexes__starindex= ch_download_build_sequential_mapping_indexes__starindex.ifEmpty(ch_empty_file_4) 


if (!(params.run_Sequential_Mapping  == "yes")){
ch_download_build_sequential_mapping_indexes__commondbname_directory.set{ch_check_sequential_mapping_indexes__commondb2_directory}
ch_download_build_sequential_mapping_indexes__bowtieindex.set{ch_check_sequential_mapping_indexes__bowtieindex2_bowtieindex}
ch_download_build_sequential_mapping_indexes__bowtie2index.set{ch_check_sequential_mapping_indexes__bowtie2index2_bowtie2index}
ch_download_build_sequential_mapping_indexes__starindex.set{ch_check_sequential_mapping_indexes__starindex2_starindex}
} else {

Sequential_Mapping_Module_Check_Sequential_Mapping_Indexes(ch_download_build_sequential_mapping_indexes__commondbname_directory,ch_download_build_sequential_mapping_indexes__bowtieindex,ch_download_build_sequential_mapping_indexes__bowtie2index,ch_download_build_sequential_mapping_indexes__starindex)
ch_check_sequential_mapping_indexes__commondb2_directory = Sequential_Mapping_Module_Check_Sequential_Mapping_Indexes.out.commondb2_directory
ch_check_sequential_mapping_indexes__bowtieindex2_bowtieindex = Sequential_Mapping_Module_Check_Sequential_Mapping_Indexes.out.bowtieindex2_bowtieindex
ch_check_sequential_mapping_indexes__bowtie2index2_bowtie2index = Sequential_Mapping_Module_Check_Sequential_Mapping_Indexes.out.bowtie2index2_bowtie2index
ch_check_sequential_mapping_indexes__starindex2_starindex = Sequential_Mapping_Module_Check_Sequential_Mapping_Indexes.out.starindex2_starindex
}


if (!((params.run_FastQC && (params.run_FastQC == "yes")))){
ch_input__reads.set{ch_fastqc__reads_fastq}
ch_fastqc__html_zip_html = Channel.empty()
} else {

Adapter_Trimmer_Quality_Module_FastQC(ch_input__mate,ch_input__reads)
ch_fastqc__html_zip_html = Adapter_Trimmer_Quality_Module_FastQC.out.html_zip_html
ch_fastqc__reads_fastq = Adapter_Trimmer_Quality_Module_FastQC.out.reads_fastq
}


if (!((params.run_Adapter_Removal && (params.run_Adapter_Removal == "yes")) || !params.run_Adapter_Removal)){
ch_fastqc__reads_fastq.set{ch_adapter_removal__reads_fastq}
ch_adapter_removal__log_file = Channel.empty()
} else {

Adapter_Trimmer_Quality_Module_Adapter_Removal(ch_fastqc__reads_fastq,ch_input__mate)
ch_adapter_removal__reads_fastq = Adapter_Trimmer_Quality_Module_Adapter_Removal.out.reads_fastq
ch_adapter_removal__log_file = Adapter_Trimmer_Quality_Module_Adapter_Removal.out.log_file
}


if (!(params.run_UMIextract == "yes" || !params.run_UMIextract)){
ch_adapter_removal__reads_fastq.set{ch_umiextract__val_name)_file_result_fastq}
ch_umiextract__log_file = Channel.empty()
} else {

Adapter_Trimmer_Quality_Module_UMIextract(ch_adapter_removal__reads_fastq,ch_input__mate)
ch_umiextract__val_name)_file_result_fastq = Adapter_Trimmer_Quality_Module_UMIextract.out.val_name)_file_result_fastq
ch_umiextract__log_file = Adapter_Trimmer_Quality_Module_UMIextract.out.log_file
}


if (!((params.run_Trimmer && (params.run_Trimmer == "yes")) || !params.run_Trimmer)){
ch_umiextract__val_name)_file_result_fastq.set{ch_trimmer__reads_fastq}
ch_trimmer__log_file = Channel.empty()
} else {

Adapter_Trimmer_Quality_Module_Trimmer(ch_umiextract__val_name)_file_result_fastq,ch_input__mate)
ch_trimmer__reads_fastq = Adapter_Trimmer_Quality_Module_Trimmer.out.reads_fastq
ch_trimmer__log_file = Adapter_Trimmer_Quality_Module_Trimmer.out.log_file
}


Adapter_Trimmer_Quality_Module_Trimmer_Removal_Summary(ch_trimmer__log_file.collect(),ch_input__mate)
ch_trimmer_removal_summary__trimmer_summary_tsv = Adapter_Trimmer_Quality_Module_Trimmer_Removal_Summary.out.trimmer_summary_tsv


if (!((params.run_Quality_Filtering && (params.run_Quality_Filtering == "yes")) || !params.run_Quality_Filtering)){
ch_trimmer__reads_fastq.set{ch_quality_filtering__reads_fastq}
ch_quality_filtering__log_file = Channel.empty()
} else {

Adapter_Trimmer_Quality_Module_Quality_Filtering(ch_trimmer__reads_fastq,ch_input__mate)
ch_quality_filtering__reads_fastq = Adapter_Trimmer_Quality_Module_Quality_Filtering.out.reads_fastq
ch_quality_filtering__log_file = Adapter_Trimmer_Quality_Module_Quality_Filtering.out.log_file
}

ch_check_sequential_mapping_indexes__commondb2_directory= ch_check_sequential_mapping_indexes__commondb2_directory.ifEmpty(ch_empty_file_1) 
ch_check_sequential_mapping_indexes__bowtieindex2_bowtieindex= ch_check_sequential_mapping_indexes__bowtieindex2_bowtieindex.ifEmpty(ch_empty_file_2) 
ch_check_sequential_mapping_indexes__bowtie2index2_bowtie2index= ch_check_sequential_mapping_indexes__bowtie2index2_bowtie2index.ifEmpty(ch_empty_file_3) 
ch_check_sequential_mapping_indexes__starindex2_starindex= ch_check_sequential_mapping_indexes__starindex2_starindex.ifEmpty(ch_empty_file_4) 


if (!(params.run_Sequential_Mapping == "yes")){
ch_quality_filtering__reads_fastq.set{ch_sequential_mapping__final_reads_fastq}
ch_sequential_mapping__bowfiles_bow = Channel.empty()
ch_sequential_mapping__bam_file_1 = Channel.empty()
ch_sequential_mapping__bam_file_2 = Channel.empty()
ch_sequential_mapping__bam_index_1 = Channel.empty()
ch_sequential_mapping__bam_index_2 = Channel.empty()
ch_sequential_mapping__filterslist_filter = Channel.empty()
ch_sequential_mapping__log_file = Channel.empty()
ch_sequential_mapping_module_sequential_mapping__bw_bigwig = Channel.empty()
} else {

Sequential_Mapping_Module_Sequential_Mapping(ch_quality_filtering__reads_fastq,ch_input__mate,ch_check_sequential_mapping_indexes__commondb2_directory,ch_check_sequential_mapping_indexes__bowtieindex2_bowtieindex,ch_check_sequential_mapping_indexes__bowtie2index2_bowtie2index,ch_check_sequential_mapping_indexes__starindex2_starindex)
ch_sequential_mapping__final_reads_fastq = Sequential_Mapping_Module_Sequential_Mapping.out.final_reads_fastq
ch_sequential_mapping__bowfiles_bow = Sequential_Mapping_Module_Sequential_Mapping.out.bowfiles_bow
ch_sequential_mapping__bam_file_1 = Sequential_Mapping_Module_Sequential_Mapping.out.bam_file_1
ch_sequential_mapping__bam_index_1 = Sequential_Mapping_Module_Sequential_Mapping.out.bam_index_1
ch_sequential_mapping__filterslist_filter = Sequential_Mapping_Module_Sequential_Mapping.out.filterslist_filter
ch_sequential_mapping__bam_file_2 = Sequential_Mapping_Module_Sequential_Mapping.out.bam_file_2
ch_sequential_mapping__bam_index_2 = Sequential_Mapping_Module_Sequential_Mapping.out.bam_index_2
ch_sequential_mapping__log_file = Sequential_Mapping_Module_Sequential_Mapping.out.log_file
ch_sequential_mapping_module_sequential_mapping__bw_bigwig = Sequential_Mapping_Module_Sequential_Mapping.out.bw_bigwig
}


RSEM_module_RSEM(ch_input__mate,ch_sequential_mapping__final_reads_fastq,ch_check_rsem_files__rsem2_rsemindex)
ch_rsem__pipe_rsem_rsemout = RSEM_module_RSEM.out.pipe_rsem_rsemout
ch_rsem_module_rsem__genome_bam_1 = RSEM_module_RSEM.out.genome_bam_1
ch_rsem_module_rsem__bam = RSEM_module_RSEM.out.bam
ch_rsem__genome_bam_2 = RSEM_module_RSEM.out.genome_bam_2


RSEM_module_file_to_set_conversion_for_bam(ch_rsem__genome_bam_2.flatten())
ch_file_to_set_conversion_for_bam__bam = RSEM_module_file_to_set_conversion_for_bam.out.bam
ch_rsem_module_file_to_set_conversion_for_bam__publishdict = RSEM_module_file_to_set_conversion_for_bam.out.publishdict


BAM_Analysis_Module_RSEM_UCSC_BAM2BigWig_converter(ch_file_to_set_conversion_for_bam__bam,ch_check_files__genomesizes2_sizes)
ch_bam_analysis_module_rsem_ucsc_bam2bigwig_converter__outputfilebw = BAM_Analysis_Module_RSEM_UCSC_BAM2BigWig_converter.out.outputfilebw


BAM_Analysis_Module_RSEM_RSeQC(ch_file_to_set_conversion_for_bam__bam,ch_check_files__bed2_bed)
ch_rsem_rseqc__result_out = BAM_Analysis_Module_RSEM_RSeQC.out.result_out


BAM_Analysis_Module_RSEM_RSeQC_Summary(ch_rsem_rseqc__result_out.collect(),ch_input__mate)
ch_bam_analysis_module_rsem_rseqc_summary__outputfiletsv = BAM_Analysis_Module_RSEM_RSeQC_Summary.out.outputfiletsv


BAM_Analysis_Module_RSEM_featureCounts(ch_file_to_set_conversion_for_bam__bam,ch_input__mate,ch_rsem_featurecounts_prep__run_params_run_parameters,ch_check_files__gtf2_gtf)
ch_rsem_featurecounts__process_tsv = BAM_Analysis_Module_RSEM_featureCounts.out.process_tsv


BAM_Analysis_Module_RSEM_summary_featureCounts(ch_rsem_featurecounts__process_tsv.collect())
ch_bam_analysis_module_rsem_summary_featurecounts__outputfile = BAM_Analysis_Module_RSEM_summary_featureCounts.out.outputfile
ch_bam_analysis_module_rsem_summary_featurecounts__outfiletsv = BAM_Analysis_Module_RSEM_summary_featureCounts.out.outfiletsv


BAM_Analysis_Module_RSEM_IGV_BAM2TDF_converter(ch_input__mate,ch_file_to_set_conversion_for_bam__bam,ch_check_files__genomesizes2_sizes)
ch_bam_analysis_module_rsem_igv_bam2tdf_converter__tdf_out = BAM_Analysis_Module_RSEM_IGV_BAM2TDF_converter.out.tdf_out


BAM_Analysis_Module_RSEM_Picard2(ch_file_to_set_conversion_for_bam__bam)
ch_rsem_picard2__metrics_out = BAM_Analysis_Module_RSEM_Picard2.out.metrics_out
ch_rsem_picard2__results_pdf = BAM_Analysis_Module_RSEM_Picard2.out.results_pdf


BAM_Analysis_Module_RSEM_Picard_Summary(ch_rsem_picard2__metrics_out.collect(),ch_input__mate,ch_rsem_picard2__results_pdf.collect())
ch_bam_analysis_module_rsem_picard_summary__outputfiletsv = BAM_Analysis_Module_RSEM_Picard_Summary.out.outputfiletsv
ch_bam_analysis_module_rsem_picard_summary__results_pdf = BAM_Analysis_Module_RSEM_Picard_Summary.out.results_pdf


RSEM_module_RSEM_Count(ch_rsem__pipe_rsem_rsemout.collect())
ch_rsem_module_rsem_count__outputfile = RSEM_module_RSEM_Count.out.outputfile
ch_rsem_count__wdir = RSEM_module_RSEM_Count.out.wdir


RSEM_module_CountData_DE(ch_rsem_count__wdir)
ch_rsem_module_countdata_de__rmarkdown = RSEM_module_CountData_DE.out.rmarkdown


RSEM_module_RSEM_Alignment_Summary(ch_rsem__pipe_rsem_rsemout.collect())
ch_rsem_alignment_summary__rsem_alignment_sum_tsv = RSEM_module_RSEM_Alignment_Summary.out.rsem_alignment_sum_tsv


Kallisto_module_kallisto_quant(ch_input__mate,ch_sequential_mapping__final_reads_fastq,ch_check_kallisto_files__kallisto2_idx,ch_check_files__gtf2_gtf,ch_check_files__genomesizes2_sizes)
ch_kallisto_quant__kallisto_directory = Kallisto_module_kallisto_quant.out.kallisto_directory
ch_kallisto_quant__bam = Kallisto_module_kallisto_quant.out.bam
ch_kallisto_module_kallisto_quant__bam_bai = Kallisto_module_kallisto_quant.out.bam_bai


BAM_Analysis_Module_Kallisto_UCSC_BAM2BigWig_converter(ch_kallisto_quant__bam,ch_check_files__genomesizes2_sizes)
ch_bam_analysis_module_kallisto_ucsc_bam2bigwig_converter__outputfilebw = BAM_Analysis_Module_Kallisto_UCSC_BAM2BigWig_converter.out.outputfilebw


BAM_Analysis_Module_Kallisto_RSeQC(ch_kallisto_quant__bam,ch_check_files__bed2_bed)
ch_kallisto_rseqc__result_out = BAM_Analysis_Module_Kallisto_RSeQC.out.result_out


BAM_Analysis_Module_Kallisto_RSeQC_Summary(ch_kallisto_rseqc__result_out.collect(),ch_input__mate)
ch_bam_analysis_module_kallisto_rseqc_summary__outputfiletsv = BAM_Analysis_Module_Kallisto_RSeQC_Summary.out.outputfiletsv


BAM_Analysis_Module_Kallisto_featureCounts(ch_kallisto_quant__bam,ch_input__mate,ch_kallisto_featurecounts_prep__run_params_run_parameters,ch_check_files__gtf2_gtf)
ch_kallisto_featurecounts__process_tsv = BAM_Analysis_Module_Kallisto_featureCounts.out.process_tsv


BAM_Analysis_Module_Kallisto_summary_featureCounts(ch_kallisto_featurecounts__process_tsv.collect())
ch_bam_analysis_module_kallisto_summary_featurecounts__outputfile = BAM_Analysis_Module_Kallisto_summary_featureCounts.out.outputfile
ch_bam_analysis_module_kallisto_summary_featurecounts__outfiletsv = BAM_Analysis_Module_Kallisto_summary_featureCounts.out.outfiletsv


BAM_Analysis_Module_Kallisto_IGV_BAM2TDF_converter(ch_input__mate,ch_kallisto_quant__bam,ch_check_files__genomesizes2_sizes)
ch_bam_analysis_module_kallisto_igv_bam2tdf_converter__tdf_out = BAM_Analysis_Module_Kallisto_IGV_BAM2TDF_converter.out.tdf_out


BAM_Analysis_Module_Kallisto_Picard2(ch_kallisto_quant__bam)
ch_kallisto_picard2__metrics_out = BAM_Analysis_Module_Kallisto_Picard2.out.metrics_out
ch_kallisto_picard2__results_pdf = BAM_Analysis_Module_Kallisto_Picard2.out.results_pdf


BAM_Analysis_Module_Kallisto_Picard_Summary(ch_kallisto_picard2__metrics_out.collect(),ch_input__mate,ch_kallisto_picard2__results_pdf.collect())
ch_bam_analysis_module_kallisto_picard_summary__outputfiletsv = BAM_Analysis_Module_Kallisto_Picard_Summary.out.outputfiletsv
ch_bam_analysis_module_kallisto_picard_summary__results_pdf = BAM_Analysis_Module_Kallisto_Picard_Summary.out.results_pdf


Kallisto_module_Kallisto_transcript_to_gene_count(ch_kallisto_quant__kallisto_directory,ch_check_files__gtf2_gtf)
ch_kallisto_transcript_to_gene_count__newoutdir_directory = Kallisto_module_Kallisto_transcript_to_gene_count.out.newoutdir_directory


Kallisto_module_Kallisto_Summary(ch_kallisto_transcript_to_gene_count__newoutdir_directory.collect(),ch_check_files__gtf2_gtf)
ch_kallisto_module_kallisto_summary__outputfile = Kallisto_module_Kallisto_Summary.out.outputfile


Kallisto_module_Kallisto_Alignment_Summary(ch_kallisto_quant__kallisto_directory.collect())
ch_kallisto_alignment_summary__kallisto_alignment_sum_tsv = Kallisto_module_Kallisto_Alignment_Summary.out.kallisto_alignment_sum_tsv


if (!(params.run_Split_Fastq == "yes")){
ch_sequential_mapping__final_reads_fastq.set{ch_splitfastq__split_fastq}
} else {

SplitFastq(ch_input__mate,ch_sequential_mapping__final_reads_fastq.map(flatPairsClosure).splitFastq(splitFastqParams).map(groupPairsClosure))
ch_splitfastq__split_fastq = SplitFastq.out.split_fastq
}


HISAT2_Module_Map_HISAT2(ch_input__mate,ch_splitfastq__split_fastq,ch_check_hisat2_files__hisat2new_index)
ch_map_hisat2__newname_bam = HISAT2_Module_Map_HISAT2.out.newname_bam
ch_map_hisat2__newname_align_summary_txt = HISAT2_Module_Map_HISAT2.out.newname_align_summary_txt
ch_hisat2_module_map_hisat2__newname_flagstat_txt_out = HISAT2_Module_Map_HISAT2.out.newname_flagstat_txt_out


HISAT2_Module_Merge_Bam(ch_map_hisat2__newname_bam.groupTuple())
ch_hisat2_module_merge_bam__bam = HISAT2_Module_Merge_Bam.out.bam
ch_hisat2_module_merge_bam__sorted_bai = HISAT2_Module_Merge_Bam.out.sorted_bai
ch_merge_bam__sorted_bam = HISAT2_Module_Merge_Bam.out.sorted_bam


BAM_Analysis_Module_HISAT2_UCSC_BAM2BigWig_converter(ch_merge_bam__sorted_bam,ch_check_files__genomesizes2_sizes)
ch_bam_analysis_module_hisat2_ucsc_bam2bigwig_converter__outputfilebw = BAM_Analysis_Module_HISAT2_UCSC_BAM2BigWig_converter.out.outputfilebw


BAM_Analysis_Module_HISAT2_RSeQC(ch_merge_bam__sorted_bam,ch_check_files__bed2_bed)
ch_hisat2_rseqc__result_out = BAM_Analysis_Module_HISAT2_RSeQC.out.result_out


BAM_Analysis_Module_HISAT2_RSeQC_Summary(ch_hisat2_rseqc__result_out.collect(),ch_input__mate)
ch_bam_analysis_module_hisat2_rseqc_summary__outputfiletsv = BAM_Analysis_Module_HISAT2_RSeQC_Summary.out.outputfiletsv


BAM_Analysis_Module_HISAT2_featureCounts(ch_merge_bam__sorted_bam,ch_input__mate,ch_hisat2_featurecounts_prep__run_params_run_parameters,ch_check_files__gtf2_gtf)
ch_hisat2_featurecounts__process_tsv = BAM_Analysis_Module_HISAT2_featureCounts.out.process_tsv


BAM_Analysis_Module_HISAT2_summary_featureCounts(ch_hisat2_featurecounts__process_tsv.collect())
ch_bam_analysis_module_hisat2_summary_featurecounts__outputfile = BAM_Analysis_Module_HISAT2_summary_featureCounts.out.outputfile
ch_bam_analysis_module_hisat2_summary_featurecounts__outfiletsv = BAM_Analysis_Module_HISAT2_summary_featureCounts.out.outfiletsv


BAM_Analysis_Module_HISAT2_IGV_BAM2TDF_converter(ch_input__mate,ch_merge_bam__sorted_bam,ch_check_files__genomesizes2_sizes)
ch_bam_analysis_module_hisat2_igv_bam2tdf_converter__tdf_out = BAM_Analysis_Module_HISAT2_IGV_BAM2TDF_converter.out.tdf_out


BAM_Analysis_Module_HISAT2_Picard2(ch_merge_bam__sorted_bam)
ch_hisat2_picard2__metrics_out = BAM_Analysis_Module_HISAT2_Picard2.out.metrics_out
ch_hisat2_picard2__results_pdf = BAM_Analysis_Module_HISAT2_Picard2.out.results_pdf


BAM_Analysis_Module_HISAT2_Picard_Summary(ch_hisat2_picard2__metrics_out.collect(),ch_input__mate,ch_hisat2_picard2__results_pdf.collect())
ch_bam_analysis_module_hisat2_picard_summary__outputfiletsv = BAM_Analysis_Module_HISAT2_Picard_Summary.out.outputfiletsv
ch_bam_analysis_module_hisat2_picard_summary__results_pdf = BAM_Analysis_Module_HISAT2_Picard_Summary.out.results_pdf


HISAT2_Module_HISAT2_Summary(ch_map_hisat2__newname_align_summary_txt.groupTuple())
ch_hisat2_summary__outputfile = HISAT2_Module_HISAT2_Summary.out.outputfile
ch_hisat2_summary__hisat2_alignment_sum_name = HISAT2_Module_HISAT2_Summary.out.hisat2_alignment_sum_name


HISAT2_Module_Merge_TSV_Files(ch_hisat2_summary__outputfile.collect(),ch_hisat2_summary__hisat2_alignment_sum_name.collect())
ch_merge_tsv_files__outputfiletsv = HISAT2_Module_Merge_TSV_Files.out.outputfiletsv


Tophat2_Module_Map_Tophat2(ch_input__mate,ch_splitfastq__split_fastq,ch_check_tophat2_files__bowtie2_bowtie2index,ch_check_files__gtf2_gtf)
ch_map_tophat2__newname_bam = Tophat2_Module_Map_Tophat2.out.newname_bam
ch_tophat2_module_map_tophat2__newname_unmapped_bam = Tophat2_Module_Map_Tophat2.out.newname_unmapped_bam
ch_map_tophat2__newname_align_summary_txt = Tophat2_Module_Map_Tophat2.out.newname_align_summary_txt


Tophat2_Module_Merge_Bam(ch_map_tophat2__newname_bam.groupTuple())
ch_tophat2_module_merge_bam__bam = Tophat2_Module_Merge_Bam.out.bam
ch_tophat2_module_merge_bam__sorted_bai = Tophat2_Module_Merge_Bam.out.sorted_bai
ch_merge_bam__sorted_bam_2 = Tophat2_Module_Merge_Bam.out.sorted_bam


BAM_Analysis_Module_Tophat2_UCSC_BAM2BigWig_converter(ch_merge_bam__sorted_bam_2,ch_check_files__genomesizes2_sizes)
ch_bam_analysis_module_tophat2_ucsc_bam2bigwig_converter__outputfilebw = BAM_Analysis_Module_Tophat2_UCSC_BAM2BigWig_converter.out.outputfilebw


BAM_Analysis_Module_Tophat2_RSeQC(ch_merge_bam__sorted_bam_2,ch_check_files__bed2_bed)
ch_tophat2_rseqc__result_out = BAM_Analysis_Module_Tophat2_RSeQC.out.result_out


BAM_Analysis_Module_Tophat2_RSeQC_Summary(ch_tophat2_rseqc__result_out.collect(),ch_input__mate)
ch_bam_analysis_module_tophat2_rseqc_summary__outputfiletsv = BAM_Analysis_Module_Tophat2_RSeQC_Summary.out.outputfiletsv


BAM_Analysis_Module_Tophat2_featureCounts(ch_merge_bam__sorted_bam_2,ch_input__mate,ch_tophat2_featurecounts_prep__run_params_run_parameters,ch_check_files__gtf2_gtf)
ch_tophat2_featurecounts__process_tsv = BAM_Analysis_Module_Tophat2_featureCounts.out.process_tsv


BAM_Analysis_Module_Tophat2_summary_featureCounts(ch_tophat2_featurecounts__process_tsv.collect())
ch_bam_analysis_module_tophat2_summary_featurecounts__outputfile = BAM_Analysis_Module_Tophat2_summary_featureCounts.out.outputfile
ch_bam_analysis_module_tophat2_summary_featurecounts__outfiletsv = BAM_Analysis_Module_Tophat2_summary_featureCounts.out.outfiletsv


BAM_Analysis_Module_Tophat2_IGV_BAM2TDF_converter(ch_input__mate,ch_merge_bam__sorted_bam_2,ch_check_files__genomesizes2_sizes)
ch_bam_analysis_module_tophat2_igv_bam2tdf_converter__tdf_out = BAM_Analysis_Module_Tophat2_IGV_BAM2TDF_converter.out.tdf_out


BAM_Analysis_Module_Tophat2_Picard2(ch_merge_bam__sorted_bam_2)
ch_tophat2_picard2__metrics_out = BAM_Analysis_Module_Tophat2_Picard2.out.metrics_out
ch_tophat2_picard2__results_pdf = BAM_Analysis_Module_Tophat2_Picard2.out.results_pdf


BAM_Analysis_Module_Tophat2_Picard_Summary(ch_tophat2_picard2__metrics_out.collect(),ch_input__mate,ch_tophat2_picard2__results_pdf.collect())
ch_bam_analysis_module_tophat2_picard_summary__outputfiletsv = BAM_Analysis_Module_Tophat2_Picard_Summary.out.outputfiletsv
ch_bam_analysis_module_tophat2_picard_summary__results_pdf = BAM_Analysis_Module_Tophat2_Picard_Summary.out.results_pdf


Tophat2_Module_Merge_Tophat_Summary(ch_map_tophat2__newname_align_summary_txt.groupTuple(),ch_input__mate)
ch_merge_tophat_summary__tophat_sum_tsv = Tophat2_Module_Merge_Tophat_Summary.out.tophat_sum_tsv
ch_merge_tophat_summary__tophat2_alignment_sum_name = Tophat2_Module_Merge_Tophat_Summary.out.tophat2_alignment_sum_name


Tophat2_Module_Merge_TSV_Files(ch_merge_tophat_summary__tophat_sum_tsv.collect(),ch_merge_tophat_summary__tophat2_alignment_sum_name.collect())
ch_merge_tsv_files__outputfiletsv_2 = Tophat2_Module_Merge_TSV_Files.out.outputfiletsv


Sequential_Mapping_Module_Sequential_Mapping_Bam_Dedup_count(ch_sequential_mapping__bam_file_2.collect(),ch_sequential_mapping__bam_index_2.collect(),ch_check_sequential_mapping_indexes__bowtieindex2_bowtieindex,ch_check_sequential_mapping_indexes__bowtie2index2_bowtie2index,ch_check_sequential_mapping_indexes__starindex2_starindex,ch_check_sequential_mapping_indexes__commondb2_directory)
ch_sequential_mapping_module_sequential_mapping_bam_dedup_count__outputfiletsv = Sequential_Mapping_Module_Sequential_Mapping_Bam_Dedup_count.out.outputfiletsv


Sequential_Mapping_Module_Sequential_Mapping_Bam_count(ch_sequential_mapping__bam_file_1.collect(),ch_sequential_mapping__bam_index_1.collect(),ch_check_sequential_mapping_indexes__bowtieindex2_bowtieindex,ch_check_sequential_mapping_indexes__bowtie2index2_bowtie2index,ch_check_sequential_mapping_indexes__starindex2_starindex,ch_check_sequential_mapping_indexes__commondb2_directory)
ch_sequential_mapping_module_sequential_mapping_bam_count__outputfiletsv = Sequential_Mapping_Module_Sequential_Mapping_Bam_count.out.outputfiletsv


Sequential_Mapping_Module_Deduplication_Summary(ch_sequential_mapping__log_file.collect(),ch_input__mate)
ch_sequential_mapping_module_deduplication_summary__deduplication_summary_tsv = Sequential_Mapping_Module_Deduplication_Summary.out.deduplication_summary_tsv


Sequential_Mapping_Module_Sequential_Mapping_Summary(ch_sequential_mapping__bowfiles_bow,ch_input__mate,ch_sequential_mapping__filterslist_filter)
ch_sequential_mapping_summary__outputfiletsv = Sequential_Mapping_Module_Sequential_Mapping_Summary.out.outputfiletsv
ch_sequential_mapping_summary__sequential_mapping_sum_name = Sequential_Mapping_Module_Sequential_Mapping_Summary.out.sequential_mapping_sum_name


Sequential_Mapping_Module_Merge_TSV_Files(ch_sequential_mapping_summary__outputfiletsv.collect(),ch_sequential_mapping_summary__sequential_mapping_sum_name.collect())
ch_merge_tsv_files__outputfiletsv_3 = Sequential_Mapping_Module_Merge_TSV_Files.out.outputfiletsv


Sequential_Mapping_Module_Sequential_Mapping_Short_Summary(ch_merge_tsv_files__outputfiletsv_3)
ch_sequential_mapping_short_summary__sequential_mapping_short_sum_tsv = Sequential_Mapping_Module_Sequential_Mapping_Short_Summary.out.sequential_mapping_short_sum_tsv
ch_sequential_mapping_module_sequential_mapping_short_summary__sequential_mapping_detailed_sum_tsv = Sequential_Mapping_Module_Sequential_Mapping_Short_Summary.out.sequential_mapping_detailed_sum_tsv


Adapter_Trimmer_Quality_Module_Quality_Filtering_Summary(ch_quality_filtering__log_file.collect(),ch_input__mate)
ch_quality_filtering_summary__quality_filter_summary_tsv = Adapter_Trimmer_Quality_Module_Quality_Filtering_Summary.out.quality_filter_summary_tsv


Adapter_Trimmer_Quality_Module_Umitools_Summary(ch_umiextract__log_file.collect(),ch_input__mate)
ch_umitools_summary__umitools_summary_tsv = Adapter_Trimmer_Quality_Module_Umitools_Summary.out.umitools_summary_tsv


Adapter_Trimmer_Quality_Module_Adapter_Removal_Summary(ch_adapter_removal__log_file.collect(),ch_input__mate)
ch_adapter_removal_summary__adapter_removal_summary_tsv = Adapter_Trimmer_Quality_Module_Adapter_Removal_Summary.out.adapter_removal_summary_tsv
ch_adapter_trimmer_quality_module_adapter_removal_summary__adapter_removal_detailed_summary_tsv = Adapter_Trimmer_Quality_Module_Adapter_Removal_Summary.out.adapter_removal_detailed_summary_tsv


if (!((params.run_FastQC && params.run_FastQC == "yes" && params.run_Adapter_Removal && params.run_Adapter_Removal == "yes"))){
ch_adapter_removal__reads_fastq.set{ch_adapter_trimmer_quality_module_fastqc_after_adapter_removal__reads_fastq}
ch_fastqc_after_adapter_removal__html_zip_html = Channel.empty()
} else {

Adapter_Trimmer_Quality_Module_FastQC_after_Adapter_Removal(ch_input__mate,ch_adapter_removal__reads_fastq)
ch_fastqc_after_adapter_removal__html_zip_html = Adapter_Trimmer_Quality_Module_FastQC_after_Adapter_Removal.out.html_zip_html
ch_adapter_trimmer_quality_module_fastqc_after_adapter_removal__reads_fastq = Adapter_Trimmer_Quality_Module_FastQC_after_Adapter_Removal.out.reads_fastq
}


STAR_Module_Check_Build_STAR_Index(ch_check_files__genome2_fasta,ch_check_files__gtf2_gtf)
ch_check_build_star_index__starindex = STAR_Module_Check_Build_STAR_Index.out.starindex

ch_check_build_star_index__starindex= ch_check_build_star_index__starindex.ifEmpty(ch_empty_file_1) 


if (!((params.run_STAR && (params.run_STAR == "yes")) || !params.run_STAR)){
ch_check_build_star_index__starindex.set{ch_check_star_files__star2_starindex}
} else {

STAR_Module_check_STAR_files(ch_check_build_star_index__starindex)
ch_check_star_files__star2_starindex = STAR_Module_check_STAR_files.out.star2_starindex
}


STAR_Module_Map_STAR(ch_input__mate,ch_splitfastq__split_fastq,ch_check_star_files__star2_starindex)
ch_map_star__newname_log_final_out = STAR_Module_Map_STAR.out.newname_log_final_out
ch_star_module_map_star__newname_flagstat_txt = STAR_Module_Map_STAR.out.newname_flagstat_txt
ch_map_star__newname_log_out = STAR_Module_Map_STAR.out.newname_log_out
ch_map_star__newname_bam = STAR_Module_Map_STAR.out.newname_bam
ch_map_star__newname_sj_out_tab = STAR_Module_Map_STAR.out.newname_sj_out_tab
ch_map_star__newname_log_progress_out = STAR_Module_Map_STAR.out.newname_log_progress_out
ch_map_star__newname_aligned_totranscriptome_out_bam = STAR_Module_Map_STAR.out.newname_aligned_totranscriptome_out_bam


STAR_Module_Merge_Bam_and_create_sense_antisense(ch_map_star__newname_bam.groupTuple(),ch_input__mate)
ch_star_module_merge_bam_and_create_sense_antisense__bam_index = STAR_Module_Merge_Bam_and_create_sense_antisense.out.bam_index
ch_merge_bam_and_create_sense_antisense__sorted_bam = STAR_Module_Merge_Bam_and_create_sense_antisense.out.sorted_bam


STAR_Module_file_to_set_conversion_for_bam(ch_merge_bam_and_create_sense_antisense__sorted_bam.flatten())
ch_file_to_set_conversion_for_bam__bam_2 = STAR_Module_file_to_set_conversion_for_bam.out.bam
ch_star_module_file_to_set_conversion_for_bam__publishdict = STAR_Module_file_to_set_conversion_for_bam.out.publishdict


BAM_Analysis_Module_STAR_UCSC_BAM2BigWig_converter(ch_file_to_set_conversion_for_bam__bam_2,ch_check_files__genomesizes2_sizes)
ch_bam_analysis_module_star_ucsc_bam2bigwig_converter__outputfilebw = BAM_Analysis_Module_STAR_UCSC_BAM2BigWig_converter.out.outputfilebw


BAM_Analysis_Module_STAR_RSeQC(ch_file_to_set_conversion_for_bam__bam_2,ch_check_files__bed2_bed)
ch_star_rseqc__result_out = BAM_Analysis_Module_STAR_RSeQC.out.result_out


BAM_Analysis_Module_STAR_RSeQC_Summary(ch_star_rseqc__result_out.collect(),ch_input__mate)
ch_bam_analysis_module_star_rseqc_summary__outputfiletsv = BAM_Analysis_Module_STAR_RSeQC_Summary.out.outputfiletsv


BAM_Analysis_Module_STAR_featureCounts(ch_file_to_set_conversion_for_bam__bam_2,ch_input__mate,ch_star_featurecounts_prep__run_params_run_parameters,ch_check_files__gtf2_gtf)
ch_star_featurecounts__process_tsv = BAM_Analysis_Module_STAR_featureCounts.out.process_tsv


BAM_Analysis_Module_STAR_summary_featureCounts(ch_star_featurecounts__process_tsv.collect())
ch_bam_analysis_module_star_summary_featurecounts__outputfile = BAM_Analysis_Module_STAR_summary_featureCounts.out.outputfile
ch_bam_analysis_module_star_summary_featurecounts__outfiletsv = BAM_Analysis_Module_STAR_summary_featureCounts.out.outfiletsv


BAM_Analysis_Module_STAR_IGV_BAM2TDF_converter(ch_input__mate,ch_file_to_set_conversion_for_bam__bam_2,ch_check_files__genomesizes2_sizes)
ch_bam_analysis_module_star_igv_bam2tdf_converter__tdf_out = BAM_Analysis_Module_STAR_IGV_BAM2TDF_converter.out.tdf_out


BAM_Analysis_Module_STAR_Picard2(ch_file_to_set_conversion_for_bam__bam_2)
ch_star_picard2__metrics_out = BAM_Analysis_Module_STAR_Picard2.out.metrics_out
ch_star_picard2__results_pdf = BAM_Analysis_Module_STAR_Picard2.out.results_pdf


BAM_Analysis_Module_STAR_Picard_Summary(ch_star_picard2__metrics_out.collect(),ch_input__mate,ch_star_picard2__results_pdf.collect())
ch_bam_analysis_module_star_picard_summary__outputfiletsv = BAM_Analysis_Module_STAR_Picard_Summary.out.outputfiletsv
ch_bam_analysis_module_star_picard_summary__results_pdf = BAM_Analysis_Module_STAR_Picard_Summary.out.results_pdf


STAR_Module_STAR_Summary(ch_map_star__newname_log_final_out.groupTuple(),ch_map_star__newname_log_out.groupTuple(),ch_map_star__newname_log_progress_out.groupTuple(),ch_map_star__newname_sj_out_tab.groupTuple())
ch_star_summary__outputfile = STAR_Module_STAR_Summary.out.outputfile
ch_star_summary__out_tab_out = STAR_Module_STAR_Summary.out.out_tab_out
ch_star_summary__star_alignment_sum_name = STAR_Module_STAR_Summary.out.star_alignment_sum_name


STAR_Module_merge_tsv_files_with_same_header(ch_star_summary__outputfile.collect(),ch_star_summary__star_alignment_sum_name.collect())
ch_merge_tsv_files_with_same_header__outputfiletsv = STAR_Module_merge_tsv_files_with_same_header.out.outputfiletsv

ch_merge_tsv_files_with_same_header__outputfiletsv= ch_merge_tsv_files_with_same_header__outputfiletsv.ifEmpty(ch_empty_file_1) 
ch_sequential_mapping_short_summary__sequential_mapping_short_sum_tsv= ch_sequential_mapping_short_summary__sequential_mapping_short_sum_tsv.ifEmpty(ch_empty_file_2) 
ch_merge_tsv_files__outputfiletsv= ch_merge_tsv_files__outputfiletsv.ifEmpty(ch_empty_file_3) 
ch_rsem_alignment_summary__rsem_alignment_sum_tsv= ch_rsem_alignment_summary__rsem_alignment_sum_tsv.ifEmpty(ch_empty_file_4) 
ch_merge_tsv_files__outputfiletsv_2= ch_merge_tsv_files__outputfiletsv_2.ifEmpty(ch_empty_file_5) 
ch_adapter_removal_summary__adapter_removal_summary_tsv= ch_adapter_removal_summary__adapter_removal_summary_tsv.ifEmpty(ch_empty_file_6) 
ch_trimmer_removal_summary__trimmer_summary_tsv= ch_trimmer_removal_summary__trimmer_summary_tsv.ifEmpty(ch_empty_file_7) 
ch_quality_filtering_summary__quality_filter_summary_tsv= ch_quality_filtering_summary__quality_filter_summary_tsv.ifEmpty(ch_empty_file_8) 
ch_umitools_summary__umitools_summary_tsv= ch_umitools_summary__umitools_summary_tsv.ifEmpty(ch_empty_file_9) 
ch_kallisto_alignment_summary__kallisto_alignment_sum_tsv= ch_kallisto_alignment_summary__kallisto_alignment_sum_tsv.ifEmpty(ch_empty_file_10) 


Overall_Summary(ch_merge_tsv_files_with_same_header__outputfiletsv,ch_sequential_mapping_short_summary__sequential_mapping_short_sum_tsv,ch_merge_tsv_files__outputfiletsv,ch_rsem_alignment_summary__rsem_alignment_sum_tsv,ch_merge_tsv_files__outputfiletsv_2,ch_adapter_removal_summary__adapter_removal_summary_tsv,ch_trimmer_removal_summary__trimmer_summary_tsv,ch_quality_filtering_summary__quality_filter_summary_tsv,ch_umitools_summary__umitools_summary_tsv,ch_kallisto_alignment_summary__kallisto_alignment_sum_tsv,ch_unresolved__overall_summary__outfiletsv,ch_unresolved__overall_summary__outfiletsv)
ch_overall_summary__overall_summary_tsv = Overall_Summary.out.overall_summary_tsv


MultiQC(ch_map_tophat2__newname_align_summary_txt.flatten().toList(),ch_rsem__pipe_rsem_rsemout.flatten().toList(),ch_star_summary__out_tab_out.flatten().toList(),ch_unresolved__multiqc__outputfiletsv,ch_fastqc__html_zip_html.flatten().toList(),ch_sequential_mapping__bowfiles_bow.flatten().toList(),ch_tophat2_rseqc__result_out.flatten().toList(),ch_rsem_rseqc__result_out.flatten().toList(),ch_star_rseqc__result_out.flatten().toList(),ch_hisat2_rseqc__result_out.flatten().toList(),ch_unresolved__multiqc__resultsdir,ch_unresolved__multiqc__outputfileout,ch_unresolved__multiqc__bowout,ch_kallisto_quant__kallisto_directory.flatten().toList(),ch_kallisto_rseqc__result_out.flatten().toList(),ch_fastqc_after_adapter_removal__html_zip_html.flatten().toList(),ch_unresolved__multiqc__outputdir,ch_unresolved__multiqc__outputdir)
ch_multiqc__multiqc_report_html = MultiQC.out.multiqc_report_html


STAR_Module_merge_transcriptome_bam(ch_map_star__newname_aligned_totranscriptome_out_bam.groupTuple())
ch_star_module_merge_transcriptome_bam__bam = STAR_Module_merge_transcriptome_bam.out.bam
ch_star_module_merge_transcriptome_bam__sorted_bai = STAR_Module_merge_transcriptome_bam.out.sorted_bai
ch_star_module_merge_transcriptome_bam__sorted_bam = STAR_Module_merge_transcriptome_bam.out.sorted_bam


}

workflow.onComplete {
println "##Pipeline execution summary##"
println "---------------------------"
println "##Completed at: $workflow.complete"
println "##Duration: ${workflow.duration}"
println "##Success: ${workflow.success ? 'OK' : 'failed' }"
println "##Exit status: ${workflow.exitStatus}"
}
