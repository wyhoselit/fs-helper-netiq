<PROLOGUE>
<![CDATA[

]]>
</PROLOGUE>


<KSID>
  <Type>Regular</Type>
  <Name>PICRD_UNIX_NumOfProc_Howtotrace</Name>
  <Desc>Monitors the total number of processes by process name(cmd).</Desc>
  <Version>
    <AppManID>7.7.39.0</AppManID>
    <KSVerID>1.6</KSVerID>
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
  <Desc>supported on:  [ALL UNIX PLATFORMS]
Monitors the number of processes currently running on a system with filter process name(CMD). If the number of processes exceeds the threshold you set, an event is raised.</Desc>
  <Param name="$Do_event">
    <Desc>Event if over the threshold? (y/n)</Desc>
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
  <Param name="$Th_usage">
    <Desc>Number of processes threshold</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Value>10</Value>
    <Unit>#</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Folder>0</Folder>
    <NoQuote>1</NoQuote>
  </Param>
  <Param name="$PRM_Operator">
    <Desc>Comparison Operator for threshold</Desc>
    <Value><![CDATA[<]]></Value>
    <ReqInput>0</ReqInput>
    <I_Type><![CDATA[I_COMBOBOX(<,=,>,!=)]]></I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$Username">
    <Desc>Monitor process count for just specified user</Desc>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$FilterProcess">
    <Desc>Filter Process(CMD) name</Desc>
    <Delim>^^</Delim>
    <Range></Range>
    <Unit></Unit>
    <Value>watchdog</Value>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent></Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="$Exclude">
    <Desc>Processes to exclude separated by commas</Desc>
    <Delim>,</Delim>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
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
    <NoQuote>1</NoQuote>
  </Param>
  <Param name="$Akpid">
    <Desc>Action taken</Desc>
    <Value>AKP_NULL</Value>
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
  <Param name="$debug">
    <Desc>Enable debugging? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>n</Value>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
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
### VERSION: 7.7.39.0
### Copyright (c) 1995 - 2004 NetIQ Corp. All rights reserved.
###
### Filename:  UNIX_Processes.qml
### Branch:    main
### $Revision: #1 $
###
### UNIX_PrivilegedProcs
###
use strict;
use NetIQ::Nqext;

# Debugging
my $jobID = 0;
$jobID = NetIQ::Nqext::GetJobID();
my $DEBUG;
my $traceFile = "$ENV{NQMAGT_HOME}/log/UNIX_Processes_$jobID";
if($debug eq 'y')
{
*printd =
  sub
  {
    open($DEBUG, ">>$traceFile") unless(defined($DEBUG));
    print $DEBUG @_;
  };
}
else
{
*printd = sub { };
}
our $useNQACUtil = 1;
eval 'require "NetIQ/NQACUtil.pm"';
if($@)
{
  $useNQACUtil = 0;
  printd ("useNQACUtil = 0\n");
}

our $Sev_fail = 10;

format_list($Exclude);  # clean up the input
our $f; # holds file name
our $line; # will contain one line at time from ps output
our $cnt;  #totals the amount of processes minus the specified excluded ones
our $detail_msg;
our $short_msg;
our @exclude_list; #processes to exclude from the sum
our $comm; # contains process name and arguments from ps, used to check against exclude list
our $cmd;  # the command run(ps)
our $re; # regular expression matching process lines
our $excluded;  # boolean
our $resmsg = "UNIX_CPUFolder = $UNIX_CPUFolder";
our ($ret, $sysname, $nodename, $release, $version, $machine);  
$ret = NetIQ::Nqext::Uname ($sysname, $nodename, $release, $version, $machine);

if ($sysname eq 'SunOS' || $sysname eq 'AIX') {
	if (length($Username) == 0) { 
      $cmd = 'ps -ef';
	} else {
      $cmd = 'ps -o pid,tty,time,comm -u ' . $Username;
	}
} elsif ($sysname eq 'SunOS') {
  if (length($Username) == 0) { 
      $cmd = 'ps -ef';
	} else {
      $cmd = 'ps -u ' . $Username;
	}
} elsif ($sysname eq 'Linux') {
	#Check for the presence of ps version 2.0.10 or higher, else use the one in UnixAgent/bin, and last resort use the existing ps.
	#actually, to avoid the extra ExecCmd from checking the version, it will be better to default to UnixAgent/bin/ps, else use the system one.
	if (-e "$ENV{NQMAGT_HOME}/bin/ps"){
		if (length($Username) == 0) { 
         $cmd = "LD_LIBRARY_PATH=$ENV{NQMAGT_HOME}/lib $ENV{NQMAGT_HOME}/bin/ps -e";   
	    } else {
	       $cmd = "LD_LIBRARY_PATH=$ENV{NQMAGT_HOME}/lib $ENV{NQMAGT_HOME}/bin/ps -u " . $Username;
	    }	  
	}else{
	    if (length($Username) == 0) { 
	      $cmd = 'ps -ef';
	    } else {
	      $cmd = 'ps -u ' . $Username;
	    }
	}
} elsif ($sysname eq 'HP-UX') {
  if (length($Username) == 0) { 
	      $cmd = 'export UNIX95=XPG4; ps -ef';
	    } else {
	      $cmd = 'export UNIX95=XPG4; ps -u ' . $Username;
	    }
}else{
  NetIQ::Nqext::AbortScript($resmsg, "The OS, $sysname, does not support this KS.");   
}

printd("Command: $cmd\n");

$re='^\s*\S+\s+\S+\s+\S+\s+(.*)$';

