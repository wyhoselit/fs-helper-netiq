#!/usr/bin/perl -w
use strict;

#cpuusage

my $simpleNoTimes = 5;
my @vmstatresult=`vmstat 1 $simpleNoTimes`;
my @psresult = `ps -o pcpu,psr,comm -A`;



my $us;
my $sy;
my $id;
my $count = 0;
my $detail = "";
for (@vmstatresult)
{
		if(/.*?procs.*?/)
		{
			$detail = "$_";
		}
		if(/.*?free.*?/){
			$detail .= "$_";
		}
		if(/^(?:\s+\d+|\d+).*/)
		{
			$detail .="$_";

			$count ++;
			$_ =~ s/(?:^\s+|\s+$)//; #trim
			
			my @thisvalue = split(/\s+/,$_);
			$us += $thisvalue[15];
			$sy += $thisvalue[16];
			$id += $thisvalue[17];

			}
}

	my $cpuIDLE = $id/ $count;
	my $cpuUSER = $us / $count;
	my $cpuSYS = $sy / $count;
	my $cpuUsage = 100 - $cpuIDLE;
	
print "+++\n";
printf "%.2f,%.2f,%.2f,%.2f\n",$cpuUsage,$cpuIDLE,$cpuUSER,$cpuSYS;



my $cpuinfo = ();

for (@psresult)
{
	if(/(?:\s+\d+|\d+)\s.*/)
	{
		$_ =~ s/^\s+//;
		my @thisvalue = split(/\s+/,$_);
		my $thiscpu = $thisvalue[1] ;
		$thiscpu =~ s/~//gm;
		$cpuinfo->{$thiscpu} += $thisvalue[0];
	}
	
}

print "+++\n";
my $num = keys %$cpuinfo;
my $i =1 ;

  while(  my ($k, $v) = each %$cpuinfo ) {
        print "cpu$k,$v";
        if($i<$num)
        {
        print ",";
        }   
        $i++;
    }
        

print "\n+++\n$detail\n+++\n";