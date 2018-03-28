<PROLOGUE>
<![CDATA[

]]>
</PROLOGUE>


<KSID>
  <Type>Regular</Type>
  <Name>PICRD_CreateEvents</Name>
  <Desc>Create Event Load Test</Desc>
  <Version>
    <AppManID>8.12.20.5</AppManID>
    <KSVerID>1.8</KSVerID>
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
      <Minute>1</Minute>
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
  <Desc>supported on:  [ALL UNIX PLATFORMS]
Create Event Pressure Test</Desc>
  <Param name="$FDR_Event">
    <Desc>Event Setting</Desc>
    <ReqInput>0</ReqInput>
    <Parent>FDR_Event</Parent>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$Akpid">
    <Desc>Action taken</Desc>
    <Value>AKP_NULL</Value>
    <ReqInput>0</ReqInput>
    <Parent>$FDR_Event</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$trace">
    <Desc>Enable Trace?  (y/n)</Desc>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_COMBOBOX(y,n)</I_Type>
    <Parent>$FDR_Event</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$loopNumber">
    <Desc>Number of looping</Desc>
    <Delim></Delim>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>100</Max>
    <Value>5</Value>
    <Unit></Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent></Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
</Parameter>

<ActionDef></ActionDef>

<AdvanceConfig>
  <EventOp>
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
<![CDATA[
### Please do not remove the following comments.
### Version string added by setQMLVersion.exe during build process.
### Copyright (c) 2015 NetIQ Corporation. All rights reserved.
### VERSION: 8.12.20.2
#line 0
### Copyright (c) 1995 - 2006 NetIQ Corp. All rights reserved.
###
### Filename:  PICRD_CreateEvents.qml
### Branch:    8.0
### $Revision: #1 $
###


#
# Main script
#
use strict;
use File::Spec;
use File::Basename;
use Sys::Hostname;
use File::Path;
use File::Glob qw(:globally :case);
#use DateTime qw();
use Time::localtime;
use Time::Local;

use NetIQ::Nqext;
# Note: requires String::CRC32 if CRC check is requested;

# Globals
our $KSName = "CreateEvent";
our $resmsg = "UNIX_MachineFolder = $UNIX_MachineFolder";

our $job_id = NetIQ::Nqext::GetJobID();


# Debug function
our $debug_file_max_size=5000000;    # in bytes
my $DEBUG;
my $debug_file_name = "$ENV{NQMAGT_HOME}/log/UNIX_$KSName\_$job_id";
my $current =  localtime();
my $tm = localtime(timelocal(0,0,0,$current->mday,$current->mon,$current->year+1900) - 24*60*60);
our $backupDate = sprintf("%02d%02d%04d",
($tm->mon)+1, $tm->mday, ($tm->year)+1900);

$tm = localtime(timelocal(0,0,0,$current->mday,$current->mon,$current->year+1900));
our $saveDate = sprintf("%02d%02d%04d",
($tm->mon)+1, $tm->mday, ($tm->year)+1900);

my $trace_file_name = "$ENV{NQMAGT_HOME}/log/FSTrace_$KSName\_$job_id";

sub trace {
      if($trace eq 'y' && defined($trace_file_name))
      {
            open($DEBUG, ">>$trace_file_name.$saveDate");
            print $DEBUG "@_\n";
            close($DEBUG);
      }
}


our $useNQACUtil = 1;
eval 'require "NetIQ/NQACUtil.pm"';
if($@)
{
  $useNQACUtil = 0;
}


# Log the date/time and iteration
my $now = sprintf("%02d/%02d/%04d %02d:%02d:%02d", ($current->mon)+1, $current->mday, ($current->year)+1900, $current->hour, $current->min,$current->sec );

for my $letter ('a' .. 'z') { 
	for my $i (1..$loopNumber) {
	   	my $msg = "[$now] LoadingTestAAA$letter\_test00$i ";
			NetIQ::Nqext::CreateEvent(40, "$msg", $Akpid, $resmsg, 0, "", "", 0, 0);
			trace("createEvent: $msg");
		}
}

end:

# end of main
]]>
</Script>
</ScriptDef>

