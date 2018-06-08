<PROLOGUE>
<![CDATA[

]]>
</PROLOGUE>


<KSID>
  <Type>Regular</Type>
  <Name>PICRD_UNIX_ProcessDown[ps-ef]-normal</Name>
  <Desc>Determines whether a minimum number of specified processes are running.</Desc>
  <Version>
    <AppManID>7.8.208.0</AppManID>
    <KSVerID>1.2</KSVerID>
  </Version>
  <NeedPWD>0</NeedPWD>
  <AdminOnly>0</AdminOnly>
  <UnixOnly>1</UnixOnly>
  <DataSrcID>0</DataSrcID>
  <Platform>-1</Platform>
  <OptionExplicit>0</OptionExplicit>
  <OriginKSName>PICRD_UNIX_ProcessDown[ps-ef]</OriginKSName>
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
  <Desc>Supported on:  [ALL UNIX PLATFORMS]
Determines whether a minimum number of the specified processes are running. An event is raised if a specified process is not running and when the number of processes is less than specified number of processes.</Desc>
  <Param name="$Do_event">
    <Desc>Raise an event if the process is not running? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$Do_data">
    <Desc>Collect data for processes not running? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>n</Value>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$Proc_name_list">
    <Desc>Processes to monitor (comma-separated)</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>1000</Size>
    <Value>proc1,proc2</Value>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$Min_number_process">
    <Desc>Minimum number of each process required (comma-separated)</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>1000</Size>
    <Value>1,1</Value>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$CID_EventProcessDown">
    <Desc>Class ID for event if process is down</Desc>
    <Value>F436644A-F031-4ad9-B6BB-153A79DA504C</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN()</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <Metadata Type="Event">
      <EventShortMessage>* is not running</EventShortMessage>
      <Threshold id="1">
        <RelatedParameter Type="OnOff">$Do_event</RelatedParameter>
        <RelatedParameter Type="Severity">$Severity</RelatedParameter>
      </Threshold>
      <RelatedData>$CID_DataUpDown</RelatedData>
    </Metadata>
  </Param>
  <Param name="$CID_DataUpDown">
    <Desc>Class ID for whether process is or or down</Desc>
    <Value>D51D5D6A-2CA5-48cb-9439-32A098F8852C</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN()</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <Metadata Type="Data">
      <DataLegend>Process: *^^up-down</DataLegend>
      <RelatedParameter Type="OnOff">$Do_data</RelatedParameter>
      <RelatedEvent>$CID_EventProcessDown</RelatedEvent>
    </Metadata>
  </Param>
  <Param name="$Severity">
    <Desc>Event severity when process is down</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>8</Value>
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

<AdvanceConfig></AdvanceConfig>

<ScriptDef>
  <Script language="perl">
