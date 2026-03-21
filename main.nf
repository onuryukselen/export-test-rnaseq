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

Channel.value(params.run_FeatureCounts_after_STAR).set{g_179_0_g253_125}
Channel.value(params.run_FeatureCounts_after_Hisat2).set{g_188_0_g252_125}
Channel.value(params.run_FeatureCounts_after_Tophat2).set{g_189_0_g254_125}
Channel.value(params.run_FeatureCounts_after_RSEM).set{g_203_0_g251_125}
Channel.value(params.run_FeatureCounts_after_Kallisto).set{g_225_0_g255_125}
Channel.value(params.mate).set{g_229_0_g_127}
(g_229_1_g247_3,g_229_0_g247_14,g_229_0_g248_36,g_229_0_g249_14,g_229_0_g250_26,g_229_1_g251_82,g_229_1_g251_95,g_229_0_g251_131,g_229_1_g251_133,g_229_1_g252_82,g_229_1_g252_95,g_229_0_g252_131,g_229_1_g252_133,g_229_1_g253_82,g_229_1_g253_95,g_229_0_g253_131,g_229_1_g253_133,g_229_1_g254_82,g_229_1_g254_95,g_229_0_g254_131,g_229_1_g254_133,g_229_1_g255_82,g_229_1_g255_95,g_229_0_g255_131,g_229_1_g255_133,g_229_1_g256_26,g_229_1_g256_30,g_229_1_g256_46,g_229_1_g257_11,g_229_1_g257_16,g_229_1_g257_19,g_229_1_g257_20,g_229_1_g257_21,g_229_1_g257_24,g_229_1_g257_23,g_229_0_g257_28,g_229_0_g257_31,g_229_1_g257_18,g_229_0_g264_31,g_229_1_g264_30) = [g_229_0_g_127,g_229_0_g_127,g_229_0_g_127,g_229_0_g_127,g_229_0_g_127,g_229_0_g_127,g_229_0_g_127,g_229_0_g_127,g_229_0_g_127,g_229_0_g_127,g_229_0_g_127,g_229_0_g_127,g_229_0_g_127,g_229_0_g_127,g_229_0_g_127,g_229_0_g_127,g_229_0_g_127,g_229_0_g_127,g_229_0_g_127,g_229_0_g_127,g_229_0_g_127,g_229_0_g_127,g_229_0_g_127,g_229_0_g_127,g_229_0_g_127,g_229_0_g_127,g_229_0_g_127,g_229_0_g_127,g_229_0_g_127,g_229_0_g_127,g_229_0_g_127,g_229_0_g_127,g_229_0_g_127,g_229_0_g_127,g_229_0_g_127,g_229_0_g_127,g_229_0_g_127,g_229_0_g_127,g_229_0_g_127,g_229_0_g_127]
if (params.reads){
Channel
	.fromFilePairs( params.reads,checkExists:true , size: params.mate == "single" ? 1 : params.mate == "pair" ? 2 : params.mate == "triple" ? 3 : params.mate == "quadruple" ? 4 : -1 ) 
	.set{g_230_1_g257_28}
  } else {  
	g_230_1_g257_28 = Channel.empty()
 }

