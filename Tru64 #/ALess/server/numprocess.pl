#!/usr/bin/perl -w
use strict;
my @results=`top -d 1 -n 10000`;


my ($running,$numRun,$title);

for (@results)
{
	if(/(\d+)\s+processes.*?(\d+).*?(\d+).*?(\d+).*?/)
	{
		$numRun = $2;
		print "+++\n";
		print "$1++$2++$3++$4\n";
		print "++\n";
		print "$_";
	}

	if(/.*?PID.*?/)
	{
			$title = "$_";
	}
	if(/.*?\s+run\s+.*?/)
	{
		$running .="$_";
	}

		

}

if($numRun){
print "\nRunning Process List: \n$title\n$running\n";
}
print"+++\n";