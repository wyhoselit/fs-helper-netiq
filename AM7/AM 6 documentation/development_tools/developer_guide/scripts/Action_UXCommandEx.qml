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
Run a non-interactive UNIX command (no user input is allowed). You can include arguments in the command string, but you will need to escape any double quote (") or other special characters by typing a preceding backslash (\). Use this script to run a batch command for virus scanning, disk backup, or logging an entry in a trouble ticket system.  Command failure is not detected. You can also specify to log the information about the event that triggers this action to occur along with the UNIX command that is fired.</Desc>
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
  <Param name="$LogToFile">
    <Desc>Log event to file? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>n</Value>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$Filename">
    <Desc>Name of the file to log to.</Desc>
    <Type>String</Type>
    <Size>200</Size>
    <ReqInput>0</ReqInput>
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

our $file_ok = 0;

# Check to see 
if ($LogToFile eq 'y')
{
	if ($Filename eq '')
	{
		NetIQ::Nqext::CreateEvent(22, "No file name was specified", "AKP_COMPLETE", $resmsg, 0, "", "", 0, 0);
	}
	
	$file_ok = open (LOG, ">>$Filename");
	
	unless ($file_ok)
	{
		NetIQ::Nqext::CreateEvent(22, "Failed to open file $Filename for writing.", "AKP_COMPLETE", $resmsg, 0, "", "", 0, 0);
	}
}

NetIQ::Nqext::ExecCmd("$Cmd",2);
$msg = "Action Completed";

if ($file_ok)
{
	print LOG "Job ID = $JobID\n";
	print LOG "Severity = $Severity\n";
	print LOG "Object List = $ObjList\n";
	print LOG "Machine Name = $MachineName\n";
	print LOG "KP Name = $KPName\n";
	print LOG "Event Msg = $EventMsg\n";
	print LOG "Agent Msg = $AgentMsg\n";
	print LOG "Command = $Cmd\n";
	close (LOG);
}

NetIQ::Nqext::CreateEvent(22, $msg, "AKP_COMPLETE", $resmsg, 0, "", "", 0, 0);

#end of main





]]>
</Script>
</ScriptDef>