if (!defined($f = NetIQ::Nqext::ExecCmd("$cmd", 1)) || !open(F, $f)) {
	close F;
  unlink $f;
  NetIQ::Nqext::CreateEvent ($Sev_fail, "Failed to execute ($cmd)" , $Akpid, $resmsg, 0, "", "", 0, 0);
	goto KS_CLEANUP;
}

printd("Results file: $f\n");

@exclude_list = ($cmd);
push @exclude_list, split(/,/,$Exclude);

$cnt = 0;
$detail_msg = <F>;  #just removes the first line, header

while (defined($line = <F>)) {

	#NetIQ::Nqext::CreateEvent(40, "Processing line", $Akpid, $resmsg, $cnt, "line = $line", "", 0, 0);
  printd("Processing line: $line");
	if ($line =~ /$re/) {
		$comm = $1;  #the command 
		
	
      printd("Command: $comm\n");
		$excluded = 0;
		foreach my $exclude_item (@exclude_list) {
			if ($comm =~ /$exclude_item/) {
				$excluded = 1;
              printd("Last command will be excluded.\n");
			}
		}
		if ($excluded == 0) {
		if($FilterProcess){
		
	NetIQ::Nqext::CreateEvent(40, "Filter Process $comm", $Akpid, $resmsg, $cnt, "comm = $comm \n FilterProcess = $FilterProcess\n line = $line ", "", 0, 0);
	
			if($comm =~ /$FilterProcess/i ){
		
				$cnt++;
				if ($comm eq "") {
					chomp($line);
					$line .= "<defunct>\n";
				}
				$detail_msg .= $line;
		  	}
		  }
		  else{
		  	$cnt++;
			if ($comm eq "") {
				chomp($line);
				$line .= "<defunct>\n";
			}
			$detail_msg .= $line;
		  }
		}
	}
}
close F;
unlink $f;

if ($Do_data eq "y") {
my $dynamicLegend = "";
if($useNQACUtil == 1)
{
  eval {
    my $ref_dynamicLegend = NetIQ::NQACUtil::NQDynamicLegend->new();
    $ref_dynamicLegend->Initialize("UNIX Number of ($FilterProcess) processes ",
                                   "",
                                   "FS_UNIX_ProcessesCount",
                                   "UNIX",
                                   $resmsg,
                                   "($FilterProcess) processes",
                                   "",
                                   "");
    $dynamicLegend = $ref_dynamicLegend->AsXML();
    printd ("dynamicLegend $dynamicLegend\n");
  };
  if ($@)
  {
    my $temp = $@;
    my $str = sprintf("%s%", $temp);
    if (index($str, "NQACUtil::Exception") != -1)
    {
      $temp = $temp->{DetailXML};
    }
    NetIQ::Nqext::CreateEvent($Int_Fail_Sev,"Internal failure",$Akpid,$resmsg,0,$temp,"",0,0);
  }
}

	if ($cnt == 0) {  # no processes
		$detail_msg = "";
	}
 	if (length($Username) == 0) { 
        NetIQ::Nqext::CreateData("Processes", "Found # of processes ($FilterProcess)", $dynamicLegend, $resmsg, $cnt, "The number of running ($FilterProcess) processes is $cnt", 0);
	    } else {
	      NetIQ::Nqext::CreateData("Processes", "Found # of processes ($FilterProcess)", $dynamicLegend, $resmsg, $cnt, "The number of running ($FilterProcess) processes for $Username is $cnt", 0);
	    }
}
# $PRM_Operator
#<,=,>,<>
if ($Do_event eq "y") {

  if (length($Username) == 0) {
	$detail_msg = "The number of running ($FilterProcess) processes is $cnt; $PRM_Operator TH = $Th_usage\n" . $detail_msg; 
	} else {
	$detail_msg = "The number of running ($FilterProcess) processes for $Username is $cnt; $PRM_Operator TH = $Th_usage\n" . $detail_msg; 
	}
 $short_msg = "Found $cnt processes $PRM_Operator TH=$Th_usage ($FilterProcess) is running";
 if( $PRM_Operator eq ">" && $cnt > $Th_usage ){
	NetIQ::Nqext::CreateEvent($Severity, $short_msg , $Akpid, $resmsg, $cnt, $detail_msg, "", 0, 0);
  } elsif ($PRM_Operator eq "<" && $cnt < $Th_usage) {
	NetIQ::Nqext::CreateEvent($Severity, $short_msg, $Akpid, $resmsg, $cnt, $detail_msg, "", 0, 0);
  } elsif ($PRM_Operator eq "=" && $cnt == $Th_usage) {
	NetIQ::Nqext::CreateEvent($Severity, $short_msg , $Akpid, $resmsg, $cnt, $detail_msg, "", 0, 0);
  } elsif ($PRM_Operator eq "!=" && $cnt != $Th_usage) {
  	NetIQ::Nqext::CreateEvent($Severity, $short_msg, $Akpid, $resmsg, $cnt, $detail_msg, "", 0, 0);
  }
}

#end of main
KS_CLEANUP:
close F;
unlink $f;

# get rid of extraneous commas, extra whitespaces, etc.
sub format_list {
	my ($input) = @_;
	NetIQ::Nqext::CreateEvent(40, "format_list", $Akpid, $resmsg, $cnt, "before input = $input", "", 0, 0);
	
	$input =~ s/\s+,/,/g;
	$input =~ s/,\s+/,/g;
	$input =~ s/^\s+//g;
	$input =~ s/\s+$//g;
	$input =~ s/,+/,/g;
	$input =~ s/^,//g;
	$input =~ s/,$//g;
	chomp($input);
	
	NetIQ::Nqext::CreateEvent(40, "format_list", $Akpid, $resmsg, $cnt, "after input = $input", "", 0, 0);
	
	$_[0] = $input;
}
]]>
</Script>
</ScriptDef>

