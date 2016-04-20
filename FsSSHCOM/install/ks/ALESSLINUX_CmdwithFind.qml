<PROLOGUE>
<![CDATA[

]]>
</PROLOGUE>


<KSID>
  <Type>Regular</Type>
  <Name>UNIX_RunCommand</Name>
  <Desc>Runs a non-interactive UNIX command.</Desc>
  <Version>
    <AppManID>7.0.0.0</AppManID>
    <KSVerID>1.1</KSVerID>
  </Version>
  <NeedPWD>0</NeedPWD>
  <AdminOnly>1</AdminOnly>
  <UnixOnly>1</UnixOnly>
  <DataSrcID>0</DataSrcID>
  <Platform>-1</Platform>
  <OptionExplicit>0</OptionExplicit>
</KSID>

<ObjType fullpath="0" dropfolderlist="0" styleversion="3">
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
Runs a non-interactive UNIX command. You can use this Knowledge Script to run a batch command for appending a log file or killing a process. Click Help for more information.
  </Desc>
  <Param name="$do_event">
    <Desc>Raise event displaying text sent to STDOUT?</Desc>
    <Delim></Delim>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Unit></Unit>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent></Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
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
  <Param name="$Cmd">
    <Desc>UNIX command with possible arguments</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>8000</Size>
    <Range></Range>
    <Unit></Unit>
    <Value></Value>
    <ReqInput>1</ReqInput>
    <I_Type></I_Type>
    <Parent></Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="$find">
    <Desc>Find pattern (regular expression)</Desc>
    <Delim></Delim>
    <Type>String</Type>
    <Size>32000</Size>
    <Range></Range>
    <Unit></Unit>
    <Value></Value>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent></Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="$SevFind">
    <Desc>Event severity level for Found matching </Desc>
    <Delim></Delim>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>5</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent></Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="$th_found">
    <Desc>Threshold for matching lines </Desc>
    <Delim></Delim>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>99999</Max>
    <Value>0</Value>
    <Unit>#</Unit>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent></Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="$Do_data">
    <Desc>Collect data ?</Desc>
    <Delim></Delim>
    <Type>String</Type>
    <Size>1</Size>
    <Range>y,n</Range>
    <Unit></Unit>
    <Value>n</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent></Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="$Severity">
    <Desc>Event severity level for STDOUT/STDERR event</Desc>
    <Delim></Delim>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>22</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent></Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="$Akpid">
    <Desc>Action taken</Desc>
    <Delim></Delim>
    <Range></Range>
    <Unit></Unit>
    <Value>AKP_NULL</Value>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent></Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
</Parameter>

<ActionDef></ActionDef>

<AdvanceConfig></AdvanceConfig>

<ScriptDef>
  <Script language="perl">
<![CDATA[
### Please do not remove the following comments.
### Version string added by setQMLVersion.exe during build process.
### Copyright (c) 2006 NetIQ Corporation. All rights reserved.
### VERSION: 7.0.128.0
### Copyright (c) 1995 - 2006 NetIQ Corp. All rights reserved.
###
### Filename:  UNIX_RunCommand.qml
### Branch:    6.0
### $Revision: #5 $
###
### UNIX_RunCommand
###
#main  
use strict;
use NetIQ::Nqext;  
our $resmsg = "UNIX_MachineFolder = $UNIX_MachineFolder";  
 
our $tmpfile; 

# Debug function
my ($debug);
$debug = 0;
sub printd {
  if ($debug) {
      open(DEBUG, ">>/tmp/debug");
      print "@_";
      print DEBUG "@_";
      close(DEBUG);  
  }
}

my $outputOption = ($event_err eq "y") ? 3 : 1;  # informs ExecCmd to put stdout in file, or both stdout and stderr in the file
$tmpfile = NetIQ::Nqext::ExecCmd($Cmd,$outputOption);  
my $found = 0;
my $detail = "";
if ($do_event eq "y") {  
	if ($event_err eq "y"){
		NetIQ::Nqext::CreateEvent($Severity, "STDOUT & STDERR of \"$Cmd\"", $Akpid, $resmsg, 0, $tmpfile, "", 0, 1, 1); # $tmpfile gets deleted by callback
	}else{
		if($find)
		{
			my @outcome = split(/\n/,$tmpfile);
			
			for(@outcome)
			{
				if(/$find/)
				{
					$found++;
					$detail .= $_;
				}
			}
			if($found > $th_found )
			{
			
				my $title = "$Cmd # of \"$find\" occurrences high" 
					detailmsg = "# matching lines for pattern $find in $Cmd is $found; >TH = $th_found\n". 	detail
				NetIQ::Nqext::CreateEvent($SevFind, $title , $Akpid, $resmsg, 0, $detailmsg, "", 0, 1, 1);  # $tmpfile gets deleted by callback
			}
			if ($Do_data eq "y") {
			 	NetIQ::Nqext::CreateData("matching pattern", "Number of matching", "_Total", $resmsg, $found, detailmsg, 0);
			}
		}
		NetIQ::Nqext::CreateEvent($Severity, "$Cmd # of \"$find\"" , $Akpid, $resmsg, 0, $tmpfile, "", 0, 1, 1);  # $tmpfile gets deleted by callback
	}
} 
else {
	unlink $tmpfile;
}

#end of main  
]]>
</Script>
</ScriptDef>

