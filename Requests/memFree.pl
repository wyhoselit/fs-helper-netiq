#!/usr/bin/perl
use strict;
use warnings;

my @free = `free`;
# The chomp deletes the newlines in the array elements.
chomp @free;
# Hash Variables

my %Buffer;
my %Swap;
my ($memTotal, $memUsed,$memFree, $memShared,$memCache,$memAvail);
my ($bufferTotal, $bufferUsed, $bufferFree);
my ($swapTotal, $swapUsed, $swapFree);
foreach my $line (@free)
{
  print "<<$line>>\n";
  # <<Mem:       16304604     6816000     1164652     1625232     8323952     7815724>>
  if( $line =~ /Mem:\s+(\d+)\s+(\d+)\s+(\d+)\s+(\d+)\s+(\d+)\s+(\d+)/)
  {
    $memTotal =$1;
    $memUsed = $2;
    # ,$memFree, $memShared,$memCache,$memAvail) =
    # print "Memtotal: <$memTotal>\n";
    # print "MemUsed: <$memUsed>\n";
  }
  if( $line =~ /-.+ buffers.Cache:\s+(\d+)\s+(\d+)\s+(\d+)/)
  {
    $bufferTotal  = $1;
    $bufferUsed = $2;
    # print "Buffertotal: <$bufferTotal>\n";
    # print "BufferUsed: <$bufferUsed>\n";
  }
  if( $line =~ /Swap:\s+(\d+)\s+(\d+)\s+(\d+)/)
  {
    $swapTotal = $1;
    $swapUsed = $2;
    # print "Swaptotal: <$swapTotal>\n";
    # print "SwapUsed: <$swapUsed>\n";
  }
}

# print "Mem: ". join( ", ", %Mem)."\n";
# print "Buffer:" .join( ", ", %Buffer)."\n";
# print "Swap:" .join( ", ", %Swap)."\n";
print "Memtotal: <$memTotal>\n";
print "MemUsed: <$memUsed>\n";
if($bufferTotal) {
  print "Buffertotal: <$bufferTotal>\n";
  print "BufferUsed: <$bufferUsed>\n";
  $memUsed = $bufferUsed;
}
print "Swaptotal: <$swapTotal>\n";
print "SwapUsed: <$swapUsed>\n";

my $memOverload = $memUsed / $memTotal *100;
print "memOverload: $memOverload%\n";



#
# if(exists @Buffer{Used}){
#
  # print "Buffer Used: " . $Buffer{'Used'} ."\n";
# }
# else
# {
#   print "No Buffer Used: " ."\n";
# }
