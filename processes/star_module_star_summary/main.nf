
process STAR_Module_STAR_Summary {

publishDir params.outdir, mode: 'copy', saveAs: {filename -> if (filename =~ /.*.(out|tab)$/) "star/$filename"}
input:
 tuple val(name), file(alignSum)
 tuple val(name), file(LogOut)
 tuple val(name), file(progressOut)
 tuple val(name), file(TabOut)

output:
 path "*.tsv"  ,emit:g264_18_outputFile00_g264_11 
 path "*.{out,tab}"  ,emit:g264_18_logOut12_g_177 
 val "star_alignment_sum"  ,emit:g264_18_name21_g264_11 

shell:
star_mapping_prefix = params.STAR_Module_STAR_Summary.star_mapping_prefix
if (params.star_mapping_prefix){
	star_mapping_prefix = params.star_mapping_prefix
}
'''
#!/usr/bin/env perl
use List::Util qw[min max];
use strict;
use File::Basename;
use Getopt::Long;
use Pod::Usage; 
use Data::Dumper;

my %tsv;
my @headers = ();
my $name = "!{name}";

# merge output files 
runCommand("cat !{alignSum} >${name}!{star_mapping_prefix}_Log.final.out");
runCommand("cat !{LogOut} >${name}!{star_mapping_prefix}_Log.out");
runCommand("cat !{progressOut} >${name}!{star_mapping_prefix}_Log.progress.out");
runCommand("cat !{TabOut} >${name}!{star_mapping_prefix}_SJ.out.tab");

alteredAligned();

my @keys = keys %tsv;
my $summary = "$name"."_star_sum.tsv";
my $header_string = join("\\t", @headers);
`echo "$header_string" > $summary`;
foreach my $key (@keys){
	my $values = join("\\t", @{ $tsv{$key} });
	`echo "$values" >> $summary`;
}


sub alteredAligned
{
	my @files = qw(!{alignSum});
	my $multimappedSum;
	my $alignedSum;
	my $inputCountSum;
	push(@headers, "Sample");
    push(@headers, "Total Reads");
	push(@headers, "Multimapped Reads Aligned (STAR)");
	push(@headers, "Unique Reads Aligned (STAR)");
	foreach my $file (@files){
		my $multimapped;
		my $aligned;
		my $inputCount;
		chomp($inputCount = `cat $file | grep 'Number of input reads' | awk '{sum+=\\$6} END {print sum}'`);
		chomp($aligned = `cat $file | grep 'Uniquely mapped reads number' | awk '{sum+=\\$6} END {print sum}'`);
		chomp($multimapped = `cat $file | grep 'Number of reads mapped to multiple loci' | awk '{sum+=\\$9} END {print sum}'`);
		$multimappedSum += int($multimapped);
        $alignedSum += int($aligned);
        $inputCountSum += int($inputCount);
	}
	$tsv{$name} = [$name, $inputCountSum];
	push(@{$tsv{$name}}, $multimappedSum);
	push(@{$tsv{$name}}, $alignedSum);
}

sub runCommand {
    my ($com) = @_;
    my $error = system($com);
    if   ($error) { die "Command failed: $error $com\\n"; }
    else          { print "Command successful: $com\\n"; }
}

'''


}

