//* params.pdfbox_path =  ""  //* @input
//* autofill
if ($HOSTNAME == "default"){
    $CPU  = 1
    $MEMORY = 32
}
//* platform
//* platform
//* autofill

process BAM_Analysis_Module_Kallisto_Picard {

input:
 tuple val(name), file(bam)

output:
 path "*_metrics"  ,emit:g255_121_outputFileOut00_g255_82 
 path "results/*.pdf"  ,emit:g255_121_outputFilePdf12_g255_82 

container 'quay.io/viascientific/picard:1.0'

when:
(params.run_Picard_CollectMultipleMetrics && (params.run_Picard_CollectMultipleMetrics == "yes")) || !params.run_Picard_CollectMultipleMetrics

script:
"""
picard CollectMultipleMetrics OUTPUT=${name}_multiple.out VALIDATION_STRINGENCY=LENIENT INPUT=${bam}
mkdir results && java -jar ${params.pdfbox_path} PDFMerger *.pdf results/${name}_multi_metrics.pdf
"""
}

