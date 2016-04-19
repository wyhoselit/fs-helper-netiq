<PROLOGUE>
<![CDATA[

]]>
</PROLOGUE>


<KSID>
  <Type>Regular</Type>
  <Name>UNIX_CPUIdleV1</Name>
  <Desc>Monitors CPU utilization and queue length.</Desc>
  <Version>
    <AppManID>6.0</AppManID>
    <KSVerID>1.4</KSVerID>
  </Version>
  <NeedPWD>0</NeedPWD>
  <AdminOnly>0</AdminOnly>
  <UnixOnly>1</UnixOnly>
  <DataSrcID>0</DataSrcID>
  <Platform>-1</Platform>
  <OptionExplicit>0</OptionExplicit>
</KSID>

<ObjType fullpath="0" dropfolderlist="0" styleversion="3">
  <Type name="UNIX_CPUFolder"></Type>
</ObjType>

<Schedule>
  <Default type="interval" runmode="sched">
    <Interval>
      <Hour>0</Hour>
      <Minute>5</Minute>
      <Second>0</Second>
    </Interval>
  </Default>
  <Allowed>
    <RunOnce>1</RunOnce>
    <IntervalIter>1</IntervalIter>
    <Daily>1</Daily>
    <Weekly>1</Weekly>
    <Monthly>1</Monthly>
  </Allowed>
</Schedule>

<DataSrc></DataSrc>

<Parameter>
  <Desc>supported on:  [ALL UNIX PLATFORMS with top]
Monitors CPU utilization. If CPU usage exceed the thresholds, CPU is overloaded. </Desc>
  <Param name="$Do_event">
    <Desc>Event if CPU usage and queue are over thresholds? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$Do_data">
    <Desc>Collect data? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$Do_overall">
    <Desc>Monitor overall CPU load? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN()</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$Th_util">
    <Desc>Maximum CPU usage (%) threshold</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>100</Max>
    <Value>90</Value>
    <Unit> %</Unit>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$Th_qlen">
    <Desc>Maximum number of processes in the queue threshold</Desc>
    <Delim></Delim>
    <Type>Integer</Type>
    <Min>-1</Min>
    <Max>999</Max>
    <Value>2</Value>
    <Unit> #</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent></Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="$Severity">
    <Desc>Event severity level</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>5</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$Akpid">
    <Desc>Action taken</Desc>
    <Value>AKP_NULL</Value>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
</Parameter>

<ActionDef></ActionDef>

<AdvanceConfig>
  <EventOp>
    <SupprTime uselast="1">1200</SupprTime>
    <OccurCnt nCount="1" nInterval="1">0</OccurCnt>
  </EventOp>
  <DataOp>
    <CollectIter>1</CollectIter>
    <CollectUponEvt pauseonevtstop="0">0</CollectUponEvt>
    <CollectDetail>1</CollectDetail>
    <NoArchiveDetail>0</NoArchiveDetail>
    <ReportArchive>0</ReportArchive>
  </DataOp>
</AdvanceConfig>

<ScriptDef>
  <Script language="perl">
