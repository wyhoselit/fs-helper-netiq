#!/usr/bin/perl -w

my @topresult = `top -d 1 -n 1`;

my ($usage, $all, $realUtil, $vusage,$vall,$vUtil);

for (@topresult){

#Memory: Real: 24M/4015M act/tot  Virtual: 8191M use/tot  Free: 3794M

	if(/Memory:\s+\S+\s+(?:(\d+)\w\/(\d+)\w|(\d+)\w).*?Virtual:\s+(?:(\d+)\w\/(\d+)\w|(\d+)\w).*?Free: (\d+).*?/)
	{
		if($1){
			$usage = $1;
			$all = $2;
			$realUtil = 100*$1/$2;
		}
		else
		{
			$usage = 0;
			$all = $3;
			$realUtil =0;
		}

		if($4){
			$vusage = $4;
			$vall = $5;
			$vUtil = 100* $4/$5;
		}else
		{
			$vusage = 0;
			$vall = $6;
			$vUtil = 0;
			
		}

		printf "+++\n%.2f+++$usage+++$all+++%.2f+++$vusage+++$vall+++$7\n+++\n$_\n+++\n",$realUtil,$vUtil;
	exit;
	}
}
