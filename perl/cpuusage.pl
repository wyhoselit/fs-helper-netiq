#!/usr/bin/perl -w
use strict;

#cpuusage
my @psresult = `top -b -n 1`;
my ($u,$n,$s,$i);
my $detail;
for (@psresult )
{
		$detail .= $_;

	if(/\s+total.*/)
	{
		$_ =~ s/^\s+//;
		$_ =~ s/%//g;  #remote %
		my @thisvalue = split(/\s+/,$_);
		$u = $thisvalue[1];
		$n = $thisvalue[2];
		$s = $thisvalue[3];
		$i = $thisvalue[7];
		last;
	}
	
}

print "\n+++\n$u\n+++\n$n\n+++\n$s\n+++\n$i\n+++\n$detail\n+++\n";