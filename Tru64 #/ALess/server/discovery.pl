#!/usr/bin/perl -w


my $xml_doc ="";
my $pMemory ="N/A";
my $release ="N/A";
my $osversion ="N/A";
my $kernel ="N/A";
my $hostname ="N/A";


&disc_platform();
&disc_cpu();
&disc_swap();

$xml_doc .= "  <TRU64_FILESYSTEMFOLDER INST_NAME=\"FileSystem\">\n";
&disc_pDisk();
&disc_logical();
$xml_doc .= "	</TRU64_FILESYSTEMFOLDER>\n";

&disc_netcard($xml_doc);
$xml_doc .= "		</TRU64_MACHINEFOLDER>\n";




print "+++$xml_doc+++";








sub disc_platform {


	my @sizerV = `sizer -v`;
	
	for(@sizerV){
		if(/(.*?);.*/){
			$osversion = $1;
		}
	}

	$release = `uname -r`;
	$release =~ s/[\r\n]//g;
	

	$kernel = `uname -v`;
	$kernel =~ s/[\r\n]//g;
	
	$hostname = `uname -n`;
	
	$xml_doc .="		<TRU64_MACHINEFOLDER INST_NAME=\"TRU64:$hostname\" DETAIL1=\"$osversion\" DETAIL2=\"$release\" DETAIL3=\"$kernel\" >\n";

}

sub disc_cpu{
my %cpuinfo ;
	my @cpuResult = `psrinfo -v`;
	my $thiscpu = "";
	for(@cpuResult)
	{
		if(/.*?Status of processor (\d) .*/)
		{
			$thiscpu = "cpu$1";
			$cpuinfo{ $thiscpu }++;	
			$cpuinfo->{ $thiscpu }{"manufacture"} = "N/A";
			$cpuinfo->{ $thiscpu }{"type"} = "N/A";
	  		$cpuinfo->{ $thiscpu }{"speed"} = "N/A";
			$cpuinfo->{ $thiscpu }{"cache"} = "N/A";
		}
	
		if(/.*?The (\S+) (.*?) processor operates at (.*?),/)
		{
			$cpuinfo->{ $thiscpu }{"manufacture"} = $1;
			$cpuinfo->{ $thiscpu }{"type"} = $2;
			$cpuinfo->{ $thiscpu }{"speed"} = $3; 
		}
		if(/.*? cache size of (.*?),/)
		{
			$cpuinfo->{ $thiscpu }{"cache"} = $1;
		}
	}
	
	$xml_doc .= "	<TRU64_CPUFOLDER INST_NAME=\"CPU\">\n";
	for my  $key (sort keys %cpuinfo)
	{
			$xml_doc .= "		<TRU64_CPUOBJ INST_NAME=\"$key\" DETAIL1=\"$cpuinfo->{ $key }{'manufacture'}\" DETAIL2=\"$cpuinfo->{ $key }{'type'}\" DETAIL3=\"$cpuinfo->{ $key }{'speed'}\" DETAIL4=\"$cpuinfo->{ $key }{'cache'}\" /> \n";
	
	}
	$xml_doc .= "	</TRU64_CPUFOLDER>\n";

}

