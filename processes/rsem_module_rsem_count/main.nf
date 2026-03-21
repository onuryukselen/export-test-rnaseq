//* autofill
//* platform
//* platform
//* autofill

process RSEM_module_RSEM_Count {

publishDir params.outdir, mode: 'copy', saveAs: {filename -> if (filename =~ /.*.tsv$/) "rsem_summary/$filename"}
input:
 path rsemOut

output:
 path "*.tsv"  ,emit:g250_21_outputFile00 
 val wdir  ,emit:g250_21_wdir10_g250_14 

shell:
wdir='rsem_summary/genes_expression_expected_count.tsv'
if (params.gtf){
	gtf=params.gtf
}
if (params.senseantisense){
	senseantisense = params.senseantisense
}
'''
#!/usr/bin/env perl

my %tf = (
        expected_count => 4,
        tpm => 5,
        fpkm => 6,
    );

my $indir = $ENV{'PWD'};
$outdir = $ENV{'PWD'};

my @sense_antisense = ("", ".forward", ".reverse");
my @gene_iso_ar = ("genes", "isoforms");
my @tpm_fpkm_expectedCount_ar = ("expected_count", "tpm");
for($m = 0; $m <= $#sense_antisense; $m++) {
	my $sa = $sense_antisense[$m];
	for($l = 0; $l <= $#gene_iso_ar; $l++) {
	    my $gene_iso = $gene_iso_ar[$l];
	    for($ll = 0; $ll <= $#tpm_fpkm_expectedCount_ar; $ll++) {
	        my $tpm_fpkm_expectedCount = $tpm_fpkm_expectedCount_ar[$ll];
	
	        opendir D, $indir or die "Could not open $indir\n";
	        my @alndirs = sort { $a cmp $b } grep /^pipe/, readdir(D);
	        closedir D;
	    
	        my @a=();
	        my %b=();
	        my %c=();
	        my $i=0;
	        my $saexist=0;
	        foreach my $d (@alndirs){ 
	            my $dir = "${indir}/$d";
	            print $d."\n";
	            my $libname=$d;
	            $libname=~s/pipe\\.rsem\\.//;
	    
	            $i++;
	            $a[$i]=$libname;
	            if (-e "${dir}/rsem.out$sa.$libname.$gene_iso.results"){
	            	$saexist=1;
	         
		            open IN,"${dir}/rsem.out$sa.$libname.$gene_iso.results";
		            $_=<IN>;
		            while(<IN>)
		            {
		                my @v=split; 
		                $b{$v[0]}{$i}=$v[$tf{$tpm_fpkm_expectedCount}];
		                $c{$v[0]}=$v[1];
		            }
		            close IN;
	            }
	        }
	        if ($saexist==1){
		        my $outfile="${indir}/${gene_iso}${sa}_expression_"."$tpm_fpkm_expectedCount".".tsv";
		        open OUT, ">$outfile";
		        if ($gene_iso ne "isoforms") {
		            print OUT "gene\ttranscript";
		        } else {
		            print OUT "transcript\tgene";
		        }
		    
		        for(my $j=1;$j<=$i;$j++) {
		            print OUT "\t$a[$j]";
		        }
		        print OUT "\n";
		    
		        foreach my $key (keys %b) {
		            print OUT "$key\t$c{$key}";
		            for(my $j=1;$j<=$i;$j++){
		                print OUT "\t$b{$key}{$j}";
		            }
		            print OUT "\n";
		        }
		        close OUT;
		        if ($sa eq ".reverse"){
		        	my $com = "perl !{senseantisense} !{gtf} ${indir}/${gene_iso}.forward_expression_${tpm_fpkm_expectedCount}.tsv ${indir}/${gene_iso}${sa}_expression_${tpm_fpkm_expectedCount}.tsv";
		        	`$com`;
		        	$com = "rm -rf ${indir}/${gene_iso}.forward_expression_${tpm_fpkm_expectedCount}.tsv ${indir}/${gene_iso}${sa}_expression_${tpm_fpkm_expectedCount}.tsv";
		        	`$com`;
		        }
	        }
	    }
	}
}
'''
}

