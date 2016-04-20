#!/usr/bin/perl -w

if(@ARGV <1 ) {

print ("error: no process name\n");
}
else
{
my $thisprocess = join ("|",@ARGV);
$thisprocess =~ s/,/|/g;

my $checkProcess = ();
my @arrayProcess = split(/\|/,$thisprocess);
for (@arrayProcess) {
  $checkProcess{ $_ }++;
} 
    
my @psresult=`ps -o pcpu,pmem,comm,state,pid,cputime,nice,user -ax`;


my $title ="";
my %meture;

$meture->{T} = 1024*1024*1024;
$meture->{G} = 1024*1024;
$meture->{M} = 1024;
$meture->{K} = 1;
$meture->{B} = 1/1024;

for (@psresult)
{
	if(/.*?CPU.*?TIME.*?/)
	{
			$title = "$_\n";
	}
	if(/(?:\s+\d+|\d+)\S+\s+\S+\s+(\S+).*/ && $1=~/^($thisprocess)$/)
	{
		my $detail = $_;		
		my @thisvalue = ();
		my $thismem = 0;

		$_ =~ s/(?:^\s+|\s+$)//; #trim
		@thisvalue = split(/\s+/,$_);
		$checkProcess->{ $thisvalue[2] }{'CPU'} += $thisvalue[0];
		
		
		#$thisvalue[1] =~ /((\d+.\d+|\d+))(\w)/;
		$thisvalue[1] =~ /(\d+\.\d+|\d+)/; 
		#$thismem = $1 * $meture->{$3};
		$thismem = $1;
		$checkProcess->{ $thisvalue[2] }{'MEM'} += $thismem;
	$checkProcess->{$thisvalue[2] }{'DETAIL'} .= $detail;
	}

}







print "++++";

 for my $key (sort keys %checkProcess ) {
		print "$key++";
		if(defined $checkProcess->{ $key }{'CPU'}){
			print $checkProcess->{ $key }{'CPU'}."++";
			print $checkProcess->{ $key }{'MEM'}."++\n";
			print "$title\n";
		  print $checkProcess->{$key}{'DETAIL'}."\n;";
		}
		else
		{
			print "NA++NA++NA;";
		}
}

print "++++\n";

}
