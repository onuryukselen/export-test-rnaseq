igv_extention_factor = task.ext.get('igv_extention_factor') != null ? task.ext.get('igv_extention_factor') : "0"
igv_window_size = task.ext.get('igv_window_size') != null ? task.ext.get('igv_window_size') : "5"

//* autofill
if ($HOSTNAME == "default"){
    $CPU  = 1
    $MEMORY = 24
}
//* platform
//* platform
//* autofill

process BAM_Analysis_Module_RSEM_IGV_BAM2TDF_converter {

input:
 val mate
 tuple val(name), file(bam)
 path genomeSizes

output:
 path "*.tdf"  ,emit:*_tdf_out 

when:
(params.run_IGV_TDF_Conversion && (params.run_IGV_TDF_Conversion == "yes")) || !params.run_IGV_TDF_Conversion

script:
pairedText = (params.nucleicAcidType == "dna" && mate == "pair") ? " --pairs " : ""
nameAll = bam.toString()
if (nameAll.contains('_sorted.bam')) {
    runSamtools = "samtools index ${nameAll}"
    nameFinal = nameAll
} else {
    runSamtools = "samtools sort -o ${name}_sorted.bam $bam && samtools index ${name}_sorted.bam "
    nameFinal = "${name}_sorted.bam"
}
"""
$runSamtools
igvtools count -w ${igv_window_size} -e ${igv_extention_factor} ${pairedText} ${nameFinal} ${name}.tdf ${genomeSizes}
"""
}

