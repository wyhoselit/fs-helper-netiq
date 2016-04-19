#!/usr/bin/perl -w
my $simpleNoTimes = 5;

my @iostatresult = `iostat 1 $simpleNoTimes`;


my @nmDisk;
my %nmDiskValue;

my $detail;
my $value = "";
my $count = 0;
for (@iostatresult)
{
	$detail .= "$_";
	if(/.*?tty.*?/)
	{
		@nmDisk = split(/\s+/,$_);
	}
	if(/\s+\d+.*/)
	{

		$count++;
		my @iostat = split(/\s+/,$_);
		for(my $i=2;$i<@nmDisk-1;$i++){


			$nmDiskValue->{$nmDisk[$i]}{'bps'} += $iostat[(($i-1)*2)+1];
		$nmDiskValue->{$nmDisk[$i]}{'tps'} += $iostat[(($i-1)*2)+2];
#			$value .= "$nmDisk[$i],$iostat[(($i-1)*2)+1],$iostat[(($i-1)*2)+2];";
			
		}
	}

}
  

 for my $key (keys %$nmDiskValue) {
 
	my $thisbps = $nmDiskValue->{$key}{'bps'} /$count;
	my $thistps = $nmDiskValue->{$key}{'tps'} /$count;

	$value .= sprintf( "$key,%.2f,%.2f;", $thisbps,$thistps); 	
 }
print "+++\n$value\n+++\n$detail\n+++\n";
