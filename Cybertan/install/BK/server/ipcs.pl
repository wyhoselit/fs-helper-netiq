#!/usr/bin/perl -w

my @ipcsresult=`ipcs`;

my $numQueue =0;
my $detail ="";
for (@ipcsresult)
{
 if(/T.*/ && $detail eq ""){
 	$detail = "$_";	
 }
 if(/q.*/ && !/.*?system.*?/){
 	$numQueue ++;
 	$detail .= "$_";
 }

}

print "+++\n$numQueue\n+++\n$detail\n+++\n"