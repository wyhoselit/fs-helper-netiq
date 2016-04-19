#!/usr/bin/perl -w

my ($uptime, $days, $hours, $minutes, $total);
my ($iter, $iterlength);


$uptime = `uptime`;
$days = 0;  $hours = 0;  $minutes = 0;



if ($uptime =~ /(\d+):(\d+),/) {
  $hours = $1;
  $minutes = $2;
}
if ($uptime =~ /(\d+) d/) {
  $days = $1;
}
if ($uptime =~ /(\d+) h/) {
  $hours = $1;
}
if ($uptime =~ /(\d+) m/) {
  $minutes = $1;
}

$total = $days*24 + $hours + $minutes/60;

print "\n+++$total+++\n";





