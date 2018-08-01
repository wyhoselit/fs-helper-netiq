#!/usr/bin/perl
use strict;
use warnings;

# my $uptime = `uptime`;
# Will capture the stdout of the program cmd and discard stderr.
# https://stackoverflow.com/questions/2461472/how-can-i-run-an-external-command-and-capture-its-output-in-perl

# https://www.perlmonks.org/bare/?node_id=191019
my ($uptimeTime, $uptimeUptime, $uptimeUsers, $uptimeLoad1m, $uptimeLoad5m, $uptimeload15m);
#\s+(\S+)\s+\S+\s+(.*?),\s+(\d+)\s+\S+,\s+.*?:\s+(\S+),\s+(\S+),\s+(\S+)
# 11:46:14 up  2:54,  1 user,  load average: 0.88, 1.03, 1.36
# 11:46:14 up  78 days,  1 user,  load average: 0.88, 1.03, 1.36
my @uptime = qx(uptime) =~ /\s+(\S+)\s+\S+\s+(.*?),\s+(\d+)\s+\S+,\s+.*?:\s+(\S+),\s+(\S+),\s+(\S+)/;
print "uptime: <<@uptime>>\n";
  $uptimeTime = $1;
  $uptimeUptime = $2;
  $uptimeUsers = $3;
  $uptimeLoad1m = $4;
  $uptimeLoad5m = $5;
  $uptimeload15m = $6;

  # print %uptime ."\n";

  print "Time: <$uptimeTime>\n";
  print "Uptime: <$uptimeUptime>\n";
  print "Users: <$uptimeUsers>\n";
  print "Load 1m: <$uptimeLoad1m>\n";
  print "Load 5m: <$uptimeLoad5m>\n";
  print "Load 15m: <$uptimeload15m>\n";
