<PROLOGUE>
<![CDATA[

]]>
</PROLOGUE>


<KSID>
  <Type>Regular</Type>
  <Name>UNIX_RunCommand</Name>
  <Desc>Runs a non-interactive UNIX command.</Desc>
  <Version>
    <AppManID>7.8.208.0</AppManID>
    <KSVerID>1.1</KSVerID>
  </Version>
  <NeedPWD>0</NeedPWD>
  <AdminOnly>1</AdminOnly>
  <UnixOnly>1</UnixOnly>
  <DataSrcID>0</DataSrcID>
  <Platform>15</Platform>
  <OptionExplicit>0</OptionExplicit>
</KSID>

<ObjType fullpath="0" dropfolderlist="0" styleversion="3">
  <Type name="UNIX_MachineFolder"></Type>
  <Type name="UNIX_UnixOS"></Type>
</ObjType>

<Schedule>
  <Default type="runonce" runmode="sched"></Default>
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
Runs a non-interactive UNIX command. You can use this Knowledge Script to run a batch command for appending a log file or killing a process. Click Help for more information.</Desc>
  <Param name="$do_event">
    <Desc>Raise event displaying text sent to STDOUT? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$event_err">
    <Desc>Include STDERR in event text? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$do_event_empty">
    <Desc>Raise event if output is empty? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$Cmd">
    <Desc>UNIX command with possible arguments</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>8000</Size>
    <ReqInput>1</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$Severity">
    <Desc>Event severity level for STDOUT/STDERR event</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>22</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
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

<AdvanceConfig></AdvanceConfig>

<ScriptDef>
  <Script language="perl">
<![CDATA[
### Please do not remove the following comments.
### Version string added by setQMLVersion.exe during build process.
### Copyright (c) 2017 NetIQ Corporation. All rights reserved.
### VERSION: 7.8.208.0
### Copyright (c) 1995 - 2008 NetIQ Corp. All rights reserved.
###
### Filename:  UNIX_RunCommand.qml
### Branch:    main
### $Id: //SJCDepot/Applications/unix/main/ks/UNIX_RunCommand.qml#8 $
### $Revision: #8 $
###
### UNIX_RunCommand
###

use strict;
use NetIQ::Nqext;  

### http://perldoc.perl.org/Sys/Syslog.html
use Sys::Syslog;  

use IO::Socket;
use threads;


our $resmsg = "UNIX_MachineFolder = $UNIX_MachineFolder";  
# Informs ExecCmd to put stdout in file, or both stdout and stderr in the file
my $outputOption = ($event_err eq 'y') ? 3 : 1;
my $tmpfile = NetIQ::Nqext::ExecCmd($Cmd,$outputOption);  

my $SendEvent = (($do_event eq 'y') && (($do_event_empty eq 'y') || (-s $tmpfile))) ? 1 : 0;

if ($SendEvent) {
my $title = ($event_err eq 'y') ? "STDOUT & STDERR of \"$Cmd\"" : "STDOUT of \"$Cmd\"";
# $tmpfile gets deleted by callback
NetIQ::Nqext::CreateEvent($Severity, $title, $Akpid, $resmsg, 0, $tmpfile, "", 0, 1, 1);
}
else {
unlink $tmpfile;
}

]]>
</Script>
</ScriptDef>

