#!/usr/bin/perl -w


my $num = ($ARGV[0]) ? $ARGV[0] : 15;

my @topresult = `top -d 1 -n $num`;


my $totalTop;
my $detail;
for (@topresult){

	if(/.*?PID.*/){
	$detail = "$_\n";
	}
	    #PID  USERNAME PRI  NICE   SIZE  RES  STATE  TIME  CPU      COMMAND
	if(/(?:\s+\d+|\d+)\s+\S+\s+\d+\s+\S+\s+\S+\s+\S+\s+\S+\s+\S+\s+(\d+\.\d+)%\s+.*?/)
	{
			$totalTop += $1; 
	 	 $detail .= $_;
	}
	

}

print "+++\n$totalTop\n+++\n$detail\n+++\n";

