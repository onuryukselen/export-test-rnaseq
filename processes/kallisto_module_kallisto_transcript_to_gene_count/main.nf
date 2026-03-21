//* params.gtf =  ""  //* @input

//* autofill
//* platform
//* platform
//* autofill

process Kallisto_module_Kallisto_transcript_to_gene_count {

input:
 path outDir
 path gtf

output:
 path newoutDir  ,emit:g248_38_outputDir00_g248_39 

shell:
newoutDir = "genes_" + outDir
'''
#!/usr/bin/env perl
use strict;
use Getopt::Long;
use IO::File;
use Data::Dumper;

my $gtf_file = "!{gtf}";
my $kallisto_transcript_matrix_in = "!{outDir}/abundance_isoforms.tsv";
my $kallisto_transcript_matrix_out = "!{outDir}/abundance_genes.tsv";
open(IN, "<$gtf_file") or die "Can't open $gtf_file.\\n";
my %all_genes; # save gene_id of transcript_id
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
  } 
}


# print Dumper \\%all_genes;

#Parse the kallisto input file, determine gene IDs for each transcript, and calculate sum TPM values
my %gene_exp;
my %gene_length;
my %samples;
my $ki_fh = IO::File->new($kallisto_transcript_matrix_in, 'r');
my $header = '';
my $h = 0;
while (my $ki_line = $ki_fh->getline) {
  $h++;
  chomp($ki_line);
  my @ki_entry = split("\\t", $ki_line);
  my $s = 0;
  if ($h == 1){
    $header = $ki_line;
    my $first_col = shift @ki_entry;
    my $second_col = shift @ki_entry;
    foreach my $sample (@ki_entry){
      $s++;
      $samples{$s}{name} = $sample;
    }
    next;
  }
  my $trans_id = shift @ki_entry;
  my $length = shift @ki_entry;
  my $gene_id;
  if ($all_genes{$trans_id}){
    $gene_id = $all_genes{$trans_id};
  }elsif($trans_id =~ /ERCC/){
    $gene_id = $trans_id;
  }else{
    print "\\n\\nCould not identify gene id from trans id: $trans_id\\n\\n";
  }

  $s = 0;
  foreach my $value (@ki_entry){
    $s++;
    $gene_exp{$gene_id}{$s} += $value;
  }
  if ($gene_length{$gene_id}){
    $gene_length{$gene_id} = $length if ($length > $gene_length{$gene_id});
  }else{
    $gene_length{$gene_id} = $length;
  }

}
$ki_fh->close;

my $ko_fh = IO::File->new($kallisto_transcript_matrix_out, 'w');
unless ($ko_fh) { die('Failed to open file: '. $kallisto_transcript_matrix_out); }

print $ko_fh "$header\\n";
foreach my $gene_id (sort {$a cmp $b} keys %gene_exp){
  print $ko_fh "$gene_id\\t$gene_length{$gene_id}\\t";
  my @vals;
  foreach my $s (sort {$a <=> $b} keys %samples){
     push(@vals, $gene_exp{$gene_id}{$s});
  }
  my $val_string = join("\\t", @vals);
  print $ko_fh "$val_string\\n";
}


$ko_fh->close;
if (checkFile("!{outDir}")){
	rename ("!{outDir}", "!{newoutDir}");
}

sub checkFile {
    my ($file) = @_;
    print "$file\\n";
    return 1 if ( -e $file );
    return 0;
}

'''
}

