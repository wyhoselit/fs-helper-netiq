<PROLOGUE>
<![CDATA[

]]>
</PROLOGUE>


<KSID>
  <Type>Regular</Type>
  <Name>UNIX_Syslog</Name>
  <Desc>Monitors 15 min load average using uptime command</Desc>
  <Version>
    <AppManID>9.18.0817.015</AppManID>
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
  <Desc>supported on: uptime command with 
</Desc>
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
  <Param name="$PRM_load15m">
    <Desc>Load Average (15min) threshold</Desc>
    <Value>1.2</Value>
    <ReqInput>0</ReqInput>
    <Parent>$EventSettings</Parent>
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
### VERSION: 9.18.0815.015
### Copyright (c) 1995 - 2010 NetIQ Corp. All rights reserved.
###
### Filename:  PICRD_UNIX_uptimeLoad.qml
### Branch:    main
### $Revision: #15 $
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
my $traceFile = "$ENV{NQMAGT_HOME}/log/PICRD_UNIX_uptimeLoad$jobID";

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
} #sub printd {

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
} #unless (($sysname eq 'SunOS') 
#printd("sysname: $sysname");

#printd("PRM_load15m: $PRM_load15m");

#my $test = "1.0" >  $PRM_load15m ;
#printd(" 1.0 > $PRM_load15m  = $test");                

#$test = "0.8" > $PRM_load15m ;
#printd(" 0.8 > $PRM_load15m  = $test");  
             
#$test =  "0" > $PRM_load15m ;

#printd("0 > $PRM_load15m = $test"); 
#$test =  "2.0" > $PRM_load15m ;
#printd("2.0 > $PRM_load15m  = $test");  
#$test =  "1.21" > $PRM_load15m ;
#printd("1.21 > $PRM_load15m > = $test");  


# https://www.perlmonks.org/bare/?node_id=191019
my ($uptimeTime, $uptimeUptime, $uptimeUsers, $uptimeLoad1m, $uptimeLoad5m, $uptimeload15m);
#\s+(\S+)\s+\S+\s+(.*?),\s+(\d+)\s+\S+,\s+.*?:\s+(\S+),\s+(\S+),\s+(\S+)
# 11:46:14 up  2:54,  1 user,  load average: 0.88, 1.03, 1.36
# 11:46:14 up  78 days,  1 user,  load average: 0.88, 1.03, 1.36
my @uptime = qx(uptime) =~ /\s+(\S+)\s+\S+\s+(.*?),\s+(\d+)\s+\S+,\s+.*?:\s+(\S+),\s+(\S+),\s+(\S+)/;
  $uptimeTime = $1;
  $uptimeUptime = $2;
  $uptimeUsers = $3;
  $uptimeLoad1m = $4;
  $uptimeLoad5m = $5;
  $uptimeload15m = $6;

my $detail_msg;

$detail_msg = "uptime: <<@uptime>>\n";
$detail_msg .= "Time: <$uptimeTime>\n";
$detail_msg .= "Uptime: <$uptimeUptime>\n";
$detail_msg .= "Users: <$uptimeUsers>\n";
$detail_msg .= "Load 1m: <$uptimeLoad1m>\n";
$detail_msg .= "Load 5m: <$uptimeLoad5m>\n";
$detail_msg .=  "Load 15m: <$uptimeload15m>\n";
 
printd( $detail_msg );
unless($uptimeload15m )
{

	NetIQ::Nqext::CreateEvent($Int_Fail_Sev, "Cannot get Load Average 15m data",
	                          $Akpid, $resmsg, 0,
	                          "The OS, $sysname, does not support this KS.\nPlease connect Foreshow with these message, thanks.\n$detail_msg",
	                          "",0,0);
	goto KS_CLEANUP;
} #unless($uptimeload15m )

  
  if ($Do_event eq "y")
  {
     if($uptimeload15m > $PRM_load15m  && $Severity > 0 )
     {
     
     	NetIQ::Nqext::CreateEvent($Severity, "Load Average 15m > thresold($PRM_load15m)",
                          $Akpid, $resmsg, 0,
                          "Load 15m: $uptimeload15m > $PRM_load15m \n\n$detail_msg",
                          "",0,0);
     }# if($uptimeload15m >
                          
     
  } # if ($Do_event eq "y")
  if ($Do_data eq "y") {
  	my $dynamicLegend = "";
	if($useNQACUtil == 1)
	{
	  eval {
	    my $ref_dynamicLegend = NetIQ::NQACUtil::NQDynamicLegend->new();
	    $ref_dynamicLegend->Initialize("UNIX uptime Load ",
	                                   "",
	                                   "PICRD_UNIX_uptimeLoad",
	                                   "UNIX",
	                                   $resmsg,
	                                   "Load Average for 15 min",
	                                   "",
	                                   "");
	    $dynamicLegend = $ref_dynamicLegend->AsXML();
	    printd ("dynamicLegend $dynamicLegend\n");
	  }; #eval {
  	} #if($useNQACUtil
  		NetIQ::Nqext::CreateData("FSRD_Uptime", "Load Average for 15 min", $dynamicLegend, $resmsg, $uptimeload15m, $detail_msg, 0);
	
  } # if ($Do_data eq "y") {

     
   
KS_CLEANUP:
printd("KS_CLEANUP stop");
#KS_CLEANUP:

]]>
</Script>
</ScriptDef>