sub disc_swap{
	
	if($kernel > 1229)
	{
			my @platform = `hwmgr -get attribute -category platform`;
		for(@platform)
		{
			if(/.*?memory_size_MB = (.*)/)
			{
				$pMemory = $1;
			}
		}
	}
	else
	{
		#need to fix bug no data
		my @dmesg = `cat /var/adm/messages | grep '$hostname .* physical memory'`;
		for(@dmesg)
		{
				if(/.*?physical memory = (.*?) megabytes./)
				{
					$pMemory = $1;
				}
		}

	}
	
	$xml_doc .= "	<TRU64_MEMORYFOLDER INST_NAME=\"Memory\">\n";
	$xml_doc .= " 	<TRU64_PHYSICALMEMORYOBJ INST_NAME=\"Physical Memory\" DETAIL1=\"$pMemory\" />\n";


	my %swapinfo;
	@swapResult = `swapon -s`;
	my $thisswap = 0;
	
	for(@swapResult)
	{
		if(/Swap partition (.*?):/)
		{
			$thisswap++;
			$swapinfo{ $thisswap }++; 
			$swapinfo->{ $thisswap }{"partition"} = $1;
			$swapinfo->{ $thisswap }{"pages"} = "N/A";
			$swapinfo->{ $thisswap }{"size"} = "N/A"; 	
		}
		if(/\s+Allocated.*?(\d+) pages \((.*?)\)/)
		{
			$swapinfo->{ $thisswap }{"pages"} = $1;
			$swapinfo->{ $thisswap }{"size"} = $2;
			
		}
	}
	
	$xml_doc .= " 	<TRU64_SWAPFOLDER INST_NAME=\"Swap\" >\n";

	for my $key (sort keys %swapinfo)
	{
		$xml_doc .= " 	<TRU64_SWAPOBJ INST_NAME=\"$swapinfo->{ $key }{'partition'}\" DETAIL1=\"$swapinfo->{ $key }{'size'}\" DETAIL2=\"$swapinfo->{ $key }{'pages'}\" />\n";
	}
	$xml_doc .= "		</TRU64_SWAPFOLDER>\n";
	$xml_doc .= "	</TRU64_MEMORYFOLDER>\n";
}


sub disc_logical{
	my %dfinfo;
	@dfResult = `df -k`;

		$xml_doc .= " 	<TRU64_LOGICALDISKFOLDER INST_NAME=\"LogicalDisk\" >\n";
		
	for(@dfResult)
	{
		if(! (/.*Filesystem.*?/ || /.*proc.*/))
		{
			my @thisDisk = split(/\s+/,$_);
			
			$xml_doc .= "		<TRU64_LOGICALDISKOBJ INST_NAME=\"$thisDisk[5]\" DETAIL1=\"$thisDisk[0]\" DETAIL2=\"$thisDisk[1]\" />\n";
		}

	}
	$xml_doc .= "		</TRU64_LOGICALDISKFOLDER>\n";

}

