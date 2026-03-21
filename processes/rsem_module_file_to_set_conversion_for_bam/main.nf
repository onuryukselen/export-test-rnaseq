
process RSEM_module_file_to_set_conversion_for_bam {

input:
 path bam

output:
 tuple val(name),file(bam)  ,emit:g250_23_bam_file00_g251_121 
 val publishdict  ,emit:g250_23_publishdict11 

script:
name = bam.baseName
if (name.endsWith(".genome_sorted")) {
	name = name.substring(0, name.lastIndexOf(".genome_sorted"));
} else if (name.endsWith("_sorted")) {
	name = name.substring(0, name.lastIndexOf("_sorted"));
}
    
publishdir = '{{Output Pattern Not Found!}}'
publishdict = [:]
publishdict["${bam}"] = params.outdir + "/${publishdir}/" + "${bam}"
"""
echo "done"	
"""
}