<![CDATA[### Copyright (c) 1995 - 2004 NetIQ Corp. All rights reserved.
###
### Filename:  UNIX_CpuLoaded.qml
### Branch:    6.0
### $Revision: #2 $
###
### UNIX_CpuLoaded
###



#begin main
use NetIQ::Nqext;
use strict;
our $Sev_fail = 10;

# Debug function
our ($debug);
$debug = 0;
sub printd {
    if ($debug) {
        open(DEBUG, ">>/tmp/cpuloaded_debug");
        print "@_";
        print DEBUG "@_";
        close(DEBUG);  
    }
}


# $UNIX_CPUObj must be in "0,1,..." format!
our ($resmsg); #@cpu_list$i,
our $instForPrint; # used to print "Overal CPU rather than the instance name _Total
our ($ret, $sysname, $nodename, $release, $version, $machine);  

#@cpu_list = split(/,/, $UNIX_CPUObj);

$ret = NetIQ::Nqext::Uname ($sysname, $nodename, $release, $version, $machine);

#if (($UNIX_CPUFolder eq "") || ($Do_overall eq "n")) {
#	foreach $i (@cpu_list) {
#		$resmsg = "UNIX_CPUObj = $i";
#		$instForPrint = "CPU# $i";
#		&cpu_check($i, $resmsg);
#	}
#} else {
	$resmsg = "UNIX_CPUFolder = $UNIX_CPUFolder";
	$instForPrint = "Overall CPU";
	&cpu_check("_Total", $resmsg);
#}

#end of main

sub cpu_check
{
	my($inst, $resmsg) = @_;
	my($cpu_util,$cpu_qlen);
	my($detail_msg);
	my($detail);
#[root@redhat61 ~]# top -bi -n 2
#top - 16:48:24 up 15:58,  1 user,  load average: 0.00, 0.00, 0.00
#Tasks: 189 total,   1 running, 188 sleeping,   0 stopped,   0 zombie
#Cpu(s):  5.0%us,  0.1%sy,  0.0%ni, 94.8%id,  0.0%wa,  0.0%hi,  0.0%si,  0.0%st
#Mem:   1014160k total,   464656k used,   549504k free,    88216k buffers
#Swap:  2047992k total,        0k used,  2047992k free,   158800k cached
	$cpu_util = -1;
	$cpu_qlen = -1;
	
	$cpu_qlen = ` vmstat|tail -1|cut -d" " -f2`;
	my @result = ` top -bi -n2 | awk '/^top/{i++}i==2'`;
#-- Cpu(s):  0.1%us,  0.1%sy,  0.0%ni, 99.8%id,  0.0%wa,  0.0%hi,  0.0%si,  0.0%st
printd(`top -bi -n2 | awk '/^top/{i++}i==2'`);
printd(`vmstat`);


$detail = "================================================\n"
		.join("",@result)
		."================================================\n";

for(@result){

	if( /Cpu.*:\s*(\S+)%us,\s*(\S+)%sy,\s*(\S+)%ni,\s*(\S+)%id,\s*(\S+)%wa,\s*(\S+)%hi,\s*(\S+)%si,\s*(\S+)%st$/)
	{
	
		$detail .=  "user cpu time: ".$1."%\n";
		$detail .= "system cpu time: ". $2."%\n";
		$detail .= "user nice cpu time: ". $3."%\n";
		$detail .=  "idle cpu time: ". $4."%\n";
		
		$detail .=  "io wait cpu time: ". $5 ."%\n";
		$detail .=  "hardware irq: ". $6 ."%\n";
		$detail .=  "software irq: ". $7 ."%\n";
		$detail .=  "steal time: ". $8 ."%\n";
		
		$cpu_util = 100 - $4;
	
		last if $_ = ~/Cpu.*/;
	} 


}
	


	if ($cpu_util <= -1) 
	{
		$detail_msg = "cpu value problem \n";
		$detail_msg .= $detail;
		NetIQ::Nqext::CreateEvent($Severity, "CPU Data with problem", "AKP_NULL", $resmsg, $cpu_util, $detail_msg, "", 0, 0);
	}
	else 
	{
	
		if (($cpu_util > $Th_util) && ($cpu_qlen > $Th_qlen) && ($Do_event eq "y")) 
		{
			if ($Th_qlen!=-1){
              $detail_msg = "$instForPrint utilization% is: " . sprintf("%.2f", $cpu_util) . "; > TH = $Th_util\nand run queue length is " . sprintf("%d", $cpu_qlen) . "; > TH = $Th_qlen\n\n";
          }else{
              $detail_msg = "$instForPrint utilization% is: " . sprintf("%.2f", $cpu_util) . "; > TH = $Th_util\n\n";
          }
          
			$detail_msg .= $detail;
			NetIQ::Nqext::CreateEvent($Severity, "$instForPrint overloaded", $Akpid, $resmsg, $cpu_util, $detail_msg, "", 0, 0);
		}
		if ($Do_data eq "y") 
		{
			$detail_msg = "$instForPrint utilization% is: " . sprintf("%.2f", $cpu_util) ."\n\n";
			#$detail_msg .= $detail;
			
			NetIQ::Nqext::CreateData("CpuUtilization/#$inst", "CPU Utilization (Non-Idle) - $instForPrint^^%", $inst, $resmsg, $cpu_util, $detail_msg, 0);

		   	$detail_msg = "$instForPrint run queue length = " . sprintf("%.2f", $cpu_qlen);
	      	NetIQ::Nqext::CreateData("CpuQueueLength/#$inst", "Queue length - $instForPrint", $inst, $resmsg, $cpu_qlen, $detail_msg, 0);


		}
	}	
}

sub ReportCommandError
{
    my $cmd = shift;
    my $lines = shift;

    NetIQ::Nqext::CreateEvent ($Sev_fail, 
                "The command $cmd failed.  You may be out of virtual memory.",
                "AKP_NULL", $resmsg, 0, "The returned text:\n$lines", "", 0, 0);
}



]]>
</Script>
</ScriptDef>

