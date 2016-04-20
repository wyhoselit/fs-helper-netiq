#!/usr/bin/perl -w
use strict;

# these are the numbers pulled from system tools and interfaces
our $physicalMemorySize;     
our $physicalMemoryUsed;     
our $pagingSpaceSize;     
our $pagingSpaceUsed;    
our $virtualMemorySize;
our $virtualMemoryUsed;

# these are the target numbers we want to report back
our $physicalMemoryPercentUsed;
our	$physicalMemoryKBFree;
our	$pagingSpacePercentUsed;
our	$pagingSpaceKBFree;
our	$virtualMemoryPercentUsed;
our	$virtualMemoryKBFree;

our $detaillist;


&getData();

#[root@linux28 proc]# cat /proc/meminfo
#        total:    used:    free:  shared: buffers:  cached:
#Mem:  129204224 106921984 22282240        0 44314624 38420480
#Swap: 263168000 35667968 227500032
#MemTotal:       126176 kB
#MemFree:         21760 kB
#SwapTotal:      257000 kB
#SwapFree:       222168 kB
#safer to grab data from the one data per line, rather than the "Mem:" or "Swap:" lines in case formatting changes
sub getLinuxData{	
	my $cmd = "cat /proc/meminfo";
	my $details = "for physical memory size";
	my @lines = `$cmd`; 
	my $num = 0;
	for(@lines)
	{
		if($num < 3)
		{
			$detaillist .= $_;
		}
		$num++;
		if (/MemTotal:\s+(\d+) kB/ ){ 
			$physicalMemorySize = $1;     
			$detaillist .= $_;
		} 
		
		$details = "for physical memory amount free";
		if (/MemFree:\s+(\d+) kB/ ){ 
			$physicalMemoryUsed = $physicalMemorySize - $1;     
			$detaillist .= $_;
		}
		$details = "for pagefile size";
		if (/SwapTotal:\s+(\d+) kB/ ){ 
			$pagingSpaceSize = $1;     
			$detaillist .= $_;
		}
		$details = "for pagefile amount free";
		if (/SwapFree:\s+(\d+) kB/ ){ 
			$pagingSpaceUsed = $pagingSpaceSize - $1;     
			$detaillist .= $_;
		}
	}
		return 1; # success
}


#obtain data from system and crunch numbers to get desired results
sub getData{
	&getLinuxData();
	
	$virtualMemorySize = $physicalMemorySize + $pagingSpaceSize;
	$virtualMemoryUsed = $physicalMemoryUsed + $pagingSpaceUsed;

	$virtualMemoryPercentUsed = 100 * $virtualMemoryUsed / $virtualMemorySize;
	$physicalMemoryPercentUsed = 100 * $physicalMemoryUsed / $physicalMemorySize;
	$pagingSpacePercentUsed = 100 * $pagingSpaceUsed / $pagingSpaceSize;

	$virtualMemoryKBFree = $virtualMemorySize - $virtualMemoryUsed;
	$physicalMemoryKBFree = $physicalMemorySize - $physicalMemoryUsed;
	$pagingSpaceKBFree = $pagingSpaceSize - $pagingSpaceUsed;
	
	
	print "+++\n$virtualMemoryPercentUsed\n+++\n$virtualMemoryKBFree\n";
	print "+++\n$physicalMemoryPercentUsed\n+++\n$physicalMemoryKBFree\n";
	print "+++\n$pagingSpacePercentUsed\n+++\n$pagingSpaceKBFree\n+++\n$detaillist\n+++\n";
	
}