include { Check_and_Build_Module_Check_Genome_GTF } from './processes/check_and_build_module_check_genome_gtf/main'
include { Check_and_Build_Module_Check_chrom_sizes_and_index } from './processes/check_and_build_module_check_chrom_sizes_and_index/main'
include { Check_and_Build_Module_Check_BED12 } from './processes/check_and_build_module_check_bed12/main'
include { Check_and_Build_Module_check_files } from './processes/check_and_build_module_check_files/main'
include { Tophat2_Module_Check_Build_Bowtie2_Index } from './processes/tophat2_module_check_build_bowtie2_index/main'
include { Tophat2_Module_check_Tophat2_files } from './processes/tophat2_module_check_tophat2_files/main'
include { Kallisto_module_Check_Build_Kallisto_Index } from './processes/kallisto_module_check_build_kallisto_index/main'
include { Kallisto_module_check_kallisto_files } from './processes/kallisto_module_check_kallisto_files/main'
include { HISAT2_Module_Check_Build_Hisat2_Index } from './processes/hisat2_module_check_build_hisat2_index/main'
include { HISAT2_Module_check_Hisat2_files } from './processes/hisat2_module_check_hisat2_files/main'
include { RSEM_module_Check_Build_Rsem_Index } from './processes/rsem_module_check_build_rsem_index/main'
include { RSEM_module_check_RSEM_files } from './processes/rsem_module_check_rsem_files/main'
include { BAM_Analysis_Module_RSEM_featureCounts_Prep } from './processes/bam_analysis_module_rsem_featurecounts_prep/main'
include { BAM_Analysis_Module_HISAT2_featureCounts_Prep } from './processes/bam_analysis_module_hisat2_featurecounts_prep/main'
include { BAM_Analysis_Module_STAR_featureCounts_Prep } from './processes/bam_analysis_module_star_featurecounts_prep/main'
include { BAM_Analysis_Module_Tophat2_featureCounts_Prep } from './processes/bam_analysis_module_tophat2_featurecounts_prep/main'
include { BAM_Analysis_Module_Kallisto_featureCounts_Prep } from './processes/bam_analysis_module_kallisto_featurecounts_prep/main'
include { Sequential_Mapping_Module_Download_build_sequential_mapping_indexes } from './processes/sequential_mapping_module_download_build_sequential_mapping_indexes/main'
include { Sequential_Mapping_Module_Check_Sequential_Mapping_Indexes } from './processes/sequential_mapping_module_check_sequential_mapping_indexes/main'
include { Adapter_Trimmer_Quality_Module_FastQC } from './processes/adapter_trimmer_quality_module_fastqc/main'
include { Adapter_Trimmer_Quality_Module_Adapter_Removal } from './processes/adapter_trimmer_quality_module_adapter_removal/main'
include { Adapter_Trimmer_Quality_Module_UMIextract } from './processes/adapter_trimmer_quality_module_umiextract/main'
include { Adapter_Trimmer_Quality_Module_Trimmer } from './processes/adapter_trimmer_quality_module_trimmer/main'
include { Adapter_Trimmer_Quality_Module_Trimmer_Removal_Summary } from './processes/adapter_trimmer_quality_module_trimmer_removal_summary/main'
include { Adapter_Trimmer_Quality_Module_Quality_Filtering } from './processes/adapter_trimmer_quality_module_quality_filtering/main'
include { Sequential_Mapping_Module_Sequential_Mapping } from './processes/sequential_mapping_module_sequential_mapping/main'
include { RSEM_module_RSEM } from './processes/rsem_module_rsem/main'
include { RSEM_module_file_to_set_conversion_for_bam } from './processes/rsem_module_file_to_set_conversion_for_bam/main'
include { BAM_Analysis_Module_RSEM_UCSC_BAM2BigWig_converter } from './processes/bam_analysis_module_rsem_ucsc_bam2bigwig_converter/main'
include { BAM_Analysis_Module_RSEM_RSeQC } from './processes/bam_analysis_module_rsem_rseqc/main'
include { BAM_Analysis_Module_RSEM_RSeQC_Summary } from './processes/bam_analysis_module_rsem_rseqc_summary/main'
include { BAM_Analysis_Module_RSEM_featureCounts } from './processes/bam_analysis_module_rsem_featurecounts/main'
include { BAM_Analysis_Module_RSEM_summary_featureCounts } from './processes/bam_analysis_module_rsem_summary_featurecounts/main'
include { BAM_Analysis_Module_RSEM_IGV_BAM2TDF_converter } from './processes/bam_analysis_module_rsem_igv_bam2tdf_converter/main'
include { BAM_Analysis_Module_RSEM_Picard } from './processes/bam_analysis_module_rsem_picard/main'
include { BAM_Analysis_Module_RSEM_Picard_Summary } from './processes/bam_analysis_module_rsem_picard_summary/main'
include { RSEM_module_RSEM_Count } from './processes/rsem_module_rsem_count/main'
include { RSEM_module_CountData_DE } from './processes/rsem_module_countdata_de/main'
include { RSEM_module_RSEM_Alignment_Summary } from './processes/rsem_module_rsem_alignment_summary/main'
include { Kallisto_module_kallisto_quant } from './processes/kallisto_module_kallisto_quant/main'
include { BAM_Analysis_Module_Kallisto_UCSC_BAM2BigWig_converter } from './processes/bam_analysis_module_kallisto_ucsc_bam2bigwig_converter/main'
include { BAM_Analysis_Module_Kallisto_RSeQC } from './processes/bam_analysis_module_kallisto_rseqc/main'
include { BAM_Analysis_Module_Kallisto_RSeQC_Summary } from './processes/bam_analysis_module_kallisto_rseqc_summary/main'
include { BAM_Analysis_Module_Kallisto_featureCounts } from './processes/bam_analysis_module_kallisto_featurecounts/main'
include { BAM_Analysis_Module_Kallisto_summary_featureCounts } from './processes/bam_analysis_module_kallisto_summary_featurecounts/main'
include { BAM_Analysis_Module_Kallisto_IGV_BAM2TDF_converter } from './processes/bam_analysis_module_kallisto_igv_bam2tdf_converter/main'
include { BAM_Analysis_Module_Kallisto_Picard } from './processes/bam_analysis_module_kallisto_picard/main'
include { BAM_Analysis_Module_Kallisto_Picard_Summary } from './processes/bam_analysis_module_kallisto_picard_summary/main'
include { Kallisto_module_Kallisto_transcript_to_gene_count } from './processes/kallisto_module_kallisto_transcript_to_gene_count/main'
include { Kallisto_module_Kallisto_Summary } from './processes/kallisto_module_kallisto_summary/main'
include { Kallisto_module_Kallisto_Alignment_Summary } from './processes/kallisto_module_kallisto_alignment_summary/main'
include { SplitFastq } from './processes/splitfastq/main'
include { HISAT2_Module_Map_HISAT2 } from './processes/hisat2_module_map_hisat2/main'
include { HISAT2_Module_Merge_Bam } from './processes/hisat2_module_merge_bam/main'
include { BAM_Analysis_Module_HISAT2_UCSC_BAM2BigWig_converter } from './processes/bam_analysis_module_hisat2_ucsc_bam2bigwig_converter/main'
include { BAM_Analysis_Module_HISAT2_RSeQC } from './processes/bam_analysis_module_hisat2_rseqc/main'
include { BAM_Analysis_Module_HISAT2_RSeQC_Summary } from './processes/bam_analysis_module_hisat2_rseqc_summary/main'
include { BAM_Analysis_Module_HISAT2_featureCounts } from './processes/bam_analysis_module_hisat2_featurecounts/main'
include { BAM_Analysis_Module_HISAT2_summary_featureCounts } from './processes/bam_analysis_module_hisat2_summary_featurecounts/main'
include { BAM_Analysis_Module_HISAT2_IGV_BAM2TDF_converter } from './processes/bam_analysis_module_hisat2_igv_bam2tdf_converter/main'
include { BAM_Analysis_Module_HISAT2_Picard } from './processes/bam_analysis_module_hisat2_picard/main'
include { BAM_Analysis_Module_HISAT2_Picard_Summary } from './processes/bam_analysis_module_hisat2_picard_summary/main'
include { HISAT2_Module_HISAT2_Summary } from './processes/hisat2_module_hisat2_summary/main'
include { HISAT2_Module_Merge_TSV_Files } from './processes/hisat2_module_merge_tsv_files/main'
include { Tophat2_Module_Map_Tophat2 } from './processes/tophat2_module_map_tophat2/main'
include { Tophat2_Module_Merge_Bam } from './processes/tophat2_module_merge_bam/main'
include { BAM_Analysis_Module_Tophat2_UCSC_BAM2BigWig_converter } from './processes/bam_analysis_module_tophat2_ucsc_bam2bigwig_converter/main'
include { BAM_Analysis_Module_Tophat2_RSeQC } from './processes/bam_analysis_module_tophat2_rseqc/main'
include { BAM_Analysis_Module_Tophat2_RSeQC_Summary } from './processes/bam_analysis_module_tophat2_rseqc_summary/main'
include { BAM_Analysis_Module_Tophat2_featureCounts } from './processes/bam_analysis_module_tophat2_featurecounts/main'
include { BAM_Analysis_Module_Tophat2_summary_featureCounts } from './processes/bam_analysis_module_tophat2_summary_featurecounts/main'
include { BAM_Analysis_Module_Tophat2_IGV_BAM2TDF_converter } from './processes/bam_analysis_module_tophat2_igv_bam2tdf_converter/main'
include { BAM_Analysis_Module_Tophat2_Picard } from './processes/bam_analysis_module_tophat2_picard/main'
include { BAM_Analysis_Module_Tophat2_Picard_Summary } from './processes/bam_analysis_module_tophat2_picard_summary/main'
include { Tophat2_Module_Merge_Tophat_Summary } from './processes/tophat2_module_merge_tophat_summary/main'
include { Tophat2_Module_Merge_TSV_Files } from './processes/tophat2_module_merge_tsv_files/main'
include { Sequential_Mapping_Module_Sequential_Mapping_Bam_Dedup_count } from './processes/sequential_mapping_module_sequential_mapping_bam_dedup_count/main'
include { Sequential_Mapping_Module_Sequential_Mapping_Bam_count } from './processes/sequential_mapping_module_sequential_mapping_bam_count/main'
include { Sequential_Mapping_Module_Deduplication_Summary } from './processes/sequential_mapping_module_deduplication_summary/main'
include { Sequential_Mapping_Module_Sequential_Mapping_Summary } from './processes/sequential_mapping_module_sequential_mapping_summary/main'
include { Sequential_Mapping_Module_Merge_TSV_Files } from './processes/sequential_mapping_module_merge_tsv_files/main'
include { Sequential_Mapping_Module_Sequential_Mapping_Short_Summary } from './processes/sequential_mapping_module_sequential_mapping_short_summary/main'
include { Adapter_Trimmer_Quality_Module_Quality_Filtering_Summary } from './processes/adapter_trimmer_quality_module_quality_filtering_summary/main'
include { Adapter_Trimmer_Quality_Module_Umitools_Summary } from './processes/adapter_trimmer_quality_module_umitools_summary/main'
include { Adapter_Trimmer_Quality_Module_Adapter_Removal_Summary } from './processes/adapter_trimmer_quality_module_adapter_removal_summary/main'
include { Adapter_Trimmer_Quality_Module_FastQC_after_Adapter_Removal } from './processes/adapter_trimmer_quality_module_fastqc_after_adapter_removal/main'
include { STAR_Module_Check_Build_STAR_Index } from './processes/star_module_check_build_star_index/main'
include { STAR_Module_check_STAR_files } from './processes/star_module_check_star_files/main'
include { STAR_Module_Map_STAR } from './processes/star_module_map_star/main'
include { STAR_Module_Merge_Bam_and_create_sense_antisense } from './processes/star_module_merge_bam_and_create_sense_antisense/main'
include { STAR_Module_file_to_set_conversion_for_bam } from './processes/star_module_file_to_set_conversion_for_bam/main'
include { BAM_Analysis_Module_STAR_UCSC_BAM2BigWig_converter } from './processes/bam_analysis_module_star_ucsc_bam2bigwig_converter/main'
include { BAM_Analysis_Module_STAR_RSeQC } from './processes/bam_analysis_module_star_rseqc/main'
include { BAM_Analysis_Module_STAR_RSeQC_Summary } from './processes/bam_analysis_module_star_rseqc_summary/main'
include { BAM_Analysis_Module_STAR_featureCounts } from './processes/bam_analysis_module_star_featurecounts/main'
include { BAM_Analysis_Module_STAR_summary_featureCounts } from './processes/bam_analysis_module_star_summary_featurecounts/main'
include { BAM_Analysis_Module_STAR_IGV_BAM2TDF_converter } from './processes/bam_analysis_module_star_igv_bam2tdf_converter/main'
include { BAM_Analysis_Module_STAR_Picard } from './processes/bam_analysis_module_star_picard/main'
include { BAM_Analysis_Module_STAR_Picard_Summary } from './processes/bam_analysis_module_star_picard_summary/main'
include { STAR_Module_STAR_Summary } from './processes/star_module_star_summary/main'
include { STAR_Module_merge_tsv_files_with_same_header } from './processes/star_module_merge_tsv_files_with_same_header/main'
include { Overall_Summary } from './processes/overall_summary/main'
include { MultiQC } from './processes/multiqc/main'
include { STAR_Module_merge_transcriptome_bam } from './processes/star_module_merge_transcriptome_bam/main'

