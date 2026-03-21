
process STAR_Module_file_to_set_conversion_for_bam {

publishDir params.outdir, mode: 'copy', saveAs: {filename -> if (filename =~ /bam$/) "star/$filename"}
input:
 path bam

output:
 tuple val(name),file(bam)  ,emit:g264_29_bam_file00_g253_121 
 val publishdict  ,emit:g264_29_publishdict11 

script:
name = bam.baseName
if (name.endsWith(".genome_sorted")) {
	name = name.substring(0, name.lastIndexOf(".genome_sorted"));
} else if (name.endsWith("_sorted")) {
	name = name.substring(0, name.lastIndexOf("_sorted"));
}
    
publishdir = 'star'
publishdict = [:]
publishdict["${bam}"] = params.outdir + "/${publishdir}/" + "${bam}"
"""
echo "done"	
"""
}

