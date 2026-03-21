//* autofill
//* platform
//* platform
//* autofill

process Kallisto_module_Kallisto_Alignment_Summary {

input:
 path kallistoDir

output:
 path "kallisto_alignment_sum.tsv"  ,emit:g248_22_outFileTSV09_g_198 

shell:
'''
#!/usr/bin/env perl
use List::Util qw[min max];
use strict;
use File::Basename;
use Getopt::Long;
use Pod::Usage;
use Data::Dumper;
my $indir = $ENV{'PWD'};

opendir D, $indir or die "Could not open $indir";
my @alndirs = sort { $a cmp $b } grep /^kallisto_/, readdir(D);
closedir D;

my @a=();
my %b=();
my %c=();
my $i=0;
my @headers = ();
my %tsv;
foreach my $d (@alndirs){
    my $dir = "${indir}/$d";
    my $libname=$d;
    $libname=~s/kallisto_//;
    my $multimapped;
    my $aligned;
    my $total;
    my $unique;
    
    # eg. [quant] processed 24,788 reads, 19,238 reads pseudoaligned
	chomp($total   = `cat ${dir}/kallisto.log | grep 'pseudoaligned' | sed 's/,//g' | awk '{sum+=\\$3} END {print sum}'`);
	chomp($aligned = `cat ${dir}/kallisto.log | grep 'pseudoaligned' | sed 's/,//g' | awk '{sum+=\\$5} END {print sum}'`);
	chomp($unique = `cat ${dir}/run_info.json | grep 'n_unique' | sed 's/,//g' | sed 's/"//g' | sed 's/://g' | awk '{sum+=\\$2} END {print sum}'`);
    $tsv{$libname}=[$libname, $total];
    push(@{$tsv{$libname}}, $aligned);
    push(@{$tsv{$libname}}, $unique);
}

push(@headers, "Sample");
push(@headers, "Total Reads");
push(@headers, "Pseudoaligned Reads (Kallisto)");
push(@headers, "Uniquely Mapped Reads (Kallisto)");

my @keys = keys %tsv;
my $summary = "kallisto_alignment_sum.tsv";
my $header_string = join("\\t", @headers);
`echo "$header_string" > $summary`;
foreach my $key (@keys){
    my $values = join("\\t", @{ $tsv{$key} });
        `echo "$values" >> $summary`;
}
'''
}

