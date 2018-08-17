<PROLOGUE>
<![CDATA[

]]>
</PROLOGUE>


<KSID>
  <Type>Regular</Type>
  <Name>UNIX_Syslog</Name>
  <Desc>Monitors CPU load using vmstat command</Desc>
  <Version>
    <AppManID>9.18.0817.005</AppManID>
    <KSVerID>1.1</KSVerID>
  </Version>
  <NeedPWD>0</NeedPWD>
  <AdminOnly>0</AdminOnly>
  <UnixOnly>1</UnixOnly>
  <DataSrcID>0</DataSrcID>
  <Platform>-1</Platform>
  <OptionExplicit>0</OptionExplicit>
</KSID>

<ObjType fullpath="0" dropfolderlist="0" styleversion="3">
  <Type name="UNIX_MachineFolder"></Type>
  <Type name="UNIX_UnixOS"></Type>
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
  <Desc>Monitors CPU load using vmstat command</Desc>
  <Param name="$EventSettings">
    <Desc>Event Settings</Desc>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$Do_event">
    <Desc>Raise event if load Average greater than threshold?</Desc>
    <Value>y</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX(Yes,y,n)</I_Type>
    <Parent>$EventSettings</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$Severity">
    <Desc>Event severity level</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>8</Value>
    <Unit>Severity</Unit>
    <ReqInput>1</ReqInput>
    <Parent>$EventSettings</Parent>
    <Folder>0</Folder>
    <NoQuote>1</NoQuote>
  </Param>
  <Param name="$PRM_cpuUsage">
    <Desc>Cpu Load % threshold</Desc>
    <Delim></Delim>
    <Range></Range>
    <Unit></Unit>
    <Value>80</Value>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent>$EventSettings</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="$Int_Fail_Sev">
    <Desc>Event severity for internal failure</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>5</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <Parent>$EventSettings</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$Do_data">
    <Desc>Collect data?</Desc>
    <Value>n</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX(Yes,y,n)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$debug">
    <Desc>Enable debugging?</Desc>
    <Value>n</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX(Yes,y,n)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$Akpid">
    <Desc>Actions taken</Desc>
    <Value>AKP_NULL</Value>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
</Parameter>

<ActionDef></ActionDef>

<AdvanceConfig></AdvanceConfig>

<ScriptDef>
  <Script language="perl">
<![CDATA[
### Please do not remove the following comments.
### Version string added by setQMLVersion.exe during build process.
### Copyright (c) 2017 NetIQ Corporation. All rights reserved.
### VERSION: 9.18.0817.005
### Copyright (c) 1995 - 2010 NetIQ Corp. All rights reserved.
###
### Filename:  PICRD_UNIX_CpuUsage_vmstat.qml
### Branch:    main
### $Revision: #5 $
###
### Modify by slowhand @2018/08
###
###
use strict;
use NetIQ::Nqext;
use NetIQ::Syslog;
our $useNQACUtil = 1;
eval 'require "NetIQ/NQACUtil.pm"';
if($@) {
  $useNQACUtil = 0;
} #if($@) {
printd ("useNQACUtil = $useNQACUtil\n");

my $resmsg = "UNIX_MachineFolder = $UNIX_MachineFolder";

# Debugging
my $jobID = NetIQ::Nqext::GetJobID();
my $traceFile = "$ENV{NQMAGT_HOME}/log/PICRD_UNIX_CpuUsage_vmstat$jobID";

sub printd {
	if ($debug eq 'y') {
	  open(DEBUG, ">>$traceFile");
	  print DEBUG "@_";
	  close(DEBUG);
	  NetIQ::Nqext::CreateEvent(40, "debug: @_",
                          $Akpid, $resmsg, 0,
                          "@_",
                          "",0,0);
                                 
	}#if ($debug eq 'y') {
}#sub printd {

### beginning of execution
my $agentmsg;
my ($ret, $sysname, $nodename, $release, $version, $machine);  
$ret = NetIQ::Nqext::Uname ($sysname, $nodename, $release, $version, $machine);
unless (($sysname eq 'SunOS') || ($sysname eq 'Linux') || ($sysname eq 'HP-UX') || ($sysname eq 'AIX')){
NetIQ::Nqext::CreateEvent($Int_Fail_Sev, "$sysname is not supported",
                          $Akpid, $resmsg, 0,
                          "The OS, $sysname, does not support this KS.",
                          "",0,0);
goto KS_CLEANUP;
}#unless (($sysname eq 'SunOS')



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
my ($detail_msg);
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
  }#if( $line =~ /\s+(\d+)\s
  $detail_msg .= "<<$line>>\n";
}#foreach my $line


