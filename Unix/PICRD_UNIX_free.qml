<PROLOGUE>
<![CDATA[

]]>
</PROLOGUE>


<KSID>
  <Type>Regular</Type>
  <Name>UNIX_Syslog</Name>
  <Desc>Monitors Memory Overload using free command</Desc>
  <Version>
    <AppManID>9.18.0817.016</AppManID>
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
  <Desc>Monitors Memory Overload using free command</Desc>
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
  <Param name="$PRM_memOverload">
    <Desc>memory Overload % threshold</Desc>
    <Value>80</Value>
    <ReqInput>0</ReqInput>
    <Parent>$EventSettings</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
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
### VERSION: 9.18.0817.016
### Copyright (c) 1995 - 2010 NetIQ Corp. All rights reserved.
###
### Filename:  PICRD_UNIX_free.qml
### Branch:    main
### $Revision: #16 $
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
}#if($@) {
printd ("useNQACUtil = $useNQACUtil\n");

my $resmsg = "UNIX_MachineFolder = $UNIX_MachineFolder";

# Debugging
my $jobID = NetIQ::Nqext::GetJobID();
my $traceFile = "$ENV{NQMAGT_HOME}/log/PICRD_UNIX_free$jobID";

sub printd {
	if ($debug eq 'y') {
	  open(DEBUG, ">>$traceFile");
	  print DEBUG "@_";
	  close(DEBUG);
	  NetIQ::Nqext::CreateEvent(40, "debug: @_",
                          $Akpid, $resmsg, 0,
                          "@_",
                          "",0,0);               
	}#if ($debug eq 'y') 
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
#printd("sysname: $sysname");

#printd("PRM_memOverload: $PRM_memOverload"); 



my @free = `free`;
# The chomp deletes the newlines in the array elements.
chomp @free;

my ($memTotal, $memUsed,$memFree, $memShared,$memCache,$memAvail);
my ($bufferTotal, $bufferUsed, $bufferFree);
my ($swapTotal, $swapUsed, $swapFree);
my $detail_msg;

foreach my $line (@free)
{
  $detail_msg .=  "<<$line>>\n";
  # <<Mem:       16304604     6816000     1164652     1625232     8323952     7815724>>
  if( $line =~ /Mem:\s+(\d+)\s+(\d+)\s+(\d+)\s+(\d+)\s+(\d+)\s+(\d+)/)
  {
    $memTotal =$1;
    $memUsed = $2;
    # ,$memFree, $memShared,$memCache,$memAvail) =
    # print "Memtotal: <$memTotal>\n";
    # print "MemUsed: <$memUsed>\n";
  }#if( $line =~ /Mem:
  if( $line =~ /-.+ buffers.Cache:\s+(\d+)\s+(\d+)\s+(\d+)/)
  {
    $bufferUsed  = $1;
    $bufferFree = $2;
    # print "Buffertotal: <$bufferTotal>\n";
    # print "BufferUsed: <$bufferUsed>\n";
  } #if( $line =~ /-.+ buffers
  if( $line =~ /Swap:\s+(\d+)\s+(\d+)\s+(\d+)/)
  {
    $swapTotal = $1;
    $swapUsed = $2;
    # print "Swaptotal: <$swapTotal>\n";
    # print "SwapUsed: <$swapUsed>\n";
  } #if( $line =~ /Swap:
} #foreach my $line
printd( $detail_msg );
# print "Mem: ". join( ", ", %Mem)."\n";
# print "Buffer:" .join( ", ", %Buffer)."\n";
# print "Swap:" .join( ", ", %Swap)."\n";
printd "Memtotal: <$memTotal>\n";
printd "MemUsed: <$memUsed>\n";
if($bufferUsed) {
  printd "bufferUsed: <$bufferUsed>\n";
  printd "BufferFree: <$bufferFree>\n";
  $memUsed = $bufferUsed;
} # if($bufferUsed) 
printd "Swaptotal: <$swapTotal>\n";
printd "SwapUsed: <$swapUsed>\n";

unless($memUsed > 0 && $memTotal > 0 )
{

	NetIQ::Nqext::CreateEvent($Int_Fail_Sev, "Cannot get memory data",
	                          $Akpid, $resmsg, 0,
	                          "The OS, $sysname, does not support this KS.\nPlease connect Foreshow with these message, thanks.\n$detail_msg",
	                          "",0,0);
	goto KS_CLEANUP;
} #unless($memUsed > 0 

my $memOverload = $memUsed / $memTotal *100;
printd "memOverload: $memOverload%\n";


 if ($Do_event eq "y")
  {
     if($memOverload > $PRM_memOverload  && $Severity > 0 )
     {
     
     	NetIQ::Nqext::CreateEvent($Severity, "Memory Overload > thresold($PRM_memOverload%)",
                          $Akpid, $resmsg, 0,
                          "Memory Overload: $memOverload % > $PRM_memOverload % \n\n$detail_msg",
                          "",0,0);
     } # if($memOverload > $PRM_memOverload
  }# if ($Do_event eq "y")
  if ($Do_data eq "y") {
  	my $dynamicLegend = "";
	if($useNQACUtil == 1)
	{
	  eval {
	    my $ref_dynamicLegend = NetIQ::NQACUtil::NQDynamicLegend->new();
	    $ref_dynamicLegend->Initialize("UNIX free Memory Overload ",
	                                   "",
	                                   "FS_UNIX_free",
	                                   "UNIX",
	                                   $resmsg,
	                                   "%",
	                                   "",
	                                   "");
	    $dynamicLegend = $ref_dynamicLegend->AsXML();
	    printd ("dynamicLegend $dynamicLegend\n");
	  }; #eval {
  	}#if($useNQACUtil == 1)
  	NetIQ::Nqext::CreateData("FSRD_free_Overload", "Memory Overload^^%", $dynamicLegend, $resmsg, $memOverload, $detail_msg, 0);
	
	$dynamicLegend = "";
	if($useNQACUtil == 1)
	{
	  eval {
	    my $ref_dynamicLegend = NetIQ::NQACUtil::NQDynamicLegend->new();
	    $ref_dynamicLegend->Initialize("UNIX free Memory Used ",
	                                   "",
	                                   "FS_UNIX_free",
	                                   "UNIX",
	                                   $resmsg,
	                                   "KB",
	                                   "",
	                                   "");
	    $dynamicLegend = $ref_dynamicLegend->AsXML();
	    printd ("dynamicLegend $dynamicLegend\n");
	  };# eval {
  	}#if($useNQACUtil == 1)
  	
	NetIQ::Nqext::CreateData("FSRD_free_Used", "Memory Used^^KB", $dynamicLegend, $resmsg, $memUsed, $detail_msg, 0);
	
	
	$dynamicLegend = "";
	if($useNQACUtil == 1)
	{
	  eval {
	    my $ref_dynamicLegend = NetIQ::NQACUtil::NQDynamicLegend->new();
	    $ref_dynamicLegend->Initialize("UNIX free Memory Total ",
	                                   "",
	                                   "PICRD_UNIX_free",
	                                   "UNIX",
	                                   $resmsg,
	                                   "KB",
	                                   "",
	                                   "");
	    $dynamicLegend = $ref_dynamicLegend->AsXML();
	    printd ("dynamicLegend $dynamicLegend\n");
	  };#eval {
  	}#if($useNQACUtil == 1)
  	
	NetIQ::Nqext::CreateData("FSRD_free_Total", "Memory Total^^KB", $dynamicLegend, $resmsg, $memTotal, $detail_msg, 0);
	
  }#if ($Do_data eq "y") {


KS_CLEANUP:
printd("KS_CLEANUP STOP");]]>
</Script>
</ScriptDef>