workflow {


Check_and_Build_Module_Check_Genome_GTF()
g245_21_genome00_g245_52 = Check_and_Build_Module_Check_Genome_GTF.out.g245_21_genome00_g245_52
(g245_21_genome01_g245_54) = [g245_21_genome00_g245_52]
g245_21_gtfFile10_g245_53 = Check_and_Build_Module_Check_Genome_GTF.out.g245_21_gtfFile10_g245_53
(g245_21_gtfFile10_g245_54) = [g245_21_gtfFile10_g245_53]


Check_and_Build_Module_Check_chrom_sizes_and_index(g245_21_genome00_g245_52)
g245_52_genomeSizes02_g245_54 = Check_and_Build_Module_Check_chrom_sizes_and_index.out.g245_52_genomeSizes02_g245_54


Check_and_Build_Module_Check_BED12(g245_21_gtfFile10_g245_53)
g245_53_bed03_g245_54 = Check_and_Build_Module_Check_BED12.out.g245_53_bed03_g245_54

g245_21_gtfFile10_g245_54= g245_21_gtfFile10_g245_54.ifEmpty(ch_empty_file_1) 
g245_21_genome01_g245_54= g245_21_genome01_g245_54.ifEmpty(ch_empty_file_2) 
g245_52_genomeSizes02_g245_54= g245_52_genomeSizes02_g245_54.ifEmpty(ch_empty_file_3) 
g245_53_bed03_g245_54= g245_53_bed03_g245_54.ifEmpty(ch_empty_file_4) 


Check_and_Build_Module_check_files(g245_21_gtfFile10_g245_54,g245_21_genome01_g245_54,g245_52_genomeSizes02_g245_54,g245_53_bed03_g245_54)
g245_54_gtfFile01_g247_16 = Check_and_Build_Module_check_files.out.g245_54_gtfFile01_g247_16
(g245_54_gtfFile03_g247_14,g245_54_gtfFile01_g250_31,g245_54_gtfFile01_g249_16,g245_54_gtfFile03_g248_36,g245_54_gtfFile01_g248_38,g245_54_gtfFile01_g248_39,g245_54_gtfFile01_g248_32,g245_54_gtfFile03_g251_133,g245_54_gtfFile03_g252_133,g245_54_gtfFile03_g253_133,g245_54_gtfFile03_g254_133,g245_54_gtfFile03_g255_133,g245_54_gtfFile01_g256_47,g245_54_gtfFile01_g264_21) = [g245_54_gtfFile01_g247_16,g245_54_gtfFile01_g247_16,g245_54_gtfFile01_g247_16,g245_54_gtfFile01_g247_16,g245_54_gtfFile01_g247_16,g245_54_gtfFile01_g247_16,g245_54_gtfFile01_g247_16,g245_54_gtfFile01_g247_16,g245_54_gtfFile01_g247_16,g245_54_gtfFile01_g247_16,g245_54_gtfFile01_g247_16,g245_54_gtfFile01_g247_16,g245_54_gtfFile01_g247_16,g245_54_gtfFile01_g247_16]
g245_54_genome10_g247_16 = Check_and_Build_Module_check_files.out.g245_54_genome10_g247_16
(g245_54_genome10_g250_31,g245_54_genome10_g249_16,g245_54_genome10_g248_32,g245_54_genome10_g256_47,g245_54_genome10_g264_21) = [g245_54_genome10_g247_16,g245_54_genome10_g247_16,g245_54_genome10_g247_16,g245_54_genome10_g247_16,g245_54_genome10_g247_16]
g245_54_genomeSizes24_g248_36 = Check_and_Build_Module_check_files.out.g245_54_genomeSizes24_g248_36
(g245_54_genomeSizes22_g251_131,g245_54_genomeSizes21_g251_142,g245_54_genomeSizes22_g252_131,g245_54_genomeSizes21_g252_142,g245_54_genomeSizes22_g253_131,g245_54_genomeSizes21_g253_142,g245_54_genomeSizes22_g255_131,g245_54_genomeSizes21_g255_142,g245_54_genomeSizes22_g254_131,g245_54_genomeSizes21_g254_142) = [g245_54_genomeSizes24_g248_36,g245_54_genomeSizes24_g248_36,g245_54_genomeSizes24_g248_36,g245_54_genomeSizes24_g248_36,g245_54_genomeSizes24_g248_36,g245_54_genomeSizes24_g248_36,g245_54_genomeSizes24_g248_36,g245_54_genomeSizes24_g248_36,g245_54_genomeSizes24_g248_36,g245_54_genomeSizes24_g248_36]
g245_54_bed31_g251_134 = Check_and_Build_Module_check_files.out.g245_54_bed31_g251_134
(g245_54_bed31_g252_134,g245_54_bed31_g253_134,g245_54_bed31_g254_134,g245_54_bed31_g255_134) = [g245_54_bed31_g251_134,g245_54_bed31_g251_134,g245_54_bed31_g251_134,g245_54_bed31_g251_134]


Tophat2_Module_Check_Build_Bowtie2_Index(g245_54_genome10_g247_16,g245_54_gtfFile01_g247_16)
g247_16_bowtie2index00_g247_18 = Tophat2_Module_Check_Build_Bowtie2_Index.out.g247_16_bowtie2index00_g247_18

g247_16_bowtie2index00_g247_18= g247_16_bowtie2index00_g247_18.ifEmpty(ch_empty_file_1) 


if (!((params.run_Tophat && (params.run_Tophat == "yes")) || !params.run_Tophat)){
g247_16_bowtie2index00_g247_18.set{g247_18_bowtie2index02_g247_14}
} else {

Tophat2_Module_check_Tophat2_files(g247_16_bowtie2index00_g247_18)
g247_18_bowtie2index02_g247_14 = Tophat2_Module_check_Tophat2_files.out.g247_18_bowtie2index02_g247_14
}


Kallisto_module_Check_Build_Kallisto_Index(g245_54_genome10_g248_32,g245_54_gtfFile01_g248_32)
g248_32_kallisto_index00_g248_31 = Kallisto_module_Check_Build_Kallisto_Index.out.g248_32_kallisto_index00_g248_31

g248_32_kallisto_index00_g248_31= g248_32_kallisto_index00_g248_31.ifEmpty(ch_empty_file_1) 


if (!((params.run_Kallisto && (params.run_Kallisto == "yes")) || !params.run_Kallisto)){
g248_32_kallisto_index00_g248_31.set{g248_31_kallisto_index02_g248_36}
} else {

Kallisto_module_check_kallisto_files(g248_32_kallisto_index00_g248_31)
g248_31_kallisto_index02_g248_36 = Kallisto_module_check_kallisto_files.out.g248_31_kallisto_index02_g248_36
}


HISAT2_Module_Check_Build_Hisat2_Index(g245_54_genome10_g249_16,g245_54_gtfFile01_g249_16)
g249_16_hisat2Index00_g249_15 = HISAT2_Module_Check_Build_Hisat2_Index.out.g249_16_hisat2Index00_g249_15

g249_16_hisat2Index00_g249_15= g249_16_hisat2Index00_g249_15.ifEmpty(ch_empty_file_1) 


if (!((params.run_HISAT2 && (params.run_HISAT2 == "yes")) || !params.run_HISAT2)){
g249_16_hisat2Index00_g249_15.set{g249_15_hisat2Index02_g249_14}
} else {

HISAT2_Module_check_Hisat2_files(g249_16_hisat2Index00_g249_15)
g249_15_hisat2Index02_g249_14 = HISAT2_Module_check_Hisat2_files.out.g249_15_hisat2Index02_g249_14
}


RSEM_module_Check_Build_Rsem_Index(g245_54_genome10_g250_31,g245_54_gtfFile01_g250_31)
g250_31_rsemIndex00_g250_32 = RSEM_module_Check_Build_Rsem_Index.out.g250_31_rsemIndex00_g250_32

g250_31_rsemIndex00_g250_32= g250_31_rsemIndex00_g250_32.ifEmpty(ch_empty_file_1) 


if (!((params.run_RSEM && (params.run_RSEM == "yes")) || !params.run_RSEM)){
g250_31_rsemIndex00_g250_32.set{g250_32_rsemIndex02_g250_26}
} else {

RSEM_module_check_RSEM_files(g250_31_rsemIndex00_g250_32)
g250_32_rsemIndex02_g250_26 = RSEM_module_check_RSEM_files.out.g250_32_rsemIndex02_g250_26
}


BAM_Analysis_Module_RSEM_featureCounts_Prep(g_203_0_g251_125)
g251_125_run_parameters02_g251_133 = BAM_Analysis_Module_RSEM_featureCounts_Prep.out.g251_125_run_parameters02_g251_133


BAM_Analysis_Module_HISAT2_featureCounts_Prep(g_188_0_g252_125)
g252_125_run_parameters02_g252_133 = BAM_Analysis_Module_HISAT2_featureCounts_Prep.out.g252_125_run_parameters02_g252_133


BAM_Analysis_Module_STAR_featureCounts_Prep(g_179_0_g253_125)
g253_125_run_parameters02_g253_133 = BAM_Analysis_Module_STAR_featureCounts_Prep.out.g253_125_run_parameters02_g253_133


BAM_Analysis_Module_Tophat2_featureCounts_Prep(g_189_0_g254_125)
g254_125_run_parameters02_g254_133 = BAM_Analysis_Module_Tophat2_featureCounts_Prep.out.g254_125_run_parameters02_g254_133


BAM_Analysis_Module_Kallisto_featureCounts_Prep(g_225_0_g255_125)
g255_125_run_parameters02_g255_133 = BAM_Analysis_Module_Kallisto_featureCounts_Prep.out.g255_125_run_parameters02_g255_133


Sequential_Mapping_Module_Download_build_sequential_mapping_indexes(g245_54_genome10_g256_47,g245_54_gtfFile01_g256_47)
g256_47_commondb00_g256_43 = Sequential_Mapping_Module_Download_build_sequential_mapping_indexes.out.g256_47_commondb00_g256_43
g256_47_bowtieIndex11_g256_43 = Sequential_Mapping_Module_Download_build_sequential_mapping_indexes.out.g256_47_bowtieIndex11_g256_43
g256_47_bowtie2index22_g256_43 = Sequential_Mapping_Module_Download_build_sequential_mapping_indexes.out.g256_47_bowtie2index22_g256_43
g256_47_starIndex33_g256_43 = Sequential_Mapping_Module_Download_build_sequential_mapping_indexes.out.g256_47_starIndex33_g256_43

g256_47_commondb00_g256_43= g256_47_commondb00_g256_43.ifEmpty(ch_empty_file_1) 
g256_47_bowtieIndex11_g256_43= g256_47_bowtieIndex11_g256_43.ifEmpty(ch_empty_file_2) 
g256_47_bowtie2index22_g256_43= g256_47_bowtie2index22_g256_43.ifEmpty(ch_empty_file_3) 
g256_47_starIndex33_g256_43= g256_47_starIndex33_g256_43.ifEmpty(ch_empty_file_4) 


if (!(params.run_Sequential_Mapping  == "yes")){
g256_47_commondb00_g256_43.set{g256_43_commondb02_g256_46}
(g256_43_commondb05_g256_44,g256_43_commondb05_g256_45) = [g256_43_commondb02_g256_46,g256_43_commondb02_g256_46]
g256_47_bowtieIndex11_g256_43.set{g256_43_bowtieIndex13_g256_46}
(g256_43_bowtieIndex12_g256_44,g256_43_bowtieIndex12_g256_45) = [g256_43_bowtieIndex13_g256_46,g256_43_bowtieIndex13_g256_46]
g256_47_bowtie2index22_g256_43.set{g256_43_bowtie2index24_g256_46}
(g256_43_bowtie2index23_g256_44,g256_43_bowtie2index23_g256_45) = [g256_43_bowtie2index24_g256_46,g256_43_bowtie2index24_g256_46]
g256_47_starIndex33_g256_43.set{g256_43_starIndex35_g256_46}
(g256_43_starIndex34_g256_44,g256_43_starIndex34_g256_45) = [g256_43_starIndex35_g256_46,g256_43_starIndex35_g256_46]
} else {

Sequential_Mapping_Module_Check_Sequential_Mapping_Indexes(g256_47_commondb00_g256_43,g256_47_bowtieIndex11_g256_43,g256_47_bowtie2index22_g256_43,g256_47_starIndex33_g256_43)
g256_43_commondb02_g256_46 = Sequential_Mapping_Module_Check_Sequential_Mapping_Indexes.out.g256_43_commondb02_g256_46
(g256_43_commondb05_g256_44,g256_43_commondb05_g256_45) = [g256_43_commondb02_g256_46,g256_43_commondb02_g256_46]
g256_43_bowtieIndex13_g256_46 = Sequential_Mapping_Module_Check_Sequential_Mapping_Indexes.out.g256_43_bowtieIndex13_g256_46
(g256_43_bowtieIndex12_g256_44,g256_43_bowtieIndex12_g256_45) = [g256_43_bowtieIndex13_g256_46,g256_43_bowtieIndex13_g256_46]
g256_43_bowtie2index24_g256_46 = Sequential_Mapping_Module_Check_Sequential_Mapping_Indexes.out.g256_43_bowtie2index24_g256_46
(g256_43_bowtie2index23_g256_44,g256_43_bowtie2index23_g256_45) = [g256_43_bowtie2index24_g256_46,g256_43_bowtie2index24_g256_46]
g256_43_starIndex35_g256_46 = Sequential_Mapping_Module_Check_Sequential_Mapping_Indexes.out.g256_43_starIndex35_g256_46
(g256_43_starIndex34_g256_44,g256_43_starIndex34_g256_45) = [g256_43_starIndex35_g256_46,g256_43_starIndex35_g256_46]
}


if (!((params.run_FastQC && (params.run_FastQC == "yes")))){
g_230_1_g257_28.set{g257_28_reads10_g257_18}
g257_28_FastQCout04_g_177 = Channel.empty()
} else {

Adapter_Trimmer_Quality_Module_FastQC(g_229_0_g257_28,g_230_1_g257_28)
g257_28_FastQCout04_g_177 = Adapter_Trimmer_Quality_Module_FastQC.out.g257_28_FastQCout04_g_177
g257_28_reads10_g257_18 = Adapter_Trimmer_Quality_Module_FastQC.out.g257_28_reads10_g257_18
}


if (!((params.run_Adapter_Removal && (params.run_Adapter_Removal == "yes")) || !params.run_Adapter_Removal)){
g257_28_reads10_g257_18.set{g257_18_reads00_g257_23}
(g257_18_reads01_g257_31) = [g257_18_reads00_g257_23]
g257_18_log_file10_g257_11 = Channel.empty()
} else {

Adapter_Trimmer_Quality_Module_Adapter_Removal(g257_28_reads10_g257_18,g_229_1_g257_18)
g257_18_reads00_g257_23 = Adapter_Trimmer_Quality_Module_Adapter_Removal.out.g257_18_reads00_g257_23
(g257_18_reads01_g257_31) = [g257_18_reads00_g257_23]
g257_18_log_file10_g257_11 = Adapter_Trimmer_Quality_Module_Adapter_Removal.out.g257_18_log_file10_g257_11
}


if (!(params.run_UMIextract == "yes" || !params.run_UMIextract)){
g257_18_reads00_g257_23.set{g257_23_reads00_g257_19}
g257_23_log_file10_g257_24 = Channel.empty()
} else {

Adapter_Trimmer_Quality_Module_UMIextract(g257_18_reads00_g257_23,g_229_1_g257_23)
g257_23_reads00_g257_19 = Adapter_Trimmer_Quality_Module_UMIextract.out.g257_23_reads00_g257_19
g257_23_log_file10_g257_24 = Adapter_Trimmer_Quality_Module_UMIextract.out.g257_23_log_file10_g257_24
}


if (!((params.run_Trimmer && (params.run_Trimmer == "yes")) || !params.run_Trimmer)){
g257_23_reads00_g257_19.set{g257_19_reads00_g257_20}
g257_19_log_file10_g257_21 = Channel.empty()
} else {

Adapter_Trimmer_Quality_Module_Trimmer(g257_23_reads00_g257_19,g_229_1_g257_19)
g257_19_reads00_g257_20 = Adapter_Trimmer_Quality_Module_Trimmer.out.g257_19_reads00_g257_20
g257_19_log_file10_g257_21 = Adapter_Trimmer_Quality_Module_Trimmer.out.g257_19_log_file10_g257_21
}


Adapter_Trimmer_Quality_Module_Trimmer_Removal_Summary(g257_19_log_file10_g257_21.collect(),g_229_1_g257_21)
g257_21_outputFileTSV06_g_198 = Adapter_Trimmer_Quality_Module_Trimmer_Removal_Summary.out.g257_21_outputFileTSV06_g_198


if (!((params.run_Quality_Filtering && (params.run_Quality_Filtering == "yes")) || !params.run_Quality_Filtering)){
g257_19_reads00_g257_20.set{g257_20_reads00_g256_46}
g257_20_log_file10_g257_16 = Channel.empty()
} else {

Adapter_Trimmer_Quality_Module_Quality_Filtering(g257_19_reads00_g257_20,g_229_1_g257_20)
g257_20_reads00_g256_46 = Adapter_Trimmer_Quality_Module_Quality_Filtering.out.g257_20_reads00_g256_46
g257_20_log_file10_g257_16 = Adapter_Trimmer_Quality_Module_Quality_Filtering.out.g257_20_log_file10_g257_16
}

g256_43_commondb02_g256_46= g256_43_commondb02_g256_46.ifEmpty(ch_empty_file_1) 
g256_43_bowtieIndex13_g256_46= g256_43_bowtieIndex13_g256_46.ifEmpty(ch_empty_file_2) 
g256_43_bowtie2index24_g256_46= g256_43_bowtie2index24_g256_46.ifEmpty(ch_empty_file_3) 
g256_43_starIndex35_g256_46= g256_43_starIndex35_g256_46.ifEmpty(ch_empty_file_4) 


if (!(params.run_Sequential_Mapping == "yes")){
g257_20_reads00_g256_46.set{g256_46_reads01_g_127}
(g256_46_reads01_g248_36,g256_46_reads01_g250_26) = [g256_46_reads01_g_127,g256_46_reads01_g_127]
g256_46_bowfiles10_g256_26 = Channel.empty()
g256_46_bowfiles15_g_177 = Channel.empty()
g256_46_bam_file20_g256_44 = Channel.empty()
g256_46_bam_file50_g256_45 = Channel.empty()
g256_46_bam_index31_g256_44 = Channel.empty()
g256_46_bam_index61_g256_45 = Channel.empty()
g256_46_filter42_g256_26 = Channel.empty()
g256_46_log_file70_g256_30 = Channel.empty()
g256_46_bigWig_file88 = Channel.empty()
} else {

Sequential_Mapping_Module_Sequential_Mapping(g257_20_reads00_g256_46,g_229_1_g256_46,g256_43_commondb02_g256_46,g256_43_bowtieIndex13_g256_46,g256_43_bowtie2index24_g256_46,g256_43_starIndex35_g256_46)
g256_46_reads01_g_127 = Sequential_Mapping_Module_Sequential_Mapping.out.g256_46_reads01_g_127
(g256_46_reads01_g248_36,g256_46_reads01_g250_26) = [g256_46_reads01_g_127,g256_46_reads01_g_127]
g256_46_bowfiles10_g256_26 = Sequential_Mapping_Module_Sequential_Mapping.out.g256_46_bowfiles10_g256_26
(g256_46_bowfiles15_g_177) = [g256_46_bowfiles10_g256_26]
g256_46_bam_file20_g256_44 = Sequential_Mapping_Module_Sequential_Mapping.out.g256_46_bam_file20_g256_44
g256_46_bam_index31_g256_44 = Sequential_Mapping_Module_Sequential_Mapping.out.g256_46_bam_index31_g256_44
g256_46_filter42_g256_26 = Sequential_Mapping_Module_Sequential_Mapping.out.g256_46_filter42_g256_26
g256_46_bam_file50_g256_45 = Sequential_Mapping_Module_Sequential_Mapping.out.g256_46_bam_file50_g256_45
g256_46_bam_index61_g256_45 = Sequential_Mapping_Module_Sequential_Mapping.out.g256_46_bam_index61_g256_45
g256_46_log_file70_g256_30 = Sequential_Mapping_Module_Sequential_Mapping.out.g256_46_log_file70_g256_30
g256_46_bigWig_file88 = Sequential_Mapping_Module_Sequential_Mapping.out.g256_46_bigWig_file88
}


RSEM_module_RSEM(g_229_0_g250_26,g256_46_reads01_g250_26,g250_32_rsemIndex02_g250_26)
g250_26_rsemOut00_g250_17 = RSEM_module_RSEM.out.g250_26_rsemOut00_g250_17
(g250_26_rsemOut00_g250_21,g250_26_rsemOut01_g_177) = [g250_26_rsemOut00_g250_17,g250_26_rsemOut00_g250_17]
g250_26_bam_file11 = RSEM_module_RSEM.out.g250_26_bam_file11
g250_26_mapped_reads22 = RSEM_module_RSEM.out.g250_26_mapped_reads22
g250_26_genome_bam30_g250_23 = RSEM_module_RSEM.out.g250_26_genome_bam30_g250_23


RSEM_module_file_to_set_conversion_for_bam(g250_26_genome_bam30_g250_23.flatten())
g250_23_bam_file00_g251_121 = RSEM_module_file_to_set_conversion_for_bam.out.g250_23_bam_file00_g251_121
(g250_23_bam_file01_g251_131,g250_23_bam_file00_g251_133,g250_23_bam_file00_g251_134,g250_23_bam_file00_g251_142) = [g250_23_bam_file00_g251_121,g250_23_bam_file00_g251_121,g250_23_bam_file00_g251_121,g250_23_bam_file00_g251_121]
g250_23_publishdict11 = RSEM_module_file_to_set_conversion_for_bam.out.g250_23_publishdict11


BAM_Analysis_Module_RSEM_UCSC_BAM2BigWig_converter(g250_23_bam_file00_g251_142,g245_54_genomeSizes21_g251_142)
g251_142_outputFileBw00 = BAM_Analysis_Module_RSEM_UCSC_BAM2BigWig_converter.out.g251_142_outputFileBw00


BAM_Analysis_Module_RSEM_RSeQC(g250_23_bam_file00_g251_134,g245_54_bed31_g251_134)
g251_134_outputFileOut00_g251_95 = BAM_Analysis_Module_RSEM_RSeQC.out.g251_134_outputFileOut00_g251_95
(g251_134_outputFileOut07_g_177) = [g251_134_outputFileOut00_g251_95]


BAM_Analysis_Module_RSEM_RSeQC_Summary(g251_134_outputFileOut00_g251_95.collect(),g_229_1_g251_95)
g251_95_outputFileTSV00 = BAM_Analysis_Module_RSEM_RSeQC_Summary.out.g251_95_outputFileTSV00


BAM_Analysis_Module_RSEM_featureCounts(g250_23_bam_file00_g251_133,g_229_1_g251_133,g251_125_run_parameters02_g251_133,g245_54_gtfFile03_g251_133)
g251_133_outputFileTSV00_g251_117 = BAM_Analysis_Module_RSEM_featureCounts.out.g251_133_outputFileTSV00_g251_117


BAM_Analysis_Module_RSEM_summary_featureCounts(g251_133_outputFileTSV00_g251_117.collect())
g251_117_outputFile00 = BAM_Analysis_Module_RSEM_summary_featureCounts.out.g251_117_outputFile00
g251_117_outFileTSV11 = BAM_Analysis_Module_RSEM_summary_featureCounts.out.g251_117_outFileTSV11


BAM_Analysis_Module_RSEM_IGV_BAM2TDF_converter(g_229_0_g251_131,g250_23_bam_file01_g251_131,g245_54_genomeSizes22_g251_131)
g251_131_outputFileOut00 = BAM_Analysis_Module_RSEM_IGV_BAM2TDF_converter.out.g251_131_outputFileOut00


BAM_Analysis_Module_RSEM_Picard(g250_23_bam_file00_g251_121)
g251_121_outputFileOut00_g251_82 = BAM_Analysis_Module_RSEM_Picard.out.g251_121_outputFileOut00_g251_82
g251_121_outputFilePdf12_g251_82 = BAM_Analysis_Module_RSEM_Picard.out.g251_121_outputFilePdf12_g251_82


BAM_Analysis_Module_RSEM_Picard_Summary(g251_121_outputFileOut00_g251_82.collect(),g_229_1_g251_82,g251_121_outputFilePdf12_g251_82.collect())
g251_82_outputFileTSV00 = BAM_Analysis_Module_RSEM_Picard_Summary.out.g251_82_outputFileTSV00
g251_82_outputFilePdf11 = BAM_Analysis_Module_RSEM_Picard_Summary.out.g251_82_outputFilePdf11


RSEM_module_RSEM_Count(g250_26_rsemOut00_g250_21.collect())
g250_21_outputFile00 = RSEM_module_RSEM_Count.out.g250_21_outputFile00
g250_21_wdir10_g250_14 = RSEM_module_RSEM_Count.out.g250_21_wdir10_g250_14


RSEM_module_CountData_DE(g250_21_wdir10_g250_14)
g250_14_rMarkdown00 = RSEM_module_CountData_DE.out.g250_14_rMarkdown00


RSEM_module_RSEM_Alignment_Summary(g250_26_rsemOut00_g250_17.collect())
g250_17_outputFileTSV03_g_198 = RSEM_module_RSEM_Alignment_Summary.out.g250_17_outputFileTSV03_g_198


Kallisto_module_kallisto_quant(g_229_0_g248_36,g256_46_reads01_g248_36,g248_31_kallisto_index02_g248_36,g245_54_gtfFile03_g248_36,g245_54_genomeSizes24_g248_36)
g248_36_outputDir00_g248_22 = Kallisto_module_kallisto_quant.out.g248_36_outputDir00_g248_22
(g248_36_outputDir00_g248_38,g248_36_outputDir013_g_177) = [g248_36_outputDir00_g248_22,g248_36_outputDir00_g248_22]
g248_36_bam_file10_g255_121 = Kallisto_module_kallisto_quant.out.g248_36_bam_file10_g255_121
(g248_36_bam_file11_g255_131,g248_36_bam_file10_g255_133,g248_36_bam_file10_g255_134,g248_36_bam_file10_g255_142) = [g248_36_bam_file10_g255_121,g248_36_bam_file10_g255_121,g248_36_bam_file10_g255_121,g248_36_bam_file10_g255_121]
g248_36_bam_bai22 = Kallisto_module_kallisto_quant.out.g248_36_bam_bai22


BAM_Analysis_Module_Kallisto_UCSC_BAM2BigWig_converter(g248_36_bam_file10_g255_142,g245_54_genomeSizes21_g255_142)
g255_142_outputFileBw00 = BAM_Analysis_Module_Kallisto_UCSC_BAM2BigWig_converter.out.g255_142_outputFileBw00


BAM_Analysis_Module_Kallisto_RSeQC(g248_36_bam_file10_g255_134,g245_54_bed31_g255_134)
g255_134_outputFileOut00_g255_95 = BAM_Analysis_Module_Kallisto_RSeQC.out.g255_134_outputFileOut00_g255_95
(g255_134_outputFileOut014_g_177) = [g255_134_outputFileOut00_g255_95]


BAM_Analysis_Module_Kallisto_RSeQC_Summary(g255_134_outputFileOut00_g255_95.collect(),g_229_1_g255_95)
g255_95_outputFileTSV00 = BAM_Analysis_Module_Kallisto_RSeQC_Summary.out.g255_95_outputFileTSV00


BAM_Analysis_Module_Kallisto_featureCounts(g248_36_bam_file10_g255_133,g_229_1_g255_133,g255_125_run_parameters02_g255_133,g245_54_gtfFile03_g255_133)
g255_133_outputFileTSV00_g255_117 = BAM_Analysis_Module_Kallisto_featureCounts.out.g255_133_outputFileTSV00_g255_117


BAM_Analysis_Module_Kallisto_summary_featureCounts(g255_133_outputFileTSV00_g255_117.collect())
g255_117_outputFile00 = BAM_Analysis_Module_Kallisto_summary_featureCounts.out.g255_117_outputFile00
g255_117_outFileTSV11 = BAM_Analysis_Module_Kallisto_summary_featureCounts.out.g255_117_outFileTSV11


BAM_Analysis_Module_Kallisto_IGV_BAM2TDF_converter(g_229_0_g255_131,g248_36_bam_file11_g255_131,g245_54_genomeSizes22_g255_131)
g255_131_outputFileOut00 = BAM_Analysis_Module_Kallisto_IGV_BAM2TDF_converter.out.g255_131_outputFileOut00


BAM_Analysis_Module_Kallisto_Picard(g248_36_bam_file10_g255_121)
g255_121_outputFileOut00_g255_82 = BAM_Analysis_Module_Kallisto_Picard.out.g255_121_outputFileOut00_g255_82
g255_121_outputFilePdf12_g255_82 = BAM_Analysis_Module_Kallisto_Picard.out.g255_121_outputFilePdf12_g255_82


BAM_Analysis_Module_Kallisto_Picard_Summary(g255_121_outputFileOut00_g255_82.collect(),g_229_1_g255_82,g255_121_outputFilePdf12_g255_82.collect())
g255_82_outputFileTSV00 = BAM_Analysis_Module_Kallisto_Picard_Summary.out.g255_82_outputFileTSV00
g255_82_outputFilePdf11 = BAM_Analysis_Module_Kallisto_Picard_Summary.out.g255_82_outputFilePdf11


Kallisto_module_Kallisto_transcript_to_gene_count(g248_36_outputDir00_g248_38,g245_54_gtfFile01_g248_38)
g248_38_outputDir00_g248_39 = Kallisto_module_Kallisto_transcript_to_gene_count.out.g248_38_outputDir00_g248_39


Kallisto_module_Kallisto_Summary(g248_38_outputDir00_g248_39.collect(),g245_54_gtfFile01_g248_39)
g248_39_outputFile00 = Kallisto_module_Kallisto_Summary.out.g248_39_outputFile00


Kallisto_module_Kallisto_Alignment_Summary(g248_36_outputDir00_g248_22.collect())
g248_22_outFileTSV09_g_198 = Kallisto_module_Kallisto_Alignment_Summary.out.g248_22_outFileTSV09_g_198


if (!(params.run_Split_Fastq == "yes")){
g256_46_reads01_g_127.set{g_127_reads01_g247_14}
(g_127_reads01_g249_14,g_127_reads01_g264_31) = [g_127_reads01_g247_14,g_127_reads01_g247_14]
} else {

SplitFastq(g_229_0_g_127,g256_46_reads01_g_127.map(flatPairsClosure).splitFastq(splitFastqParams).map(groupPairsClosure))
g_127_reads01_g247_14 = SplitFastq.out.g_127_reads01_g247_14
(g_127_reads01_g249_14,g_127_reads01_g264_31) = [g_127_reads01_g247_14,g_127_reads01_g247_14]
}


HISAT2_Module_Map_HISAT2(g_229_0_g249_14,g_127_reads01_g249_14,g249_15_hisat2Index02_g249_14)
g249_14_mapped_reads00_g249_13 = HISAT2_Module_Map_HISAT2.out.g249_14_mapped_reads00_g249_13
g249_14_outputFileTxt10_g249_2 = HISAT2_Module_Map_HISAT2.out.g249_14_outputFileTxt10_g249_2
g249_14_outputFileOut22 = HISAT2_Module_Map_HISAT2.out.g249_14_outputFileOut22


HISAT2_Module_Merge_Bam(g249_14_mapped_reads00_g249_13.groupTuple())
g249_13_merged_bams00 = HISAT2_Module_Merge_Bam.out.g249_13_merged_bams00
g249_13_bam_index11 = HISAT2_Module_Merge_Bam.out.g249_13_bam_index11
g249_13_sorted_bam20_g252_121 = HISAT2_Module_Merge_Bam.out.g249_13_sorted_bam20_g252_121
(g249_13_sorted_bam21_g252_131,g249_13_sorted_bam20_g252_133,g249_13_sorted_bam20_g252_134,g249_13_sorted_bam20_g252_142) = [g249_13_sorted_bam20_g252_121,g249_13_sorted_bam20_g252_121,g249_13_sorted_bam20_g252_121,g249_13_sorted_bam20_g252_121]


BAM_Analysis_Module_HISAT2_UCSC_BAM2BigWig_converter(g249_13_sorted_bam20_g252_142,g245_54_genomeSizes21_g252_142)
g252_142_outputFileBw00 = BAM_Analysis_Module_HISAT2_UCSC_BAM2BigWig_converter.out.g252_142_outputFileBw00


BAM_Analysis_Module_HISAT2_RSeQC(g249_13_sorted_bam20_g252_134,g245_54_bed31_g252_134)
g252_134_outputFileOut00_g252_95 = BAM_Analysis_Module_HISAT2_RSeQC.out.g252_134_outputFileOut00_g252_95
(g252_134_outputFileOut09_g_177) = [g252_134_outputFileOut00_g252_95]


BAM_Analysis_Module_HISAT2_RSeQC_Summary(g252_134_outputFileOut00_g252_95.collect(),g_229_1_g252_95)
g252_95_outputFileTSV00 = BAM_Analysis_Module_HISAT2_RSeQC_Summary.out.g252_95_outputFileTSV00


BAM_Analysis_Module_HISAT2_featureCounts(g249_13_sorted_bam20_g252_133,g_229_1_g252_133,g252_125_run_parameters02_g252_133,g245_54_gtfFile03_g252_133)
g252_133_outputFileTSV00_g252_117 = BAM_Analysis_Module_HISAT2_featureCounts.out.g252_133_outputFileTSV00_g252_117


BAM_Analysis_Module_HISAT2_summary_featureCounts(g252_133_outputFileTSV00_g252_117.collect())
g252_117_outputFile00 = BAM_Analysis_Module_HISAT2_summary_featureCounts.out.g252_117_outputFile00
g252_117_outFileTSV11 = BAM_Analysis_Module_HISAT2_summary_featureCounts.out.g252_117_outFileTSV11


BAM_Analysis_Module_HISAT2_IGV_BAM2TDF_converter(g_229_0_g252_131,g249_13_sorted_bam21_g252_131,g245_54_genomeSizes22_g252_131)
g252_131_outputFileOut00 = BAM_Analysis_Module_HISAT2_IGV_BAM2TDF_converter.out.g252_131_outputFileOut00


BAM_Analysis_Module_HISAT2_Picard(g249_13_sorted_bam20_g252_121)
g252_121_outputFileOut00_g252_82 = BAM_Analysis_Module_HISAT2_Picard.out.g252_121_outputFileOut00_g252_82
g252_121_outputFilePdf12_g252_82 = BAM_Analysis_Module_HISAT2_Picard.out.g252_121_outputFilePdf12_g252_82


BAM_Analysis_Module_HISAT2_Picard_Summary(g252_121_outputFileOut00_g252_82.collect(),g_229_1_g252_82,g252_121_outputFilePdf12_g252_82.collect())
g252_82_outputFileTSV00 = BAM_Analysis_Module_HISAT2_Picard_Summary.out.g252_82_outputFileTSV00
g252_82_outputFilePdf11 = BAM_Analysis_Module_HISAT2_Picard_Summary.out.g252_82_outputFilePdf11


HISAT2_Module_HISAT2_Summary(g249_14_outputFileTxt10_g249_2.groupTuple())
g249_2_outputFile00_g249_10 = HISAT2_Module_HISAT2_Summary.out.g249_2_outputFile00_g249_10
g249_2_name11_g249_10 = HISAT2_Module_HISAT2_Summary.out.g249_2_name11_g249_10


HISAT2_Module_Merge_TSV_Files(g249_2_outputFile00_g249_10.collect(),g249_2_name11_g249_10.collect())
g249_10_outputFileTSV02_g_198 = HISAT2_Module_Merge_TSV_Files.out.g249_10_outputFileTSV02_g_198


Tophat2_Module_Map_Tophat2(g_229_0_g247_14,g_127_reads01_g247_14,g247_18_bowtie2index02_g247_14,g245_54_gtfFile03_g247_14)
g247_14_mapped_reads00_g247_13 = Tophat2_Module_Map_Tophat2.out.g247_14_mapped_reads00_g247_13
g247_14_unmapped_reads11 = Tophat2_Module_Map_Tophat2.out.g247_14_unmapped_reads11
g247_14_summary20_g247_3 = Tophat2_Module_Map_Tophat2.out.g247_14_summary20_g247_3
(g247_14_summary20_g_177) = [g247_14_summary20_g247_3]


Tophat2_Module_Merge_Bam(g247_14_mapped_reads00_g247_13.groupTuple())
g247_13_merged_bams00 = Tophat2_Module_Merge_Bam.out.g247_13_merged_bams00
g247_13_bam_index11 = Tophat2_Module_Merge_Bam.out.g247_13_bam_index11
g247_13_sorted_bam20_g254_121 = Tophat2_Module_Merge_Bam.out.g247_13_sorted_bam20_g254_121
(g247_13_sorted_bam21_g254_131,g247_13_sorted_bam20_g254_133,g247_13_sorted_bam20_g254_134,g247_13_sorted_bam20_g254_142) = [g247_13_sorted_bam20_g254_121,g247_13_sorted_bam20_g254_121,g247_13_sorted_bam20_g254_121,g247_13_sorted_bam20_g254_121]


BAM_Analysis_Module_Tophat2_UCSC_BAM2BigWig_converter(g247_13_sorted_bam20_g254_142,g245_54_genomeSizes21_g254_142)
g254_142_outputFileBw00 = BAM_Analysis_Module_Tophat2_UCSC_BAM2BigWig_converter.out.g254_142_outputFileBw00


BAM_Analysis_Module_Tophat2_RSeQC(g247_13_sorted_bam20_g254_134,g245_54_bed31_g254_134)
g254_134_outputFileOut00_g254_95 = BAM_Analysis_Module_Tophat2_RSeQC.out.g254_134_outputFileOut00_g254_95
(g254_134_outputFileOut06_g_177) = [g254_134_outputFileOut00_g254_95]


BAM_Analysis_Module_Tophat2_RSeQC_Summary(g254_134_outputFileOut00_g254_95.collect(),g_229_1_g254_95)
g254_95_outputFileTSV00 = BAM_Analysis_Module_Tophat2_RSeQC_Summary.out.g254_95_outputFileTSV00


BAM_Analysis_Module_Tophat2_featureCounts(g247_13_sorted_bam20_g254_133,g_229_1_g254_133,g254_125_run_parameters02_g254_133,g245_54_gtfFile03_g254_133)
g254_133_outputFileTSV00_g254_117 = BAM_Analysis_Module_Tophat2_featureCounts.out.g254_133_outputFileTSV00_g254_117


BAM_Analysis_Module_Tophat2_summary_featureCounts(g254_133_outputFileTSV00_g254_117.collect())
g254_117_outputFile00 = BAM_Analysis_Module_Tophat2_summary_featureCounts.out.g254_117_outputFile00
g254_117_outFileTSV11 = BAM_Analysis_Module_Tophat2_summary_featureCounts.out.g254_117_outFileTSV11


BAM_Analysis_Module_Tophat2_IGV_BAM2TDF_converter(g_229_0_g254_131,g247_13_sorted_bam21_g254_131,g245_54_genomeSizes22_g254_131)
g254_131_outputFileOut00 = BAM_Analysis_Module_Tophat2_IGV_BAM2TDF_converter.out.g254_131_outputFileOut00


BAM_Analysis_Module_Tophat2_Picard(g247_13_sorted_bam20_g254_121)
g254_121_outputFileOut00_g254_82 = BAM_Analysis_Module_Tophat2_Picard.out.g254_121_outputFileOut00_g254_82
g254_121_outputFilePdf12_g254_82 = BAM_Analysis_Module_Tophat2_Picard.out.g254_121_outputFilePdf12_g254_82


BAM_Analysis_Module_Tophat2_Picard_Summary(g254_121_outputFileOut00_g254_82.collect(),g_229_1_g254_82,g254_121_outputFilePdf12_g254_82.collect())
g254_82_outputFileTSV00 = BAM_Analysis_Module_Tophat2_Picard_Summary.out.g254_82_outputFileTSV00
g254_82_outputFilePdf11 = BAM_Analysis_Module_Tophat2_Picard_Summary.out.g254_82_outputFilePdf11


Tophat2_Module_Merge_Tophat_Summary(g247_14_summary20_g247_3.groupTuple(),g_229_1_g247_3)
g247_3_report00_g247_9 = Tophat2_Module_Merge_Tophat_Summary.out.g247_3_report00_g247_9
g247_3_name11_g247_9 = Tophat2_Module_Merge_Tophat_Summary.out.g247_3_name11_g247_9


Tophat2_Module_Merge_TSV_Files(g247_3_report00_g247_9.collect(),g247_3_name11_g247_9.collect())
g247_9_outputFileTSV04_g_198 = Tophat2_Module_Merge_TSV_Files.out.g247_9_outputFileTSV04_g_198


Sequential_Mapping_Module_Sequential_Mapping_Bam_Dedup_count(g256_46_bam_file50_g256_45.collect(),g256_46_bam_index61_g256_45.collect(),g256_43_bowtieIndex12_g256_45,g256_43_bowtie2index23_g256_45,g256_43_starIndex34_g256_45,g256_43_commondb05_g256_45)
g256_45_outputFileTSV00 = Sequential_Mapping_Module_Sequential_Mapping_Bam_Dedup_count.out.g256_45_outputFileTSV00


Sequential_Mapping_Module_Sequential_Mapping_Bam_count(g256_46_bam_file20_g256_44.collect(),g256_46_bam_index31_g256_44.collect(),g256_43_bowtieIndex12_g256_44,g256_43_bowtie2index23_g256_44,g256_43_starIndex34_g256_44,g256_43_commondb05_g256_44)
g256_44_outputFileTSV00 = Sequential_Mapping_Module_Sequential_Mapping_Bam_count.out.g256_44_outputFileTSV00


Sequential_Mapping_Module_Deduplication_Summary(g256_46_log_file70_g256_30.collect(),g_229_1_g256_30)
g256_30_outputFileTSV00 = Sequential_Mapping_Module_Deduplication_Summary.out.g256_30_outputFileTSV00


Sequential_Mapping_Module_Sequential_Mapping_Summary(g256_46_bowfiles10_g256_26,g_229_1_g256_26,g256_46_filter42_g256_26)
g256_26_outputFileTSV00_g256_13 = Sequential_Mapping_Module_Sequential_Mapping_Summary.out.g256_26_outputFileTSV00_g256_13
g256_26_name11_g256_13 = Sequential_Mapping_Module_Sequential_Mapping_Summary.out.g256_26_name11_g256_13


Sequential_Mapping_Module_Merge_TSV_Files(g256_26_outputFileTSV00_g256_13.collect(),g256_26_name11_g256_13.collect())
g256_13_outputFileTSV00_g256_14 = Sequential_Mapping_Module_Merge_TSV_Files.out.g256_13_outputFileTSV00_g256_14


Sequential_Mapping_Module_Sequential_Mapping_Short_Summary(g256_13_outputFileTSV00_g256_14)
g256_14_outputFileTSV01_g_198 = Sequential_Mapping_Module_Sequential_Mapping_Short_Summary.out.g256_14_outputFileTSV01_g_198
g256_14_outputFile11 = Sequential_Mapping_Module_Sequential_Mapping_Short_Summary.out.g256_14_outputFile11


Adapter_Trimmer_Quality_Module_Quality_Filtering_Summary(g257_20_log_file10_g257_16.collect(),g_229_1_g257_16)
g257_16_outputFileTSV07_g_198 = Adapter_Trimmer_Quality_Module_Quality_Filtering_Summary.out.g257_16_outputFileTSV07_g_198


Adapter_Trimmer_Quality_Module_Umitools_Summary(g257_23_log_file10_g257_24.collect(),g_229_1_g257_24)
g257_24_outputFileTSV08_g_198 = Adapter_Trimmer_Quality_Module_Umitools_Summary.out.g257_24_outputFileTSV08_g_198


Adapter_Trimmer_Quality_Module_Adapter_Removal_Summary(g257_18_log_file10_g257_11.collect(),g_229_1_g257_11)
g257_11_outputFileTSV05_g_198 = Adapter_Trimmer_Quality_Module_Adapter_Removal_Summary.out.g257_11_outputFileTSV05_g_198
g257_11_outputFile11 = Adapter_Trimmer_Quality_Module_Adapter_Removal_Summary.out.g257_11_outputFile11


if (!((params.run_FastQC && params.run_FastQC == "yes" && params.run_Adapter_Removal && params.run_Adapter_Removal == "yes"))){
g257_18_reads01_g257_31.set{g257_31_reads11}
g257_31_FastQCout015_g_177 = Channel.empty()
} else {

Adapter_Trimmer_Quality_Module_FastQC_after_Adapter_Removal(g_229_0_g257_31,g257_18_reads01_g257_31)
g257_31_FastQCout015_g_177 = Adapter_Trimmer_Quality_Module_FastQC_after_Adapter_Removal.out.g257_31_FastQCout015_g_177
g257_31_reads11 = Adapter_Trimmer_Quality_Module_FastQC_after_Adapter_Removal.out.g257_31_reads11
}


STAR_Module_Check_Build_STAR_Index(g245_54_genome10_g264_21,g245_54_gtfFile01_g264_21)
g264_21_starIndex00_g264_26 = STAR_Module_Check_Build_STAR_Index.out.g264_21_starIndex00_g264_26

g264_21_starIndex00_g264_26= g264_21_starIndex00_g264_26.ifEmpty(ch_empty_file_1) 


if (!((params.run_STAR && (params.run_STAR == "yes")) || !params.run_STAR)){
g264_21_starIndex00_g264_26.set{g264_26_starIndex02_g264_31}
} else {

STAR_Module_check_STAR_files(g264_21_starIndex00_g264_26)
g264_26_starIndex02_g264_31 = STAR_Module_check_STAR_files.out.g264_26_starIndex02_g264_31
}


STAR_Module_Map_STAR(g_229_0_g264_31,g_127_reads01_g264_31,g264_26_starIndex02_g264_31)
g264_31_outputFileOut00_g264_18 = STAR_Module_Map_STAR.out.g264_31_outputFileOut00_g264_18
g264_31_outputFileTxt11 = STAR_Module_Map_STAR.out.g264_31_outputFileTxt11
g264_31_logOut21_g264_18 = STAR_Module_Map_STAR.out.g264_31_logOut21_g264_18
g264_31_mapped_reads30_g264_30 = STAR_Module_Map_STAR.out.g264_31_mapped_reads30_g264_30
g264_31_outputFileTab43_g264_18 = STAR_Module_Map_STAR.out.g264_31_outputFileTab43_g264_18
g264_31_progressOut52_g264_18 = STAR_Module_Map_STAR.out.g264_31_progressOut52_g264_18
g264_31_transcriptome_bam60_g264_15 = STAR_Module_Map_STAR.out.g264_31_transcriptome_bam60_g264_15


STAR_Module_Merge_Bam_and_create_sense_antisense(g264_31_mapped_reads30_g264_30.groupTuple(),g_229_1_g264_30)
g264_30_bam_index00 = STAR_Module_Merge_Bam_and_create_sense_antisense.out.g264_30_bam_index00
g264_30_bamFile10_g264_29 = STAR_Module_Merge_Bam_and_create_sense_antisense.out.g264_30_bamFile10_g264_29


STAR_Module_file_to_set_conversion_for_bam(g264_30_bamFile10_g264_29.flatten())
g264_29_bam_file00_g253_121 = STAR_Module_file_to_set_conversion_for_bam.out.g264_29_bam_file00_g253_121
(g264_29_bam_file01_g253_131,g264_29_bam_file00_g253_133,g264_29_bam_file00_g253_134,g264_29_bam_file00_g253_142) = [g264_29_bam_file00_g253_121,g264_29_bam_file00_g253_121,g264_29_bam_file00_g253_121,g264_29_bam_file00_g253_121]
g264_29_publishdict11 = STAR_Module_file_to_set_conversion_for_bam.out.g264_29_publishdict11


BAM_Analysis_Module_STAR_UCSC_BAM2BigWig_converter(g264_29_bam_file00_g253_142,g245_54_genomeSizes21_g253_142)
g253_142_outputFileBw00 = BAM_Analysis_Module_STAR_UCSC_BAM2BigWig_converter.out.g253_142_outputFileBw00


BAM_Analysis_Module_STAR_RSeQC(g264_29_bam_file00_g253_134,g245_54_bed31_g253_134)
g253_134_outputFileOut00_g253_95 = BAM_Analysis_Module_STAR_RSeQC.out.g253_134_outputFileOut00_g253_95
(g253_134_outputFileOut08_g_177) = [g253_134_outputFileOut00_g253_95]


BAM_Analysis_Module_STAR_RSeQC_Summary(g253_134_outputFileOut00_g253_95.collect(),g_229_1_g253_95)
g253_95_outputFileTSV00 = BAM_Analysis_Module_STAR_RSeQC_Summary.out.g253_95_outputFileTSV00


BAM_Analysis_Module_STAR_featureCounts(g264_29_bam_file00_g253_133,g_229_1_g253_133,g253_125_run_parameters02_g253_133,g245_54_gtfFile03_g253_133)
g253_133_outputFileTSV00_g253_117 = BAM_Analysis_Module_STAR_featureCounts.out.g253_133_outputFileTSV00_g253_117


BAM_Analysis_Module_STAR_summary_featureCounts(g253_133_outputFileTSV00_g253_117.collect())
g253_117_outputFile00 = BAM_Analysis_Module_STAR_summary_featureCounts.out.g253_117_outputFile00
g253_117_outFileTSV11 = BAM_Analysis_Module_STAR_summary_featureCounts.out.g253_117_outFileTSV11


BAM_Analysis_Module_STAR_IGV_BAM2TDF_converter(g_229_0_g253_131,g264_29_bam_file01_g253_131,g245_54_genomeSizes22_g253_131)
g253_131_outputFileOut00 = BAM_Analysis_Module_STAR_IGV_BAM2TDF_converter.out.g253_131_outputFileOut00


BAM_Analysis_Module_STAR_Picard(g264_29_bam_file00_g253_121)
g253_121_outputFileOut00_g253_82 = BAM_Analysis_Module_STAR_Picard.out.g253_121_outputFileOut00_g253_82
g253_121_outputFilePdf12_g253_82 = BAM_Analysis_Module_STAR_Picard.out.g253_121_outputFilePdf12_g253_82


BAM_Analysis_Module_STAR_Picard_Summary(g253_121_outputFileOut00_g253_82.collect(),g_229_1_g253_82,g253_121_outputFilePdf12_g253_82.collect())
g253_82_outputFileTSV00 = BAM_Analysis_Module_STAR_Picard_Summary.out.g253_82_outputFileTSV00
g253_82_outputFilePdf11 = BAM_Analysis_Module_STAR_Picard_Summary.out.g253_82_outputFilePdf11


STAR_Module_STAR_Summary(g264_31_outputFileOut00_g264_18.groupTuple(),g264_31_logOut21_g264_18.groupTuple(),g264_31_progressOut52_g264_18.groupTuple(),g264_31_outputFileTab43_g264_18.groupTuple())
g264_18_outputFile00_g264_11 = STAR_Module_STAR_Summary.out.g264_18_outputFile00_g264_11
g264_18_logOut12_g_177 = STAR_Module_STAR_Summary.out.g264_18_logOut12_g_177
g264_18_name21_g264_11 = STAR_Module_STAR_Summary.out.g264_18_name21_g264_11


STAR_Module_merge_tsv_files_with_same_header(g264_18_outputFile00_g264_11.collect(),g264_18_name21_g264_11.collect())
g264_11_outputFileTSV00_g_198 = STAR_Module_merge_tsv_files_with_same_header.out.g264_11_outputFileTSV00_g_198

g264_11_outputFileTSV00_g_198= g264_11_outputFileTSV00_g_198.ifEmpty(ch_empty_file_1) 
g256_14_outputFileTSV01_g_198= g256_14_outputFileTSV01_g_198.ifEmpty(ch_empty_file_2) 
g249_10_outputFileTSV02_g_198= g249_10_outputFileTSV02_g_198.ifEmpty(ch_empty_file_3) 
g250_17_outputFileTSV03_g_198= g250_17_outputFileTSV03_g_198.ifEmpty(ch_empty_file_4) 
g247_9_outputFileTSV04_g_198= g247_9_outputFileTSV04_g_198.ifEmpty(ch_empty_file_5) 
g257_11_outputFileTSV05_g_198= g257_11_outputFileTSV05_g_198.ifEmpty(ch_empty_file_6) 
g257_21_outputFileTSV06_g_198= g257_21_outputFileTSV06_g_198.ifEmpty(ch_empty_file_7) 
g257_16_outputFileTSV07_g_198= g257_16_outputFileTSV07_g_198.ifEmpty(ch_empty_file_8) 
g257_24_outputFileTSV08_g_198= g257_24_outputFileTSV08_g_198.ifEmpty(ch_empty_file_9) 
g248_22_outFileTSV09_g_198= g248_22_outFileTSV09_g_198.ifEmpty(ch_empty_file_10) 


Overall_Summary(g264_11_outputFileTSV00_g_198,g256_14_outputFileTSV01_g_198,g249_10_outputFileTSV02_g_198,g250_17_outputFileTSV03_g_198,g247_9_outputFileTSV04_g_198,g257_11_outputFileTSV05_g_198,g257_21_outputFileTSV06_g_198,g257_16_outputFileTSV07_g_198,g257_24_outputFileTSV08_g_198,g248_22_outFileTSV09_g_198)
g_198_outputFileTSV00 = Overall_Summary.out.g_198_outputFileTSV00


MultiQC(g247_14_summary20_g_177.flatten().toList(),g250_26_rsemOut01_g_177.flatten().toList(),g264_18_logOut12_g_177.flatten().toList(),g257_28_FastQCout04_g_177.flatten().toList(),g256_46_bowfiles15_g_177.flatten().toList(),g254_134_outputFileOut06_g_177.flatten().toList(),g251_134_outputFileOut07_g_177.flatten().toList(),g253_134_outputFileOut08_g_177.flatten().toList(),g252_134_outputFileOut09_g_177.flatten().toList(),g248_36_outputDir013_g_177.flatten().toList(),g255_134_outputFileOut014_g_177.flatten().toList(),g257_31_FastQCout015_g_177.flatten().toList())
g_177_outputHTML00 = MultiQC.out.g_177_outputHTML00


STAR_Module_merge_transcriptome_bam(g264_31_transcriptome_bam60_g264_15.groupTuple())
g264_15_merged_bams00 = STAR_Module_merge_transcriptome_bam.out.g264_15_merged_bams00
g264_15_bam_index11 = STAR_Module_merge_transcriptome_bam.out.g264_15_bam_index11
g264_15_sorted_bam22 = STAR_Module_merge_transcriptome_bam.out.g264_15_sorted_bam22


}

workflow.onComplete {
println "##Pipeline execution summary##"
println "---------------------------"
println "##Completed at: $workflow.complete"
println "##Duration: ${workflow.duration}"
println "##Success: ${workflow.success ? 'OK' : 'failed' }"
println "##Exit status: ${workflow.exitStatus}"
}