unless(defined $cpuUs && defined $cpuSy )
{

	NetIQ::Nqext::CreateEvent($Int_Fail_Sev, "Cannot get CPU data",
	                          $Akpid, $resmsg, 0,
	                          "The OS, $sysname, does not support this KS.\nPlease connect Foreshow with these message, thanks.\n$detail_msg",
	                          "",0,0);
	goto KS_CLEANUP;
}#unless(defined $cpuUs

printd "cpuUs: <$cpuUs> \n";
printd "cpuSy: <$cpuSy> \n";
printd "cpuId: <$cpuId> \n";



my $cpuUsage = $cpuUs + $cpuSy;
my $cpuIdelUsage = 100- $cpuId;

printd "cpuUsage: <$cpuUsage> \n";
printd "cpuIdelUsage: <$cpuIdelUsage> \n";


 if ($Do_event eq "y")
  {
     if($cpuUsage > $PRM_cpuUsage  && $Severity > 0 )
     {
     
     	NetIQ::Nqext::CreateEvent($Severity, "Cpu load > thresold($PRM_cpuUsage%)",
                          $Akpid, $resmsg, 0,
                          "CPU load: $cpuUsage % > $PRM_cpuUsage % \n\n$detail_msg",
                          "",0,0);
     } #if($cpuUsage > $PRM_cpuUsage
  } #if ($Do_event eq "y")


  if ($Do_data eq "y") {
	my $dynamicLegend = "";
	if($useNQACUtil == 1)
	{
	  eval {
	    my $ref_dynamicLegend = NetIQ::NQACUtil::NQDynamicLegend->new();
	    $ref_dynamicLegend->Initialize("UNIX vmstat cpuUsage",
	                                   "",
	                                   "PICRD_UNIX_CpuUsage_vmstat",
	                                   "UNIX",
	                                   $resmsg,
	                                   "%",
	                                   "",
	                                   "");
	    $dynamicLegend = $ref_dynamicLegend->AsXML();
	    printd ("dynamicLegend $dynamicLegend\n");
	  }; #eval {
  	}#if($useNQACUtil == 1)
  	NetIQ::Nqext::CreateData("FSRD_vmstat_cpuUsage", "CPU Usage^^%", $dynamicLegend, $resmsg, $cpuUsage, $detail_msg, 0);
	
	$dynamicLegend = "";
	if($useNQACUtil == 1)
	{
	  eval {
	    my $ref_dynamicLegend = NetIQ::NQACUtil::NQDynamicLegend->new();
	    $ref_dynamicLegend->Initialize("UNIX vmstat cpuUs",
	                                   "",
	                                   "PICRD_UNIX_CpuUsage_vmstat",
	                                   "UNIX",
	                                   $resmsg,
	                                   "%",
	                                   "",
	                                   "");
	    $dynamicLegend = $ref_dynamicLegend->AsXML();
	    printd ("dynamicLegend $dynamicLegend\n");
	  }; #eval {
  	}#if($useNQACUtil == 1)
  	NetIQ::Nqext::CreateData("FS_UNIX_vmstat_cpuUs", "User CPU Usage^^%", $dynamicLegend, $resmsg, $cpuUs, $detail_msg, 0);
	
	$dynamicLegend = "";
	if($useNQACUtil == 1)
	{
	  eval {
	    my $ref_dynamicLegend = NetIQ::NQACUtil::NQDynamicLegend->new();
	    $ref_dynamicLegend->Initialize("UNIX vmstat cpuSy",
	                                   "",
	                                   "PICRD_UNIX_CpuUsage_vmstat",
	                                   "UNIX",
	                                   $resmsg,
	                                   "%",
	                                   "",
	                                   "");
	    $dynamicLegend = $ref_dynamicLegend->AsXML();
	    printd ("dynamicLegend $dynamicLegend\n");
	  }; #eval {
  	}#if($useNQACUtil == 1)
  	NetIQ::Nqext::CreateData("FS_UNIX_vmstat_cpuSy", "System CPU Usage^^%", $dynamicLegend, $resmsg, $cpuSy, $detail_msg, 0);
	
  }#if ($Do_data eq "y") {
  
  
KS_CLEANUP:
printd("KS_CLEANUP STOP");]]>
</Script>
</ScriptDef>

