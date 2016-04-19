#!/usr/bin/perl -w
my @cardname=`netstat -i`;

my %cardlist =();

for (@cardname){
	
	if(/.*?\s+\S+:\S+:.*/)
	{
			$_ =~ s/(?:^\s+|\s+$|\*)//; #trim
			@thisvalue = split(/\s+/,$_);
	
		  $cardlist{ $thisvalue[0] }++;
	}
}

my $value = "";
my $num = keys %cardlist;
my $i =1 ;

for my $key (sort keys %cardlist ) {

my $detail = "";

my $period =0;
my $received=0;
my $sent=0;

my @cardstatResult = `netstat -I $key -s`;

for (@cardstatResult)
{


		$detail .= ($_)? "$_" : "";

		if(/\s+(\d+) seconds since last zeroed.*?/){
				$period = $1;
			}
		if(/\s+(\d+) bytes received.*?/){
				$received = $1;
		}
		if(/\s+(\d+) bytes sent.*?/){
			$sent = $1;
		}

}


		my @cardreset = `netstat -I$key -z`; 
		my $avgsent = ($period) ? $sent/$period : 0;
		my $avgreceived = ($period) ? $received/$period : 0;

		$value .=  sprintf "$key++%.2f++$sent++%.2f++$received++$period", $avgsent,$avgreceived;
		$value .="++\n$detail";
		if($i<$num)
		{
			$value .= ";;\n";
		}
		$i++;
}
print "+++\n$value\n+++\n";