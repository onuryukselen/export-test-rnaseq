//* autofill
//* platform
//* platform
//* autofill

process Salmon_module_Salmon_Alignment_Summary {

input:
 path kallistoDir

output:
 path "salmon_alignment_sum.tsv"  ,emit:salmon_alignment_sum_tsv 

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
my @alndirs = sort { $a cmp $b } grep /^salmon_/, readdir(D);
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
    $libname=~s/salmon_//;
    my $multimapped;
    my $aligned;
    my $total;
    my $unique;
    
    # eg. [quant] processed 24,788 reads, 19,238 reads pseudoaligned
	chomp($total   = `cat ${dir}/aux_info/meta_info.json | grep 'num_processed' | sed 's/,//g' | sed 's/"//g' | sed 's/://g' | awk '{sum+=\\$2} END {print sum}'`);
	chomp($aligned = `cat ${dir}/aux_info/meta_info.json | grep 'num_mapped' | sed 's/,//g' | sed 's/"//g' | sed 's/://g' | awk '{sum+=\\$2} END {print sum}'`);
	chomp($unique = `cat ${dir}/aux_info/ambig_info.tsv  | awk -F"\\t" '{ sum+=\\$1} END {print sum}'`);
    $tsv{$libname}=[$libname, $total];
    push(@{$tsv{$libname}}, $aligned);
    push(@{$tsv{$libname}}, $unique);
}

push(@headers, "Sample");
push(@headers, "Total Reads");
push(@headers, "Pseudoaligned Reads (Salmon)");
push(@headers, "Uniquely Mapped Reads (Salmon)");

my @keys = keys %tsv;
my $summary = "salmon_alignment_sum.tsv";
my $header_string = join("\\t", @headers);
`echo "$header_string" > $summary`;
foreach my $key (@keys){
    my $values = join("\\t", @{ $tsv{$key} });
        `echo "$values" >> $summary`;
}
'''
}

