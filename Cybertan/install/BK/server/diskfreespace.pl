#!/usr/bin/perl -w
my $checkDisk = join ("|",@ARGV);
$checkDisk =~ tr/,/|/;
my @dfresult = `df -k`;

my $detail;
my $value;
$value = "";
for (@dfresult)
{
  if($_)
  {
	$detail .= "$_";
	if(! (/.*Filesystem.*?/ || /.*proc.*/))
	{
		my @thisDisk = split(/\s+/,$_);
	
	
	if(!$checkDisk  || $thisDisk[5]=~/^($checkDisk)$/ )
	{
		$value .= "$thisDisk[5],$thisDisk[3],$thisDisk[1],";
		$value .= sprintf "%.2f;",(100*$thisDisk[2]/$thisDisk[1]);
	}	#print "$_\n";
	}
 }
}

print "+++\n$value\n+++\n$detail\n+++\n";