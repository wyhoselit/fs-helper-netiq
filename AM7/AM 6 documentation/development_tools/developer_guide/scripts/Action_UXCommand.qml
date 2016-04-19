<PROLOGUE>
<![CDATA[
	(c) 2001-2002 NetIQ Corporation.  All rights reserved.
]]>
</PROLOGUE>


<KSID>
  <Type>Action</Type>
  <Name>Action_UXCommand</Name>
  <Desc>Run a non-interactive UNIX command.</Desc>
  <Version>
    <AppManID>4.5.78.0.8</AppManID>
    <KSVerID>1.0</KSVerID>
  </Version>
  <NeedPWD>0</NeedPWD>
  <AdminOnly>1</AdminOnly>
  <UnixOnly>1</UnixOnly>
  <DataSrcID>0</DataSrcID>
  <Platform>-1</Platform>
</KSID>

<ObjType v3style="1" fullpath="0" dropfolderlist="0">
  <Type name="UNIX_MachineFolder"></Type>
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
Run a non-interactive UNIX command (no user input is allowed). You can include arguments in the command string, but you will need to escape any double quote (") or other special characters by typing a preceding backslash (\). Use this script to run a batch command for virus scanning, disk backup, or logging an entry in a trouble ticket system.  Command failure is not detected.</Desc>
  <Param name="$Cmd">
    <Desc>Non-interactive UNIX command</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>8000</Size>
    <Value>rm /tmp/foo</Value>
    <ReqInput>1</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
</Parameter>

<ActionDef></ActionDef>

<ScriptDef>
  <Script language="perl">
<![CDATA[
#main
use strict;
use NetIQ::Nqext;
our $msg;
our $resmsg = "";

NetIQ::Nqext::ExecCmd("$Cmd",2);
$msg = "Action Completed";


NetIQ::Nqext::CreateEvent(22, $msg, "AKP_COMPLETE", $resmsg, 0, "", "", 0, 0);
#end of main






]]>
</Script>
</ScriptDef>

