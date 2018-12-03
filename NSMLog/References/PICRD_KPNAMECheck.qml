<PROLOGUE>
<![CDATA[

]]>
</PROLOGUE>


<KSID>
  <Type>Regular</Type>
  <Name>UNIX_Syslog</Name>
  <Desc>Monitors Cpu Load using vmstat command</Desc>
  <Version>
    <AppManID>9.18.0817.001</AppManID>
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
  <Desc>Monitors Cpu Load using vmstat command</Desc>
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
  <Param name="$PRM_cpuLoad">
    <Desc>cpu Overload % threshold</Desc>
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
### VERSION: 9.18.0817.013
### Copyright (c) 1995 - 2010 NetIQ Corp. All rights reserved.
###
### Filename:  PICRD_UNIX_Sample.qml
### Branch:    main
### $Revision: #13 $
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
}
printd ("useNQACUtil = $useNQACUtil\n");

my $resmsg = "UNIX_MachineFolder = $UNIX_MachineFolder";

# Debugging
my $jobID = NetIQ::Nqext::GetJobID();
my $traceFile = "$ENV{NQMAGT_HOME}/log/PICRD_UNIX_Sample$jobID";

sub printd {
	if ($debug eq 'y') {
	  open(DEBUG, ">>$traceFile");
	  print DEBUG "@_";
	  close(DEBUG);
	  NetIQ::Nqext::CreateEvent(40, "debug: @_",
                          $Akpid, $resmsg, 0,
                          "@_",
                          "",0,0);
                          
                          
	}
}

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
}


NetIQ::Nqext::CreateEvent(30, "KPName = $KPName",
                          $Akpid, $resmsg, 0,
                          "Get KSNAME KPName = $KPName",
                          "",0,0);





KS_CLEANUP:
printd("KS_CLEANUP STOP");]]>
</Script>
</ScriptDef>

