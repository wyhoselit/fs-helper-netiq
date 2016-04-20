#!/usr/bin/perl -w

my @topresult = `top -d 1 -n 1`;

my ($usage, $all, $realUtil, $vusage,$vall,$vUtil);
my %meture;

$meture->{T} = 1024*1024;
$meture->{G} = 1024;
$meture->{M} = 1;
$meture->{K} = 1/1024;
$meture->{B} = 1/(1024*1024);

for (@topresult){

#Memory: Real: 24M/4015M act/tot  Virtual: 8191M use/tot  Free: 3794M

	if(/Memory:\s+\S+\s+(?:(\d+)(\w)\/(\d+)(\w)|(\d+)(\w)).*?Virtual:\s+(?:(\d+)(\w)\/(\d+)(\w)|(\d+)(\w)).*?Free: (\d+)(\w).*?/)
	{
		if($1){
			$usage = $1* $meture->{$2};
			$all = $3* $meture->{$4};
			$realUtil = 100*$usage/$all;
		}
		else
		{
			$usage = 0;
			$all = $5* $meture->{$6};
			$realUtil =0;
		}

		if($7){
			$vusage = $7 * $meture->{$8};
			$vall = $9 * $meture->{$10};
			$vUtil = 100* $vusage/$vall;
		}else
		{
			$vusage = 0;
			$vall = $11 * $meture->{$12};
			$vUtil = 0;
			
		}
                my $free = $13 * $meture->{$14};
		printf "+++\n%.2f+++$usage+++$all+++%.2f+++$vusage+++$vall+++$free\n+++\n$_\n+++\n",$realUtil,$vUtil;
	exit;
	}
}