<![CDATA[
### Please do not remove the following comments.
### Version string added by setQMLVersion.exe during build process.
### Copyright (c) 2017 NetIQ Corporation. All rights reserved.
### VERSION: 7.8.208.0
#line 0
### Copyright (c) 1995 - 2007 NetIQ Corp. All rights reserved.
###
### Filename:  UNIX_ProcessDown.qml
### Branch:    main
### $Revision: #18 $
###
### UNIX_ProcessDown
###

# main
use strict;
use NetIQ::Nqext;
use Time::HiRes qw(gettimeofday);

our $Sev_fail = 10;

our ( $cmd, $ret, $down, $sysname, $nodename, $release, $version, $machine );
our ( $eachSpecifiedProcess, @specifiedProcesses, @minNumberProcesses );
our ( $psLine, @psLines, @psCols, $psNumCols );
our $resmsg = "UNIX_CPUFolder = $UNIX_CPUFolder";

# Debugging
my $jobID = NetIQ::Nqext::GetJobID();
my $DEBUG;
my $traceFile = "$ENV{NQMAGT_HOME}/log/UNIX_ProcessDown_$jobID";
if ( $debug eq 'y' ) {
  *printd = sub {
      open( $DEBUG, ">>$traceFile" ) unless( defined($DEBUG) );
      print $DEBUG @_;
  };
}
else {
  *printd = sub { };
}

our $useNQACUtil = 1;
eval 'require "NetIQ/NQACUtil.pm"';
if ($@) {
  $useNQACUtil = 0;
  printd ("useNQACUtil = 0\n");
}

# get rid of extraneous commas, extra whitespaces, etc.
sub format_list {
  my ($input) = @_;
  $input =~ s/\s+,/,/g;
  $input =~ s/,\s+/,/g;
  $input =~ s/^\s+//g;
  $input =~ s/\s+$//g;
  $input =~ s/,+/,/g;
  $input =~ s/^,//g;
  $input =~ s/,$//g;
  chomp($input);
  $_[0] = $input;
}

$ret = NetIQ::Nqext::Uname ( $sysname, $nodename, $release, $version, $machine );
printd(
  "Uname returned -> ",
  "sysname=$sysname, ",
  "nodename=$nodename, ",
  "version=$version, ",
  "release=$release ",
  "\n"
);
printd(
  "Proc_name_list=$Proc_name_list ",
  "Min_number_process=$Min_number_process ",
  "Do_event=$Do_event ",
  "Do_data=$Do_data ",
  "Severity=$Severity ",
  "\n"
);

# preprocessing user list
format_list($Proc_name_list);
format_list($Min_number_process);
printd("After formating Proc_name_list=$Proc_name_list\n");
printd("After formating Min_number_process=$Min_number_process\n");
@specifiedProcesses = split(/,/, $Proc_name_list);
@minNumberProcesses = split(/,/, $Min_number_process);

# validating user entered lists
if ( !scalar(@minNumberProcesses) ) {
  printd("Parameter Minimum number of each process required is empty\n");
  for ( my $i = 0 ; $i < @specifiedProcesses ; $i++ ) {
      $minNumberProcesses[$i] = 1;
  }
}
elsif ( @specifiedProcesses != @minNumberProcesses ) {
my $msg = "'Minimum number of each process required' "
          . "parameters doesn't have a correct number of elements.";
NetIQ::Nqext::CreateEvent($Int_Fail_Sev, "$msg",
                          $Akpid, $resmsg, 0,
                          "$msg",
                          "",0,0);
goto KS_CLEANUP;
}
elsif ( $Min_number_process !~ /^\d+(\s*,\s*\d+)*$/ ) {
  printd("'Minimum number of each process required' parameter has wrong element(s).\n");
my $msg = "'Minimum number of each process required'"
          . " parameter has at least one wrong element.";
NetIQ::Nqext::CreateEvent($Int_Fail_Sev, "$msg",
                          $Akpid, $resmsg, 0,
                          "$msg",
                          "",0,0);
goto KS_CLEANUP;
}

# validating platform & preparing command to run
$psNumCols = 2;      # number of columns of the ps command results
if ($sysname eq 'AIX') {
$cmd = 'ps -ef -o pid,args';
$cmd = 'ps -ef';
}
elsif ($sysname eq 'HP-UX') {
$cmd = 'export UNIX95=XPG4; ps -ef -o pid,args';
$cmd = 'export UNIX95=XPG4; ps -ef';
}
elsif ($sysname eq 'Linux') {

  # Check for the presence of ps version 2.0.10 or higher, else use the one
  # in UnixAgent/bin, and last resort use the existing ps.
  # actually, to avoid the extra ExecCmd from checking the version, it will
  # be better to default to UnixAgent/bin/ps, else use the system one.
  if (-e "$ENV{NQMAGT_HOME}/bin/ps") {
      $cmd = "LD_LIBRARY_PATH=$ENV{NQMAGT_HOME}/lib " .
            # "$ENV{NQMAGT_HOME}/bin/ps -ef -www -o pid,args";
             "$ENV{NQMAGT_HOME}/bin/ps -ef -www";
  }
  else {
      $cmd = 'ps -ef -www -o pid,args';
      $cmd = 'ps -ef -www';
  }
}
elsif ($sysname eq 'SunOS') {
  $cmd = 'ps -ef -o pid,args';
  $cmd = 'ps -ef';

  # use of ucb ps is discouraged starting with Oracle Solaris 11. 
  # ucb ps has been deprecated and will go away in newer versions, unless
  # a compatibility package has been installed. 

  if ((-e "/usr/ucb/ps") && ($release ne "5.11")) {

      # On Solaris systems, ps truncates the output so use the
      # following instead to obtain arbitrary width output.
      #
      # Note: Specifying the ww option introduces a side effect
      #       for some processes such as sendmail and in.ftpd
      #       that modify the command arguments. This is a known
      #       limitation for Solaris and the workaround is to 
      #       change the KS parameter to match the -axww output.
      #
      # /usr/ucb/ps -ax
      #
      #   830 ?        S  6:10 /usr/lib/sendmail -bd -q15m
      #   833 ?        S  0:15 /usr/lib/sendmail -Ac -q15m
      #   864 ?        S  0:00 /usr/sbin/in.ftpd -a
      #
      # /usr/ucb/ps -axww
      #
      #   830 ?        S  6:10 sendmail: accepting connections
      #   833 ?        S  0:15 sendmail: Queue runner@00:15:00 for /var/spool/clientmqueue
      #   864 ?        S  0:00 ftpd: ftpclient.company.com: root: IDLE
      #
      $cmd = "/usr/ucb/ps -axww";
      $psNumCols = 5;
  }
}
else {
NetIQ::Nqext::CreateEvent($Int_Fail_Sev, "$sysname is not supported",
                          $Akpid, $resmsg, 0,
                          "The OS, $sysname, does not support this KS.",
                          "",0,0);
goto KS_CLEANUP;
}

# Run the ps command with an echo of a unique terminator line after it.
# Because Nqext::ExecCmd runs its input in a subshell the terminator line
# will be appended to the output of the ps command. If the last line of
# result set is the same as the unique terminator line then the result
# set is probably complete, current, and hopefully not corrupted. This
# trick might not be necessary, but it should not hurt and there have
# been reports of false positives from this KS.
my ( $seconds, $microseconds ) = gettimeofday();
my $term_line = "EOF - $seconds.$microseconds";
$cmd .= "; echo $term_line";
@psLines = split( /\n/, NetIQ::Nqext::ExecCmd($cmd) );

printd("ExecCmd $cmd\nReturned: ", scalar @psLines, " lines\n");

# skip the first line that contains the header
my $first_line = shift(@psLines);

# Verify and remove from the exec results the terminator line that is
# added to help avoid false positives caused by incomplete data.
my $last_line = pop(@psLines);
chomp($last_line);
if($last_line ne $term_line) {
  printd(
      "Error - the command output does not conclude ",
      "with the expected terminator line.\n",
      "Last line: $last_line\n",
      "Expected last line: $term_line\n"
  );
  NetIQ::Nqext::CreateEvent(
      $Int_Fail_Sev,
      "Failed to sucessfully execute ($cmd) - missing terminator:\n"
        . join( "\n", $first_line, @psLines, $last_line ),
      $Akpid,
      $resmsg,
      0,
      "",
      "",
      0,
      0
  );
  goto KS_CLEANUP;
}
foreach $psLine ( @psLines ) {
  $psLine =~ s/^\s+//;
  $psLine =~ s/\s+$//;
}
if ( $psNumCols > 2 ) {
  foreach $psLine ( @psLines ) {
      @psCols = split (/\s+/, $psLine, $psNumCols);
      $psLine = $psCols[0] . " " . $psCols[$#psCols];
  }
}

my $defaultNumberProcesses = 1;
if (scalar(@specifiedProcesses) == scalar(@minNumberProcesses)) {
  $defaultNumberProcesses = 0;
}

#foreach $eachSpecifiedProcess (@specifiedProcesses)
for (my $i = 0; $i < scalar(@specifiedProcesses); $i++) {
  $eachSpecifiedProcess = $specifiedProcesses[$i];

  printd("Searching process list for '$eachSpecifiedProcess'...\n");
  $down = 100;
  my @matchLines = grep(/$eachSpecifiedProcess/, @psLines);
  
  if (!$defaultNumberProcesses) {
      if (scalar(@matchLines) < $minNumberProcesses[$i]) {
          printd(
              "Number of $eachSpecifiedProcess processes is less ",
              "than specified number of processes\n"
          );
          $down = 0;
          if ($Do_event eq 'y') {
              NetIQ::Nqext::CreateEvent(
                  $Severity,
                  "Number of $eachSpecifiedProcess processes is less " .
                      "than specified number of processes",
                  $Akpid,
                  $resmsg,
                  $down,
                  "",
                  "",
                  0,
                  0
              );
          }
      }
      else {
          printd("Found processes: @matchLines\n");
      }
  }
  else {
      if (scalar(@matchLines) == 0) {
          printd("Not found.\n");
          $down = 0;
          if ($Do_event eq 'y') {
              NetIQ::Nqext::CreateEvent(
                  $Severity,
                  "$eachSpecifiedProcess is not running",
                  $Akpid,
                  $resmsg,
                  $down,
                  "",
                  "",
                  0,
                  0
              );
          }
      }
      else {
          printd("Found: @matchLines\n");
      }
  }

if ($Do_data eq 'y') {
  my $dynamicLegend = "";
  if($useNQACUtil == 1)
  {
    eval {
      my $ref_dynamicLegend = NetIQ::NQACUtil::NQDynamicLegend->new();
      $ref_dynamicLegend->Initialize("UNIX Process Down",
                                     "Process: $eachSpecifiedProcess",
                                     "UNIX_ProcessDown",
                                     "UNIX",
                                     $resmsg,
                                     "process state",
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

  NetIQ::Nqext::CreateData("ProcessDown/$eachSpecifiedProcess", "Process: $eachSpecifiedProcess^^up-down", $dynamicLegend, $resmsg, $down, "$eachSpecifiedProcess is " . ($down ? "running" : "not running"), 0);
}
}

KS_CLEANUP:

#end of main

printd("Done.\n");
close($DEBUG) if(defined($DEBUG));
]]>
</Script>
</ScriptDef>

