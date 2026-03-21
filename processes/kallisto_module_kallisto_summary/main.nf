//* params.gtf =  ""  //* @input

//* autofill
//* platform
//* platform
//* autofill

process Kallisto_module_Kallisto_Summary {

publishDir params.outdir, mode: 'copy', saveAs: {filename -> if (filename =~ /.*.tsv$/) "kallisto_count/$filename"}
input:
 path kallistoOut
 path gtf

output:
 path "*.tsv"  ,emit:g248_39_outputFile00 

shell:
'''
#!/usr/bin/env perl
use Data::Dumper;
use strict;

### Parse gtf file
my $gtf_file = "!{gtf}";
open(IN, "<$gtf_file") or die "Can't open $gtf_file.\\n";
my %all_genes; # save gene_id of transcript_id
my %all_trans; # map transcript_id of genes
while(<IN>){
  next if(/^##/); #ignore header
  chomp;
  my %attribs = ();
  my ($chr, $source, $type, $start, $end, $score,
    $strand, $phase, $attributes) = split("\\t");
  my @add_attributes = split(";", $attributes);
  # store ids and additional information in second hash
  foreach my $attr ( @add_attributes ) {
     next unless $attr =~ /^\\s*(.+)\\s(.+)$/;
     my $c_type  = $1;
     my $c_value = $2;
     $c_value =~ s/\\"//g;
     if($c_type  && $c_value){
       if(!exists($attribs{$c_type})){
         $attribs{$c_type} = [];
       }
       push(@{ $attribs{$c_type} }, $c_value);
     }
  }
  #work with the information from the two hashes...
  if(exists($attribs{'transcript_id'}->[0]) && exists($attribs{'gene_id'}->[0])){
    if(!exists($all_genes{$attribs{'transcript_id'}->[0]})){
        $all_genes{$attribs{'transcript_id'}->[0]} = $attribs{'gene_id'}->[0];
    }
    if(!exists($all_trans{$attribs{'gene_id'}->[0]})){
        $all_trans{$attribs{'gene_id'}->[0]} = $attribs{'transcript_id'}->[0];
    } else {
    	if (index($all_trans{$attribs{'gene_id'}->[0]}, $attribs{'transcript_id'}->[0]) == -1) {
			$all_trans{$attribs{'gene_id'}->[0]} = $all_trans{$attribs{'gene_id'}->[0]} . "," .$attribs{'transcript_id'}->[0];
		}
    	
    }
  } 
}


print Dumper \\%all_trans;



#### Create summary table

my %tf = (
        expected_count => 3,
        tpm => 4
    );

my $indir = $ENV{'PWD'};
my $outdir = $ENV{'PWD'};

my @gene_iso_ar = ("genes","isoforms");
my @tpm_fpkm_expectedCount_ar = ("expected_count", "tpm");
for(my $l = 0; $l <= $#gene_iso_ar; $l++) {
    my $gene_iso = $gene_iso_ar[$l];
    for(my $ll = 0; $ll <= $#tpm_fpkm_expectedCount_ar; $ll++) {
        my $tpm_fpkm_expectedCount = $tpm_fpkm_expectedCount_ar[$ll];

        opendir D, $indir or die "Could not open $indir\\n";
        my @alndirs = sort { $a cmp $b } grep /^genes_kallisto_/, readdir(D);
        closedir D;
    
        my @a=();
        my %b=();
        my %c=();
        my $i=0;
        foreach my $d (@alndirs){ 
            my $dir = "${indir}/$d";
            print $d."\\n";
            my $libname=$d;
            $libname=~s/genes_kallisto_//;
            $i++;
            $a[$i]=$libname;
            open IN,"${dir}/abundance_${gene_iso}.tsv";
            $_=<IN>;
            while(<IN>)
            {
                my @v=split; 
                # $v[0] -> transcript_id
                # $all_genes{$v[0]} -> $gene_id
                if ($gene_iso eq "isoforms"){
                	$c{$v[0]}=$all_genes{$v[0]};
                } elsif ($gene_iso eq "genes"){
                	$c{$v[0]}=$all_trans{$v[0]};
                } 
                $b{$v[0]}{$i}=$v[$tf{$tpm_fpkm_expectedCount}];
                 
            }
            close IN;
        }
        my $outfile="${indir}/"."$gene_iso"."_expression_"."$tpm_fpkm_expectedCount".".tsv";
        open OUT, ">$outfile";
        if ($gene_iso ne "isoforms") {
            print OUT "gene\\ttranscript";
        } else {
            print OUT "transcript\\tgene";
        }
    
        for(my $j=1;$j<=$i;$j++) {
            print OUT "\\t$a[$j]";
        }
        print OUT "\\n";
    
        foreach my $key (keys %b) {
            print OUT "$key\\t$c{$key}";
            for(my $j=1;$j<=$i;$j++){
                print OUT "\\t$b{$key}{$j}";
            }
            print OUT "\\n";
        }
        close OUT;
    }
}

'''
}

