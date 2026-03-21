
process Sequential_Mapping_Module_Sequential_Mapping_Bam_Dedup_count {

publishDir params.outdir, mode: 'copy', saveAs: {filename -> if (filename =~ /.*.counts.tsv$/) "Sequential_Mapping_Bam_dedup_count/$filename"}
input:
 path bam
 path index
 path bowtie_index
 path bowtie2_index
 path star_index
 path commondb

output:
 path "*.counts.tsv"  ,emit:g256_45_outputFileTSV00 

shell:
mappingListQuoteSep = mapList.collect{ '"' + it + '"'}.join(",")
rawIndexList = indexList.collect{ '"' + it + '"'}.join(",")
selectSeqListQuote = selectSequenceList.collect{ '"' + it + '"'}.join(",")
alignerListQuote = alignerList.collect{ '"' + it + '"'}.join(",")
'''
#!/usr/bin/env perl
use List::Util qw[min max];
use File::Basename;
use Getopt::Long;
use Pod::Usage;
use Data::Dumper;

my @header;
my @header_antisense;
my @header_sense;
my %all_files;
my %sense_files;
my %antisense_files;

my @mappingList = (!{mappingListQuoteSep});
my @rawIndexList = (!{rawIndexList});
my @selectSeqList = (!{selectSeqListQuote});
my @alignerList = (!{alignerListQuote});

my %indexHash;
my %selectSeqHash;
my %alignerHash;
my $dedup = "";
@indexHash{@mappingList} = @rawIndexList;
@selectSeqHash{@mappingList} = @selectSeqList;
@alignerHash{@mappingList} = @alignerList;

chomp(my $contents = `ls *.bam`);
my @files = split(/[\\n]+/, $contents);
foreach my $file (@files){
        $file=~/(.*)@(.*)_sorted(.*)\\.bam/;
        my $mapper = $1; 
        my $name = $2; ##header
        #print $3;
        if ($3 eq ".dedup"){
            $dedup = ".dedup";
        }
        if ($name=~/_antisense$/){
        	push(@header_antisense, $name) unless grep{$_ eq $name} @header_antisense; #mapped element header
        	$antisense_files{$mapper} .= $file." ";
        }
        elsif ($name=~/_sense$/){
        	push(@header_sense, $name) unless grep{$_ eq $name} @header_sense; #mapped element header
        	$sense_files{$mapper} .= $file." ";
        }
        else{
			push(@header, $name) unless grep{$_ eq $name} @header; #mapped element header
	        $all_files{$mapper} .= $file." ";
        }
}

runCov(\\%all_files, \\@header, \\@indexHash, "", $dedup);
runCov(\\%sense_files, \\@header_sense, \\@indexHash, "sense", $dedup);
runCov(\\%antisense_files, \\@header_antisense, \\@indexHash, "antisense", $dedup);

sub runCov {
	my ( \$files, \$header, \$indexHash, \$sense_antisense, \$dedup) = @_;
	open OUT, ">header".\$sense_antisense.".tsv";
	print OUT join ("\\t", "id","len",@{\$header}),"\\n";
	close OUT;
	my $par = "";
	if ($sense_antisense=~/^sense\$/){
      $par = "-s";
    }elsif($sense_antisense=~/^antisense\$/){
      $par = "-S";
    }
	
	foreach my $key (sort keys %{\$files}) {  
	   my $bamFiles = ${\$files}{$key};
	   
	   my $prefix = ${indexHash}{$key};
	   my $selectedSeq = ${selectSeqHash}{$key};
	   my $aligner = ${alignerHash}{$key};
	   if ($selectedSeq eq "genome"){
	   	  if ($aligner eq "bowtie"){
	   		$basename = `basename $prefix/*.rev.1.ebwt | cut -d. -f1`;
	   	  } elsif ($aligner eq "bowtie2"){
	   		$basename = `basename $prefix/*.rev.1.bt2 | cut -d. -f1`;
	   	  } elsif ($aligner eq "STAR"){
	   	    $basename = `basename $prefix/*.gtf | cut -d. -f1`;
	   	  }
	   	  $basename =~ s|\\s*$||;
	   	  $prefix = $prefix."/".$basename;
	   }  elsif($selectedSeq eq "custom"){
	   	  if (substr($prefix, 0, length("s3")) eq "s3"){
	   	  	 my $filename = (split '/', $prefix)[-1];
	   	  	 $filename =~ s/\\.fa//;
	   	  	 $prefix = "custom_seqs/${key}/${filename}";
	   	  	 print "new prefix $prefix\\n";
	   	  }
       }
	   
		unless (-e $prefix.".bed") {
            print "2: bed not found run makeBed\\n";
                if (-e $prefix.".fa") {
                    makeBed($prefix.".fa", $key, $prefix.".bed");
                } elsif(-e $prefix.".fasta"){
                    makeBed($prefix.".fasta", $key, $prefix.".bed");
                }
        }
	    
		my $com =  "bedtools multicov $par -bams $bamFiles -bed ".$prefix.".bed > $key${dedup}${sense_antisense}.counts.tmp\\n";
        print $com;
        `$com`;
        my $iniResColumn = int(countColumn($prefix.".bed")) + 1;
	    `awk -F \\"\\\\t\\" \\'{a=\\"\\";for (i=$iniResColumn;i<=NF;i++){a=a\\"\\\\t\\"\\$i;} print \\$4\\"\\\\t\\"(\\$3-\\$2)\\"\\"a}\\' $key${dedup}${sense_antisense}.counts.tmp> $key${dedup}${sense_antisense}.counts.tsv`;
	    `sort -k3,3nr $key${dedup}${sense_antisense}.counts.tsv>$key${dedup}${sense_antisense}.sorted.tsv`;
        `cat header${sense_antisense}.tsv $key${dedup}${sense_antisense}.sorted.tsv> $key${dedup}${sense_antisense}.counts.tsv`;
	}
}

sub countColumn {
    my ( \$file) = @_;
    open(IN, \$file);
    my $line=<IN>;
    chomp($line);
    my @cols = split('\\t', $line);
    my $n = @cols;
    close OUT;
    return $n;
}

sub makeBed {
    my ( \$fasta, \$type, \$bed) = @_;
    print "makeBed $fasta\\n";
    print "makeBed $bed\\n";
    open OUT, ">$bed";
    open(IN, \$fasta);
    my $name="";
    my $seq="";
    my $i=0;
    while(my $line=<IN>){
        chomp($line);
        if($line=~/^>(.*)/){
            $i++ if (length($seq)>0);
            print OUT "$name\\t1\\t".length($seq)."\\t$name\\t0\\t+\\n" if (length($seq)>0); 
            $name="$1";
            $seq="";
        } elsif($line=~/[ACGTNacgtn]+/){
            $seq.=$line;
        }
    }
    $name=~s/\\r//g;
    print OUT "$name\\t1\\t".length($seq)."\\t$name\\t0\\t+\\n" if (length($seq)>0); 
    close OUT;
}

'''
}

