#!/usr/bin/perl

use LWP::UserAgent;
my $ua = LWP::UserAgent->new;
$ua->timeout($ARGV[1]);
my $rc = 1;
my $url = $ARGV[0];
my $res = $ua->get($url);
print STDOUT $res->code;

print "Hello";

print `ps`;