sub disc_pDisk{
	
		$xml_doc .= " 	<TRU64_PHYSICALDISKFOLDER INST_NAME=\"Physical Disk\" >\n";
	my $thisname = "";
	my %pDisk;
	my %pDiskinfo;
	if($kernel > 1229)
	{
		my @hwmgrDisk = `hwmgr -get attribute -category disk -a dev_base_name`;
		for(@hwmgrDisk)
		{
			if(/.*?dev_base_name = (\S+)/){
				if(!($1 =~ /.*cdrom.*/ || $1 =~ /.*floppy.*/))
				{
						$pDisk{ $1 }++;
				}
			}
		}
	

	}
	else
	{
				my @volprint = `volprint -dl`;
		
		for (@volprint)
		{
				if(/Disk:\s+(\S+)/)
				{
					$pDisk{ $1 }++;
				}
			
		}
	}
	for my $key (sort keys %pDisk)
	{
		@pdiskResult = `disklabel -p $key`;
	
		for(@pdiskResult)
		{
			if(/# (\/.*?):/)
			{
				$thisname = $1;
				
				$pDiskinfo{ $thisname }++;
				$pDiskinfo->{ $thisname }{'disk'} = "N/A";
				$pDiskinfo->{ $thisname }{'cylinders'} = "N/A";
				$pDiskinfo->{ $thisname }{'size'} = "N/A";			 
				
			}
		
			if(/disk: (\S+)/)
			{
					$pDiskinfo->{ $thisname }{'disk'} = $1;
					
			}
			if(/cylinders: (\S+)/){
					$pDiskinfo->{ $thisname }{'cylinders'} = $1;
			}
			if(/sectors\/unit: (\S+)/){
					$pDiskinfo->{ $thisname }{'size'} = $1;
			}
		}
	}

	for my $key (sort keys %pDiskinfo)
	{
		$xml_doc .= " 	<TRU64_PHYSICALDISKOBJ INST_NAME=\"$key\" DETAIL1=\"$pDiskinfo->{ $key }{'disk'}\" DETAIL2=\"$pDiskinfo->{ $key }{'size'}\" DETAIL3=\"$pDiskinfo->{ $key }{'cylinders'}\"/>\n";
	}

	$xml_doc .= "		</TRU64_PHYSICALDISKFOLDER>\n";

}

sub disc_netcard{
my %cardlist;

	my @cardname=`netstat -i`;
	for (@cardname){
		
		if(/.*?\s+\S+:\S+:.*/)
		{
				$_ =~ s/(?:^\s+|\s+$|\*)//; #trim
				@thisvalue = split(/\s+/,$_);
		
			  $cardlist{ $thisvalue[0] }++;
	        $cardlist->{ $thisvalue[0] }{"driver"} = "N/A";
	        $cardlist->{ $thisvalue[0] }{"chip"} = "N/A";
	        $cardlist->{ $thisvalue[0] }{"mac"} = $thisvalue[3];
	        $cardlist->{ $thisvalue[0] }{"bandwidth"} = "N/A";
	        $cardlist->{ $thisvalue[0] }{"bandunit"} = "N/A";
	        $cardlist->{ $thisvalue[0] }{"ip"} = "N/A";
	        $cardlist->{ $thisvalue[0] }{"mask"} = "N/A";
	
		}
	}
	if($kernel > 1229)
	{
		
		my @networkResult = `hwmgr -get attribute -category network`;
		my $thisname = "";
		for(@networkResult){
			if(/\s+name = (.*)/)
			{
			$thisname = $1;
		
			}
		
			if(/.*?model = (.*)/){
				$cardlist->{ $thisname }{"chip"} = $1;
			}
			if(/.*?media_speed = (\d+)/){
				$cardlist->{ $thisname }{"bandwidth"} = $1;
			}
		}
		
	}
	else
	{
		for my $key (sort keys %cardlist ) {
			
			my @cardResult = `cat /var/adm/messages |grep $key:`; 
			for(@cardResult)
				{
					
			               # if(/.*?vmunix: .*?: (.*?) Ethernet Interface/)
			               # {
			               #         $cardlist->{ $key }{"name"} = $1;
			               # }
			                if(/.*?vmunix: .*?: Driver Rev = (.*?), Chip Rev = (.*?), hardware address: (.*)/)
			                {
			                	
			                        $cardlist->{ $key }{"driver"} = $1;
			                        $cardlist->{ $key }{"chip"} = $2;
			                        #$cardlist->{ $key }{"mac"} = $3;
			                }
			 		#if(/.*?vmunix:.*?: (.*?) Ethernet Interface, hardware address: (.*)/){
						#$cardlist->{ $key }{"name"} = $1;
						#$cardlist->{ $key }{"mac"} = $2;
					#}
					if(/.*?Link up.*?(\d+) (\S+), (.*) duplex.*/)
					{
						$cardlist->{ $key }{"bandwidth"} = $1;
						$cardlist->{ $key }{"bandunit"} = $2;
					} 
			
				}
		}
	}
	for my $key (sort keys %cardlist ) {
		
		my @cardConfig = `ifconfig $key`;
		for(@cardConfig){
		if(/.*?inet (.*?) netmask (.*?) broadcast.*/)
		{ 
			$cardlist->{ $key }{"ip"} = $1;
			$cardlist->{ $key }{"mask"} = $2;
		}
		}
	}

$xml_doc .= "	<TRU64_NETWORKFOLDER INST_NAME=\"Network\" >\n";
$xml_doc .= "	   <TRU64_INTERFACEFOLDER INST_NAME=\"Interface\" >\n";
for my $key(sort keys %cardlist)
{
	$xml_doc .= "	   <TRU64_INTERFACEOBJ INST_NAME=\"$key\" DETAIL1=\"Ethernet\" DETAIL2=\"$cardlist->{ $key }{'ip'}\" DETAIL3=\"$cardlist->{ $key }{'mask'}\" DETAIL4=\"$cardlist->{ $key }{'mac'}\" DETAIL5=\"$cardlist->{ $key }{'chip'}\" DETAIL6=\"$cardlist->{ $key }{'bandwidth'}\"  />\n";   
}
$xml_doc .= "	   </TRU64_INTERFACEFOLDER>\n";
$xml_doc .= "	</TRU64_NETWORKFOLDER>\n";
}
