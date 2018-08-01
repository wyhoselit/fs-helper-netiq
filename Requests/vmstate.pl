#!/usr/bin/perl
use strict;
use warnings;

my @vmstat = `vmstat 1 2`;
# The chomp deletes the newlines in the array elements.
chomp @vmstat;
# <<procs -----------memory---------- ---swap-- -----io---- -system-- ------cpu----->>
# << r  b   swpd   free   buff  cache   si   so    bi    bo   in   cs us sy id wa st>>
#   1   2    3      4      5     6       7   8     9     10   11   12 13 14 15 16 17
my ($r, $b);
my ($memSwpd, $memFree,$memBuff,$memCache);
my ($swapSi, $swapSo);
my ($ioBi, $ioBo);
my ($systemIn, $systemCs);
my ($cpuUs, $cpuSy, $cpuId, $cpuWa, $cpuSt );

foreach my $line (@vmstat)
{
  #\s+(\d+)\s+(\d+)\s+(\d+)\s+(\d+)\s+(\d+)\s+(\d+)\s+(\d+)\s+(\d+)\s+(\d+)\s+(\d+)\s+(\d+)\s+(\d+)\s+(\d+)\s+(\d+)\s+(\d+)\s+(\d+)\s+(\d+)
  # 0  1   9472 3693408 364168 5125456    0    0     0   812  905 3794  5  2 93  0  0
  if( $line =~ /\s+(\d+)\s+(\d+)\s+(\d+)\s+(\d+)\s+(\d+)\s+(\d+)\s+(\d+)\s+(\d+)\s+(\d+)\s+(\d+)\s+(\d+)\s+(\d+)\s+(\d+)\s+(\d+)\s+(\d+)\s+(\d+)\s+(\d+)/)
  {
    $cpuUs = $13;
    $cpuSy = $14;
    $cpuId = $15;
    # ,$memFree, $memShared,$memCache,$memAvail) =
    # print "Memtotal: <$memTotal>\n";
    # print "MemUsed: <$memUsed>\n";
  }
  print "<<$line>>\n";

}


print "cpuUs: <$cpuUs> \n";
print "cpuSy: <$cpuSy> \n";
print "cpuId: <$cpuId> \n";

my $cpuUsage = $cpuUs + $cpuSy;
my $cpuIdelUsage = 100- $cpuId;

print "cpuUsage: <$cpuUsage> \n";


print "cpuIdelUsage: <$cpuIdelUsage> \n";
