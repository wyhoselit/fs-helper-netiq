<PROLOGUE>
<![CDATA[

]]>
</PROLOGUE>


<KSID>
  <Type>Regular</Type>
  <Name>PICRD_NSMLog_V2</Name>
  <Desc>Monitors an ASCII text file for specific strings and messages logged since the last monitoring  interval(ver: 9.18.1207).</Desc>
  <Version>
    <AppManID>9.18.1207.046</AppManID>
    <KSVerID>1.10</KSVerID>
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
Scans a specified text file for changes since the last interval. After the first interval, an event is raised if the number of lines matching the search criteria exceeds the threshold.  The optional modifier for either the include or exclude filter can include one or more of cgimosx.  The regular expression include and exclude filter files must be one search string per line, while the modifiers should be specified in the appropriate parameters.(NSM Log: v9.18.1207.)</Desc>
  <Param name="$FDR_Log">
    <Desc>Log File Setting</Desc>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$FDR_Filter">
    <Desc>Filter Setting</Desc>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$FDR_Event">
    <Desc>Event Setting</Desc>
    <ReqInput>0</ReqInput>
    <Parent>FDR_Event</Parent>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$FDR_Data">
    <Desc>Data Setting</Desc>
    <ReqInput>0</ReqInput>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$Do_event">
    <Desc>Event? (y/n)</Desc>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_COMBOBOX(y,n)</I_Type>
    <Parent>$FDR_Event</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$Format_ShortMessage">
    <Desc>Short Message:  %all%, %time%, %event%, %alarm%, %job%, %machine%, %jobkey%</Desc>
    <Delim>###</Delim>
    <Range></Range>
    <Unit></Unit>
    <Value>%alarm% | %time% | %jobkey% | %job% | %machine%</Value>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent>$FDR_Event</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="$Format_DetailMessage">
    <Desc>DetailMessage: %all%, %time%, %event%, %alarm%, %job%, %machine%, %jobkey%</Desc>
    <Delim>###</Delim>
    <Value>%all%</Value>
    <ReqInput>0</ReqInput>
    <Parent>$FDR_Event</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$Do_event_if_log_missing">
    <Desc>Event if log missing? (y/n)</Desc>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_COMBOBOX(y,n)</I_Type>
    <Parent>$FDR_Event</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$Do_event_if_file_lists_changed">
    <Desc>Event if log file list changed? (y/n)</Desc>
    <Value>n</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN()</I_Type>
    <Parent>$FDR_Event</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$Do_event_for_each_matching">
    <Desc>Create event for each matching line? (y/n)</Desc>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN()</I_Type>
    <Parent>$FDR_Event</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$Limit_lines">
    <Desc>Do you want to limit the number of matching lines returned? (y/n)</Desc>
    <Delim></Delim>
    <Range></Range>
    <Unit></Unit>
    <Value>n</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN()</I_Type>
    <Parent>$FDR_Event</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="$Max_lines">
    <Desc>Maximum number of matching lines to return</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>9999</Max>
    <Value>9999</Value>
    <Unit>Lines/Event</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN()</I_Type>
    <Parent>$FDR_Event</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$Parse_first_iter">
    <Desc>Parse the log file the first time? (y/n)</Desc>
    <Value>n</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_COMBOBOX(y,n)</I_Type>
    <Parent>$FDR_Event</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$mmEventsEnabled">
    <Desc>Create events for lines generated during maintenance mode? (y/n)</Desc>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN()</I_Type>
    <Parent>$FDR_Event</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$Do_data">
    <Desc>Collect data? (y/n)</Desc>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_COMBOBOX(y,n)</I_Type>
    <Parent>$FDR_Data</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$Logfiles">
    <Desc>File names to parse (full path, UNIX-like shell pattern matching notation and comma-separated)</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>8000</Size>
    <Value>/opt/CA/WorkloadAutomationAE/autouser.BU3/out/event_demon.BU3</Value>
    <ReqInput>1</ReqInput>
    <Parent>$FDR_Log</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter>$File_path</OldParameter>
  </Param>
  <Param name="$MaxLogfiles">
    <Desc>Maximum number of log files to parse (value 0 equals infinite) </Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>100</Max>
    <Value>0</Value>
    <Unit>#</Unit>
    <ReqInput>1</ReqInput>
    <I_Type>I_HIDDEN()</I_Type>
    <Parent>FDR_Log</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$Filter_include">
    <Desc>Filter Combine</Desc>
    <Delim>,</Delim>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN()</I_Type>
    <Parent>$FDR_Filter</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$Include_file">
    <Desc><![CDATA[Optional file with specifying the include filter format: <EVENT>,<ALARM>,<JOB>,<MACHINE>,<CustomMACHINE>,<MESSAGE> ]]></Desc>
    <Delim>###</Delim>
    <Type>String</Type>
    <Size>8000</Size>
    <Range></Range>
    <Unit></Unit>
    <Value>/usr/netiq/AM/data/nsmfilter.csv</Value>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent>$FDR_Filter</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="$Filter_Event">
    <Desc><![CDATA[<EVENT:>]]></Desc>
    <Delim>###</Delim>
    <Range></Range>
    <Unit></Unit>
    <Value></Value>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent>$FDR_Filter</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="$Filter_Alarm">
    <Desc><![CDATA[<Alarm:>Event Type]]></Desc>
    <Delim>###</Delim>
    <Type>String</Type>
    <Size>2048</Size>
    <Range></Range>
    <Unit></Unit>
    <Value></Value>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent>$FDR_Filter</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="$Filter_Job">
    <Desc><![CDATA[<JOB:> (can use Regular expression) ]]></Desc>
    <Delim>###</Delim>
    <Type>String</Type>
    <Size>2048</Size>
    <Range></Range>
    <Unit></Unit>
    <Value></Value>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent>$FDR_Filter</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="$FDR_Machine">
    <Desc>Machine</Desc>
    <Delim>###</Delim>
    <ReqInput>0</ReqInput>
    <Parent>$FDR_Filter</Parent>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$Filter_Machine">
    <Desc><![CDATA[<Machine:> (can Use Regular expression)]]></Desc>
    <Delim>##</Delim>
    <Type>String</Type>
    <Size>1024</Size>
    <Range></Range>
    <Unit></Unit>
    <Value></Value>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent>$FDR_Machine</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="$Machine_Replace_with">
    <Desc>Machine name to replace or add</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>1024</Size>
    <ReqInput>0</ReqInput>
    <Parent>$FDR_Machine</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$Filter_msg">
    <Desc>Filter String</Desc>
    <Delim>#</Delim>
    <ReqInput>0</ReqInput>
    <Parent>$FDR_Filter</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$Filter_include_opt">
    <Desc>Modifier for the regular expression include filter</Desc>
    <Range>cgimosx</Range>
    <Value>i</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN()</I_Type>
    <Parent>$FDR_Filter</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$Filter_exclude">
    <Desc>Regular expression specifying the exclude filter</Desc>
    <Delim>,</Delim>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN()</I_Type>
    <Parent>$FDR_Data</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$Exclude_file">
    <Desc>Optional file with regular expressions specifying the exclude filter</Desc>
    <Type>String</Type>
    <Size>8000</Size>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN()</I_Type>
    <Parent>$FDR_Log</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$Filter_exclude_opt">
    <Desc>Modifier for the regular expression exclude filter</Desc>
    <Range>cgimosx</Range>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN()</I_Type>
    <Parent>$FDR_Filter</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$Event_Eventnumber">
    <Desc>Event Number of Events (y/n)</Desc>
    <Delim></Delim>
    <Range></Range>
    <Unit></Unit>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_COMBOBOX(y,n)</I_Type>
    <Parent>$FDR_Event</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="$Threshold">
    <Desc>Threshold for matching lines</Desc>
    <Delim></Delim>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>99999</Max>
    <Value>0</Value>
    <Unit>#</Unit>
    <ReqInput>1</ReqInput>
    <I_Type>I_HIDDEN()</I_Type>
    <Parent>$FDR_Event</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter>$Th_usage</OldParameter>
  </Param>
  <Param name="$check">
    <Desc>Avoid unix file permission check on monitored log file?</Desc>
    <Delim></Delim>
    <Range></Range>
    <Unit></Unit>
    <Value>n</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX(Yes,y,n)</I_Type>
    <Parent>$FDR_Log</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="$Do_crc">
    <Desc>Validate previously scanned lines with CRC? (y/n)</Desc>
    <Delim></Delim>
    <Range></Range>
    <Unit></Unit>
    <Value>n</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_COMBOBOX(y,n)</I_Type>
    <Parent>$FDR_Log</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="$numLogFiles">
    <Desc>Maximum number of log files to keep</Desc>
    <Delim></Delim>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>9999</Max>
    <Value>10</Value>
    <Unit></Unit>
    <ReqInput>1</ReqInput>
    <I_Type>I_HIDDEN()</I_Type>
    <Parent>$FDR_Log</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="$Sev_thresh">
    <Desc>Event severity level for each event</Desc>
    <Delim></Delim>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>8</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent>$FDR_Event</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter>$Severity</OldParameter>
  </Param>
  <Param name="$Sev_thresh_number">
    <Desc>Severity for match found number</Desc>
    <Delim></Delim>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>30</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>$FDR_Event</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="$Sev_fail">
    <Desc>Event severity level for all other errors</Desc>
    <Delim></Delim>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>40</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent>$FDR_Event</Parent>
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
    <Parent>$FDR_Event</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="$Int_Fail_Sev">
    <Desc>Event severity for internal failure</Desc>
    <Delim></Delim>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>40</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent>$FDR_Event</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="$LogFolder">
    <Desc>Log Folder</Desc>
    <Delim>###</Delim>
    <Range></Range>
    <Unit></Unit>
    <Value> /tmp/nsmlog</Value>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent>$FDR_Event</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="$logmatch">
    <Desc>Enable MATCH log?  (y/n)</Desc>
    <Delim></Delim>
    <Range></Range>
    <Unit></Unit>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_COMBOBOX(y,n)</I_Type>
    <Parent>$FDR_Event</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="$lognotmatch">
    <Desc>Enable NOT MATCH Log? (y/n)</Desc>
    <Delim></Delim>
    <Range></Range>
    <Unit></Unit>
    <Value>n</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_COMBOBOX(y,n)</I_Type>
    <Parent>$FDR_Event</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="$debug">
    <Desc>Enable debugging? (y/n)</Desc>
    <Delim></Delim>
    <Range></Range>
    <Unit></Unit>
    <Value>n</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_COMBOBOX(y,n)</I_Type>
    <Parent>$FDR_Event</Parent>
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
### OrgFilename:  UNIX_AsciiLog.qml
### Filename:  PICRD_NSMLog_V2.qml
### Branch:    9.0
### $Revision: #1 $
###
### UNIX_AsciiLog.qml
###
### Assumptions:
###    - the file is an ascii file
###
###
### UNIX_AsciiLog.qml
###
### A file filter.  Reports the number of lines containing the search strings.
###
### Assumption:
### - the file is an ascii file
### - if the scanned file can be replaced by a larger file,
###     CRC checking will be turned on by the user to determine
###     whether the contents are new or merely appended to the
###     file scanned during the previous iteration.
### - modify detail msg.(N.H_20171220)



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
our $KSName = "NSMLog";
our $resmsg = "UNIX_MachineFolder = $UNIX_MachineFolder";

our ($line,$string_count);
our ($msg, $detail_msg, $iter, $file_pos, $cnt_data,$total_data, %P_file);
our ($dev,$ino,$mode,$nlink,$uid,$gid,$rdev,$size,$atime,$mtime,$ctime,$blksize,$blocks);
our ($error_msg);
our $include_re; #stores regular expression
our $include_op; #will be eval'd later
our $exclude_re; #stores regular expression
our $exclude_op; #will be eval'd later 
our @include_strings = (); # list of regexps
our @exclude_strings = (); # list of regexps
our $include_regex;
our $exclude_regex;
our $job_id = NetIQ::Nqext::GetJobID();
our $g_crc;
our $P_file_name = 'P_file';
our $LogfileName=5;
our $Logfile;
our @logFilenames = ();
our @allLogFilenames = ();
our $_Logfiles;
our @logs;
our $log_list = "LogList";
our $error_msg_file = "";

# NeoAdd

our ($sre, $NeTime, $NeJob, $NeMachine);

# Debug function
our $debug_file_max_size=5000000;    # in bytes
my $DEBUG;
my $MATCHLOG;
my $NOTMATCHLOG;
my $debug_file_name = "$LogFolder/PICRD_$KSName\_$job_id";
my $log_file_name_match = "$LogFolder/FSLog_MatchResult_$KSName\_$job_id";
#my $log_file_name_notmatch = "$LogFolder/FSLog_notmatch_$KSName\_$job_id";


my $current =  localtime();
my $tm = localtime(timelocal(0,0,0,$current->mday,$current->mon,$current->year+1900) - 24*60*60);
our $backupDate = sprintf("%02d%02d%04d",
($tm->mon)+1, $tm->mday, ($tm->year)+1900);

$tm = localtime(timelocal(0,0,0,$current->mday,$current->mon,$current->year+1900));
our $saveDate = sprintf("%02d%02d%04d",
($tm->mon)+1, $tm->mday, ($tm->year)+1900);

our $traceTime = sprintf("%04d%02d%02d_%02d",
 ($current->year)+1900, ($current->mon)+1, $current->mday, $current->hour);
 printd("fsdev: traceTime = $traceTime");
 sub printd {
      if($debug eq 'y' && defined($debug_file_name))
      {
            open($DEBUG, ">>$debug_file_name.$traceTime");
            my $msg = join(" ", @_);
           chomp $msg;
           print $DEBUG "$msg\n";
           
            close($DEBUG);
      }
}
sub logmatch {
      if(defined($log_file_name_match))
      {
      	my $now =  localtime();
            open($MATCHLOG, ">>$log_file_name_match.$traceTime");
            my $msg = join(" ", @_);
            chomp $msg;
            my $startTime = sprintf("%02d:%02d:%02d",
								$current->hour,$current->min,$current->sec);
            my $thisTime = sprintf("%02d:%02d:%02d",
								$now->hour,$now->min,$now->sec);
            print $MATCHLOG "$msg <$thisTime>\n";
           
            close($MATCHLOG);
      }
}

#sub lognotmatch {
#      if($lognotmatch eq 'y' && defined($log_file_name_notmatch))
#      {
#            open($NOTMATCHLOG, ">>$log_file_name_notmatch.$traceTime");
#             my $msg = join(" ", @_);
#            chomp $msg;
#            print $NOTMATCHLOG "$msg\n";
#            close($NOTMATCHLOG);
#      }
#}

if(-d $LogFolder){
	printd("fsdev: LogFolder: $LogFolder exist. ");
}
else
{
#	my $error;
	printd("fsdev: LogFolder: $LogFolder not exist. ");
#	mkdir $LogFolder or  $error = $!;
#	printd("fsdev: Create $LogFolder error: $error");
#	NetIQ::Nqext::CreateEvent ($Sev_fail, "LogFolder: $LogFolder not exist.", $Akpid, $resmsg, 0, "LogFolder: $LogFolder not exist.", "", 0, 0);

	#unless( -d $LogFolder){
	#	die "Error creating LogFolder: $LogFolder; $error";
	#}
}

printd("fsdev: DefaultShort: $Format_ShortMessage");
printd("fsdev: DefaultDetail: $Format_DetailMessage");

if($Filter_Event ne "" || $Filter_Alarm ne "" || $Filter_Job ne "" || $Filter_Machine ne "" || $Filter_msg ne ""){

	$Filter_include = "$Filter_Event,$Filter_Alarm,$Filter_Job,$Filter_Machine,$Machine_Replace_with,$Filter_msg";

printd("fsdev: Filter: $Filter_include");
}
our $useNQACUtil = 1;
eval 'require "NetIQ/NQACUtil.pm"';
if($@)
{
  $useNQACUtil = 0;
}

#Store off some configuration settings we may need when coming out of maintenance mode
#This is necessary because there is no guarantee that these values will be populated
#when these subroutines are called.
sub beforeBlackoutStarts()
{
      #This means maintenance mode was triggered before the first iteration
      if(!defined($Do_crc) || !defined($mmEventsEnabled))
      {
              return;
      }

      my %Settings = ();
      $Settings{Do_crc} = $Do_crc;
      $Settings{mmEventsEnabled} = $mmEventsEnabled;

      our $blackoutSettings = "AsciiLogBlackoutSettings";
      NetIQ::Nqext::ExportHugeData_pl($blackoutSettings, \%Settings);
}

#This will be called when maintenance mode is turned off on this script.  When activated it will update the file sizes,
#modification times and crc information.  The next time this script runs through a normal iteration it will start at the location
#of the file that coincided with the moment maintenance mode ended.
sub afterBlackoutEnds()
{
      our $blackoutSettings = "AsciiLogBlackoutSettings";
      my $settingsVal;
      eval { $settingsVal = NetIQ::Nqext::ImportHugeData_pl($blackoutSettings, 1); };
      if($@ || !defined($settingsVal))
      {
              #If the settings were never exported then the first iteration never ran.  If that is the case
              #then there is no need to mess with the maintenance mode logic since the first iteration will start
              #at the end of the files by default (unless specified by the user)
              return;
      }

      my %Settings = %$settingsVal;
      my $Do_crc = $Settings{Do_crc};
      my $mmEventsEnabled = $Settings{mmEventsEnabled};

      #Don't change anything if the customer wants events based off data generated during maintenance mode.
      if($mmEventsEnabled eq "y")
      {
              return;
      }

      my @logFiles = &getLastLogFiles();
      for my $logFile (@logFiles)
      {
              my ($dev,$ino,$mode,$nlink,$uid,$gid,$rdev,$size,$atime,$mtime,$ctime,$blksize,$blocks) = stat($logFile);
              my %P_File = ();
              my $p_val;

              $logFile =~ s/\//_/g;

              # old versions of Nqext throw an exception when the file is missing
              eval { $p_val = NetIQ::Nqext::ImportHugeData_pl($logFile, 1); };
              if ($@ || !defined($p_val)) 
              {
                      next;
              }

              %P_file = %$p_val;
              my $old_position = $P_file{size};
              my $initcrc = $P_file{crc};
              
              #Reset values in the event the file was truncated or replaced
              if($size < $P_File{size} || $mtime < $P_File{mtime})
              {
                      $old_position = 0;
                      $initcrc = 0;
              }

              $P_file{mtime} = $mtime;
              $P_file{size} = $size;
              $P_file{crc} = getCRC($old_position, $size - $old_position, $initcrc, $Do_crc eq "y");

              NetIQ::Nqext::ExportHugeData_pl($logFile, \%P_file);    
      }
}

sub logFile
{
open (LOGFILE,">>$LogfileName") or die " Could not Create Log File $LogfileName for writing $! \n";
print LOGFILE "@_";
close(LOGFILE);
}

sub logFileRotate
{
      $LogfileName = shift;
      if (! -e $LogfileName ) {
      open LOG, "> $LogfileName" or die "Could not Create Log File $LogfileName for writing $! \n";
      close LOG;
      return;
  }
  for (my $i = $numLogFiles; $i>=0; $i--) {
      my @temp = split(/\./, $LogfileName);
      my $extension = pop(@temp);
      my $filename  = join('.', @temp);
      my $toCheck = $filename . '_' . $i . '.' . $extension;
      if ( -e $toCheck ) {
          my $counter = $i + 1;
          my $moveto = $filename .'_'. $counter . '.' . $extension;
          rename $toCheck, $moveto;
      }
      elsif ($i == 0 ) {
          my $moveto = $filename . '_' . '1' . '.' . $extension;
          rename $LogfileName, $moveto;
          open LOG, "> $LogfileName" or die "Could not Create Log File $LogfileName for writing $! \n";
          close LOG;
      }
  }
}

sub readIncludeFiltersFile
{
  # Read in search strings from file
  if (-e "$Include_file") {
      # Ensure search string file is of proper type
      if (!(-f "$Include_file")) {
          printd("readIncludeFiltersFile: Cannot open $Include_file -- not a plain file");
          NetIQ::Nqext::CreateEvent ($Sev_fail, "Cannot open $Include_file -- not a plain file.", $Akpid, $resmsg, 0, "", "", 0, 0);
          return 0;
          }
      if (!(-r "$Include_file")) {
          printd("readIncludeFiltersFile: Cannot open $Include_file -- file not readable.");
          NetIQ::Nqext::CreateEvent ($Sev_fail, "Cannot open $Include_file -- file not readable.", $Akpid, $resmsg, 0, "", "", 0, 0);
          return 0;
      }
      if (!open (FILE, $Include_file)) {
          close FILE;
          unless ( $Include_file =~ /.*\.\d{8}$/ ){
	          printd("readIncludeFiltersFile: Cannot open $Include_file.");
	          NetIQ::Nqext::CreateEvent ($Sev_fail, "Failed to open the file $Include_file.", $Akpid, $resmsg, 0, "", "", 0, 0);
	      }
          return 0;
      }

      # File is open, now read in strings line-by-line
      $string_count = 0;
      while (defined($line = <FILE>)) {
          $line =~ s/\r//;
          chomp($line);
          if ($line ne "") {
          	 if(substr($line, 0, 1) ne chr(35)) {
          	 #if($str !~ /^#/)
              	$include_strings[$string_count] = $line;
              	printd("fsdev:readIncludeFiltersFile: Search string $string_count found: $include_strings[$string_count]");
              	$string_count += 1;
              }
          }
      }
      close FILE;
      printd("readIncludeFiltersFile: Search strings now all read!"); 
  } else {
      # File containing search strings doesn't exist; raise event and exit
      $error_msg = "The file containing the search strings specified does not exist: $Include_file.";
      printd("readIncludeFiltersFile: $error_msg");
      
      if ($Do_event eq "y") {
      	#backup file skip event
      		unless ( $Include_file =~ /.*\.\d{8}$/ ){
 	          NetIQ::Nqext::CreateEvent($Sev_fail, "File not found: $Include_file", $Akpid, $resmsg, 0, $error_msg, "", 0, 0); 
      		}
      }   
      return 0;
  }
  return 1;
}

sub readExcludeFiltersFile
{
# Read in exclude strings from file
  if (-e "$Exclude_file") {
      # Ensure exclude string file is of proper type
      if (!(-f "$Exclude_file")) {
          printd("readExcludeFiltersFile: Cannot open $Include_file -- not a plain file");
          NetIQ::Nqext::CreateEvent ($Sev_fail, "Cannot open $Exclude_file -- not a plain file.", $Akpid, $resmsg, 0, "", "", 0, 0);
          return 0;
      }
      if (!(-r "$Exclude_file")) {
          printd("readExcludeFiltersFile: Cannot open $Include_file -- file not readable.");
          NetIQ::Nqext::CreateEvent ($Sev_fail, "Cannot open $Exclude_file -- file not readable.", $Akpid, $resmsg, 0, "", "", 0, 0);
          return 0;
      }
      if (!open (FILE, $Exclude_file)) {
          close FILE;
          unless ( $Exclude_file =~ /.*\.\d{8}$/ ){
         	 printd("readExcludeFiltersFile: Cannot open $Include_file.");
          	NetIQ::Nqext::CreateEvent ($Sev_fail, "Failed to open the file $Exclude_file.", $Akpid, $resmsg, 0, "", "", 0, 0);
          }
          return 0;
      }
  
      # File is open, now read in strings line-by-line
      $string_count = 0;
      while (defined($line = <FILE>)) {
          $line =~ s/\r//;
          chomp($line);
          if ($line ne "") {
              $exclude_strings[$string_count] = $line;
              printd("readExcludeFiltersFile: Exclude string $string_count found: $exclude_strings[$string_count]");
              $string_count += 1;
          }
      }
      close FILE;
      printd("\nreadExcludeFiltersFile: Exclude strings now all read!");
  }else {
      # File containing search strings doesn't exist; raise event and exit
      $error_msg = "The file containing the search strings specified does not exist: $Exclude_file.";
      printd("readExcludeFiltersFile: $error_msg");
      if ($Do_event eq "y") {
	      unless ( $Exclude_file =~ /.*\.\d{8}$/ ){
          	NetIQ::Nqext::CreateEvent($Sev_fail, "File not found: $Exclude_file", $Akpid, $resmsg, 0, $error_msg, "", 0, 0); 
          }
      }   
      return 0;
  }
  return 1;
}
sub readFiles
{
  if ($Include_file ne "") {
      if(!readIncludeFiltersFile()) {
          printd("readFiles: Error on readIncludeFiltersFile");
          return 0;
      }
  }
  if ($Exclude_file ne ""){
      if(!readExcludeFiltersFile()){
          printd("readFiles: Error on readExcludeFiltersFile");
          return 0;
      }
  }
  return 1;
}

sub parseFile
{          
  my $init_crc = $g_crc;
  my $starting_file_pos = $file_pos;

  my $matches_limit = ($Do_event_for_each_matching eq "n")?9999:99; 
  # Reset count and detail msg for found strings
  printd("parseFile: Resetting string count and detail msg");
  $cnt_data = 0;  # increment # of matches found
  $total_data = 0;  # increment # of lines
  $detail_msg = "";
  mkpath("$ENV{'NQMAGT_HOME'}/log/ascii/");
  $LogfileName = File::Spec->catdir("$ENV{'NQMAGT_HOME'}/log/ascii/", "ascii_$job_id.log");

  if ($mtime != $P_file{mtime}) {
      printd("parseFile: parseFile mtime=$mtime, P_file[mtime]=$P_file{m_time} ...");
      # Scan file to see if something has been changed
      if (seek (F, $file_pos, 0) ) {  # see note below
          printd("parseFile: Now starting search in the logfile at offset $file_pos ...");
          while (defined($msg = <F>)) {
                      ##To control CPU Spike introruced sleep a second every 16383 lines of parsing.
                      sleep(1) if (($. & 0x3FFF) == 0x3FFF);
#printd("fsdev: line: $msg");
			  chomp($msg); #remove new line
			  $total_data++;
              my $match_found = 0; # set to 1 if inclusion matched, set back to 0 if exclusion matched
              # Execute search based on each search string    

              my $index;
              my $Format_Short = $Format_ShortMessage;
              my $Format_Detail = $Format_DetailMessage;
              my $Machine_Replace_with ="";
              my $Job_key = "";
              my $matchrule;
              printd("fsdev: ******** Starting per string search through $Logfile********");
              for ($index = 0; $index < @include_strings; $index++) {
                  # Initialize regular expression variables      
                  printd("fsdev: Doing search for string: $include_strings[$index] .......");
                  #$Filter_include = "$Filter_Event,$Filter_Alarm,$Filter_Job,$Filter_Machine,$Machine_Replace_with,$Filter_msg,$Format_ShortMessage,$Format_DetailMessage"
					# split input format  $include_strings[$index]
					my ($f_event,$f_alarm,$f_job,$f_machine,$m_Replace_with,$filter_msg,$format_ShortMessage,$format_DetailMessage) = split (/,/,$include_strings[$index]);
					#trim $str =~ s/^\s+|\s+$//g
					my $filter = "";
					if(length($f_event)){
						$filter = "EVENT: $f_event";
					}
					if(length($f_alarm)){
						$filter .= ".*ALARM: $f_alarm";
					}
					if(length($f_job)){
						$filter .= ".*JOB: $f_job";
					}
					if(length($f_machine)){
						$filter .= ".*MACHINE: $f_machine";
					}
					if(length($filter_msg)){
						$filter .= ".*$filter_msg";
					}
					

                  # split input format 
                  $include_re = "/$filter/$Filter_include_opt";
                  $include_op = '($msg =~ ' . $include_re . ') ? 1 : 0';
                  printd("fsdev: include code about to test: $include_op");
                  if ((eval $include_op) == 1) {
                      #printd("fsdev: Match found.......$msg , checking exclusion filters");
                      $match_found = 1;
                      my $index2;
                      for($index2 = 0; $index2 < @exclude_strings; $index2++) {
                          $exclude_re = "/$exclude_strings[$index2]/$Filter_exclude_opt";
                          $exclude_op = '($msg =~ ' . $exclude_re . ') ? 1 : 0';
                          printd("fsdev: Exclude code about to test: $exclude_op");
                          if ((eval $exclude_op) == 1) {
                              printd("fsdev: Exclusion match found $exclude_re");
                              $match_found = 0;
                              last;             # only one exclusion filter needs to match to quit checking
                          }
                      }
                      if(length($m_Replace_with)){
						$Machine_Replace_with = $m_Replace_with;
						}
						if(length($format_ShortMessage)){
							$Format_Short = $format_ShortMessage;
						}
						if(length($format_DetailMessage)){
							$Format_Detail = $format_DetailMessage;
						} 
						$Job_key = $f_job;
                      $matchrule = $include_strings[$index];
                      #if match_found exit for
                      last;
                  } # if ((eval $include_op)
              } #for ($index = 0
              #printd("fsdev: Format_Short: $Format_Short");
              #printd("fsdev: Format_Detail: $Format_Detail");
                 
                 
=old
              
			#printd("include_regex: $msg: $include_regex \n");
			#http://www.perlmonks.org/?node_id=1191670
			#If you're looking for in-line control of case insensitivity, use  (?i) to turn it on;  (?-i) turns it off. See  (?imsx-imsx)
			
              if(defined($include_regex) && $msg =~ /$include_regex/)
              {
                printd("parseFile: Match found.......$msg , checking exclusion filters");
                $match_found = 1;
                if(defined($exclude_regex) && $msg =~ /$exclude_regex/)
                {
                  printd("parseFile: Exclusion match found");
                  $match_found = 0;
                }
              } #if(defined($include_regex)
=cut

              if ($match_found == 1){

               if( $logmatch eq 'y' ){
               		logmatch("[m]$msg;$matchrule");
				}
                  # dos carriage returns cause the merged message to be
                  #   truncated in the MS, so we'll strip them
                  $msg =~ s/\cM//;
                  $msg =~ s/[\[\]]//gi;
                  
                  #NOte: check machine replace
                  #if(defined($Machine_Replace_with) && length($Machine_Replace_with)){                 	
                  	#Replace Machine to user fill string
                 # 	if($msg =~ /Machine: /i){
                 # 		$msg =~ s/MACHINE: \w+/MACHINE: $Machine_Replace_with/gi; 
                 # 	}
                 # 	else{
                  		# add Machine:
                 # 		$msg = "$msg    MACHINE: $Machine_Replace_with";
                 # 	}
                 # }#if(defined($Machine_Replace_with)
                  #Neo: get key date from msg(need check. 20171213)
                  #$NeTime = "No Data";
				  #$NeJob = "No Data";
				 # $NeMachine = "No Data";	
				  
                  #$sre = '^(\S+\s+\S+)+.+\s+JOB:+\s+(\S+)+\s+MACHINE:+\s+(\S+).*';
				#	if ($msg =~ /$sre/) 
				#	{
				#		$NeTime = $1;
				#		$NeJob = $2;
				#		$NeMachine = $3;		
				#	}#if ($msg =~ /$sre/)                   
                  
                  $cnt_data++;
                  
=old
                  if ($Limit_lines eq "n") {
                    if ($cnt_data < $matches_limit) { 
                      $detail_msg .= $msg;  #appended only if none of the exclusion filters matches
                     }
                     else {
                        if ($cnt_data == ($matches_limit + 1)) {
                         if ($Do_event_for_each_matching eq "y")
                         {
                           $detail_msg = $msg;
                         }
                         $detail_msg .= "\n\n\n Full results  are located at $LogfileName on ".hostname();
                         logFileRotate($LogfileName);
                         logFile($detail_msg);
                         logFile($msg);
                        }
                         else {
                         logFile($msg);
                        } 
                    }
                  }#if ($Limit_lines eq "n
                  elsif ($Max_lines >= $cnt_data){
                    $detail_msg .= $msg;  #appended only if none of the exclusion filters matches
                  }#elsif ($Max_line
                  printd("parseFile: $msg added");
=cut
                  #create an event for each matching
                  if (($Do_event_for_each_matching eq "y"))	# && $detail_msg)
                  {
                 	 #https://www.perlmonks.org/?node_id=694325
                  	my %logVal =  $msg =~ m[(\S+)\s*:\s*(\S+)]g;
                  	if($msg =~ /^(\S+\s\S+)/) { $logVal{TIME} = $1;}   
					if(length($Machine_Replace_with)) { $logVal{MACHINE} = $Machine_Replace_with; }
					$logVal{JOBKEY} = $Job_key;
                  	# https://stackoverflow.com/questions/843542/how-can-i-efficiently-handle-multiple-perl-search-replace-operations-on-the-same
			          for ($Format_Short){
			            s/%all%/$msg/g;
			            s/%time%/$logVal{TIME}/g;
			            s/%event%/$logVal{EVENT}/g;
			            s/%alarm%/$logVal{ALARM}/g;
			            s/%job%/$logVal{JOB}/g;
			            s/%jobkey%/$logVal{JOBKEY}/g;			            
			            s/%machine%/$logVal{MACHINE}/g;
			          }
			          for ($Format_Detail){
			            s/%all%/$msg/g;
			            s/%time%/$logVal{TIME}/g;
			            s/%event%/$logVal{EVENT}/g;
			            s/%alarm%/$logVal{ALARM}/g;
			            s/%job%/$logVal{JOB}/g;
			            s/%jobkey%/$logVal{JOBKEY}/g;			            
			            s/%machine%/$logVal{MACHINE}/g;
			          }

                    #my $each_detail_msg = "$Filter_Alarm | $NeTime | $Filter_Job | $NeJob | $NeMachine";
					
					# Neo modified by NH. (2017/12/12)
                    # $detail_msg = "Alarm: $Filter_Alarm\nJOB: $Filter_Job \nMACHINE: $Filter_Machine\nMachine Replace: $Machine_Replace_with\nThe following line matched \n" . $detail_msg ."\nLogFile: $Logfile";
                    NetIQ::Nqext::CreateEvent($Sev_thresh, $Format_Short, $Akpid, $resmsg, $cnt_data, $Format_Detail, "", 0, 0);
					printd("fsdev: createEvent: short Message: $Format_Short");
					printd("fsdev: createEvent: detail Message: $Format_Detail");
                  }#if (($Do_event_for_each_matching
              }
              else
              {
            	if($lognotmatch eq 'y'){
					logmatch("[nm]$msg");
				}
              }
          }#while (defined($msg = <F>)) {
          $file_pos = tell( F );
          printd("parseFile: Ending search in the logfile at offset $file_pos...");
      }#if (seek (F, $file_pos, 0) )

          # recompute the CRC to include the new part of the file
      $g_crc = getCRC( $starting_file_pos, $size - $starting_file_pos,
                      $init_crc, $Do_crc eq "y" );
      if ( !defined $g_crc ) {
          NetIQ::Nqext::CreateEvent ($Sev_fail, "Perl module String::CRC32 is unavailable.", $Akpid, $resmsg, 0, 
                          "Please install String::CRC32 or set the \n\"Validate previous data with CRC?\" parameter to \"n\"",
                      "", 0, 0);
          return 0;
      }# if ( !defined $g_crc ) {
  }# if ($mtime != $P_file{mtime}) {

  printd("parseFile: Ending search in the logfile at offset $file_pos...");
  return 1;
}#sub parseFile

#Remove log filename from @logFilenames
#input: log filename
sub removeLogFilenameFromList
{
my $element = shift @_; 
printd ("removeLogFilenameFromList: >@logFilenames<");
foreach my $index (0 .. $#logFilenames) {
  if ($logFilenames[$index] eq $element)
  {
    splice (@logFilenames, $index, 1);
    printd ("removeLogFilenameFromList: removed $element from >@logFilenames<");
  }
}
}
# check a $Logfile availability
sub checkFile
{
 printd("checkFile: Checking file $Logfile...");
 if(!($check eq 'y')){
  if (!(-e "$Logfile")) {
    printd("checkFile: file $Logfile does not exist");
    # Log file doesn't exist; raise event and exit
    $error_msg = "The log file specified does not exist: $Logfile.";
    if ($Do_event_if_log_missing eq "y") {
	    unless ( $Logfile =~ /.*\.\d{8}$/ ){
    	  NetIQ::Nqext::CreateEvent($Sev_fail, "File not found: $Logfile", $Akpid, $resmsg, 0, $error_msg, "", 0, 0); 
  		}
    }
    #unless ( $Logfile =~ /.*\.\d{8}$/ ){
	    removeLogFilenameFromList($Logfile);
    #}
    return 0;
  }
  if (!(-T "$Logfile")) {
          NetIQ::Nqext::CreateEvent ($Sev_fail, "Cannot open $Logfile -- not an ASCII text file.", $Akpid, $resmsg, 0, "", "", 0, 0);
          printd("checkFile:file $Logfile is not an ASCII file");
          removeLogFilenameFromList($Logfile);
          return 0;
  }
  if (!(-f "$Logfile")) {
          printd("checkFile:file $Logfile is not an plan file");
          NetIQ::Nqext::CreateEvent ($Sev_fail, "Cannot open $Logfile -- not a plain file.", $Akpid, $resmsg, 0, "", "", 0, 0);
          removeLogFilenameFromList($Logfile);
          return 0;
  }
}
  return 1;
}
sub openLogFile
{
if (!open (F, $Logfile)) {
    close F;
    unless ( $Logfile =~ /.*\.\d{8}$/ ){
    	NetIQ::Nqext::CreateEvent ($Sev_fail, "Failed to open the file $Logfile.", $Akpid, $resmsg, 0, "$@", "", 0, 0);
    }
    	removeLogFilenameFromList($Logfile);
    
    return 0;
}
return 1;
}

sub initializePersistentFile
{
if ( $Parse_first_iter eq 'y' ) {
  printd("initializePersistentFile: Parsing initial content of the log file.");
  $file_pos = 0;
  $P_file{mtime} = 0;
  $P_file{size} = 0;
  $P_file{crc} = 0;
}
else {
  printd("initializePersistentFile: The initial content of the log file is ignored.");
  $file_pos = $size;
  $P_file{mtime} = $mtime;
  $P_file{size} = $size;
  $P_file{crc} = getCRC( 0, $P_file{size}, 0, $Do_crc eq "y" );
  $g_crc = $P_file{crc};
}
NetIQ::Nqext::ExportHugeData_pl($P_file_name, \%P_file); # this takes care of creating the directory for the next line
}

#############################################################################
# sub locateFileMarker{
#    sets the global variable $file_pos to the position of the next byte to be
#    scanned.   The position will either be 0 (the start of the file), the
#    size of the file (so that no additional scanning will take place this
#    iteration), or a position previous exported in ExportHugeData_pl().
#
#    returns 1 if successful, undef otherwise.
#
#############################################################################
sub locateFileMarker
{
  ($dev,$ino,$mode,$nlink,$uid,$gid,$rdev,$size,$atime,$mtime,$ctime,$blksize,$blocks) = stat(F);

  my $my_crc;
  my $eval_msg;
  my $p_val;
  my $_logfile;
  my $found_new = 0;
  my $nlf = shift;
  my @new_log_files = @$nlf;

  $g_crc = 0;
  %P_file = undef;

	printd( "P_file_name: $P_file_name" );
  # old versions of Nqext throw an exception when the file is missing
  eval { $p_val = NetIQ::Nqext::ImportHugeData_pl($P_file_name, 1); };
  if ( $@ ) {
      printd( "locateFileMarker: NetIQ::Nqext::ImportHugeData_pl($P_file_name) produced: $@" );
      $eval_msg = $@;
  }
  elsif ( defined($p_val) ) {
      printd( "locateFileMarker: p_val is defined" );
      %P_file = %$p_val;
      while( my( $key, $value ) = each %P_file ){
    		printd("fsdev: $P_file_name=> $key: $value" );
		}

  }
  #identify new logfiles
  foreach (@new_log_files)
  {
    $_logfile = $_;
    $_logfile =~ s/\//_/g;
    if ($_logfile eq $P_file_name)
    {
      $found_new = 1;
      printd("locateFileMarker: Found new logfile: $_");
      last;
    }
  }

  if ( $iter == 1 || $found_new) {
    # need to check out if this is really the first iteration 
    # of this job, or if the agent may have been warm-started 
    # after a crash or something
    if ( !defined( $p_val) ) {
      printd("locateFileMarker: No persistence file found.");
      
      initializePersistentFile();
    } 
    else { 
      # now we know that the ascii log job was already monitoring
      #   a file, and know to not necessarily start at the beginning 
      #   should the agent warmstart
      printd("locateFileMarker: persistence file exists, so this must be a restart");
    }
  }
  elsif ( !defined( $p_val) || $eval_msg ) {
      # still want to let everyone know which file is missing, so if we're
      #   using the updated PM that doesn't throw exeptions for a missing
      #   file, then we need to retrieve the file name. 
        if ( !$eval_msg ) {
            my $filename = NetIQ::Nqext::GetDataFileName($P_file_name);
            $eval_msg = "Couldn't open persistence file\n$filename\n";
        }
        printd("locateFileMarker: Error: No persistence file during iteration $iter." );
        NetIQ::Nqext::CreateEvent ($Sev_fail, "Persistence file not found.", $Akpid, $resmsg, 0, 
                "Error detected in script:\n\n$eval_msg\n" .
                "during iteration $iter.  Trying to automatically recover\n" .
                "by checking the file content from the beginning.",
                "", 0, 0);

        printd("locateFileMarker: Trying to recover by parsing the file from start.");
      $file_pos = 0;
      $P_file{mtime} = 0;
      $P_file{size} = 0;
      $P_file{crc} = 0;
      NetIQ::Nqext::ExportHugeData_pl($P_file_name, \%P_file); # this takes care of creating the directory for the next line
  }        
  else {
      printd( "locateFileMarker: from file: mtime = $P_file{mtime}; size = $P_file{size}; crc = $P_file{crc}" );
  }

#    ENG243139
#    if ( $size < $P_file{size} || $mtime < $P_file{mtime} ||
#                ( $size == $P_file{size} && $mtime != $P_file{mtime} )) {
   if ( $size < $P_file{size} || $mtime < $P_file{mtime}){                
      # file is truncated or re-created or time skew.  re-scan from the start.
      printd( "locateFileMarker: Starting from beginning of file.\n" .
              "locateFileMarker> New file modified time and size vs. old:\n" .
              "locateFileMarker> $mtime, $size\n" .
              "locateFileMarker> $P_file{mtime}, $P_file{size}, crc=$P_file{crc}" );
      $file_pos = 0;
  }
  elsif ( $P_file{mtime} == $mtime && $size == $P_file{size} ) {
      printd( "locateFileMarker: same file mod time = $mtime and size = $size.  Done." );
      $g_crc = $P_file{crc};
      $file_pos = $size;
  } else {
      $my_crc = getCRC( 0, $P_file{size}, 0, $Do_crc eq "y" );

      if ( !defined $my_crc ) {
          NetIQ::Nqext::CreateEvent ($Sev_fail, "Perl module String::CRC32 is unavailable.", $Akpid, $resmsg, 0, 
                      "Please install String::CRC32 or set the \n\"Validate previous data with CRC?\" parameter to \"n\"",
                      "", 0, 0);
          return 0;
      }

      if ( $my_crc == $P_file{crc} && $my_crc != -1 ) {
          $file_pos = $P_file{size};
          $g_crc = $my_crc;
          printd( "locateFileMarker: CRC's match ($g_crc).\n" .
                  "locateFileMarker> Starting from file position $file_pos.\n" .
                  "locateFileMarker> New file modified time and size vs. old:\n" .
                  "locateFileMarker> $mtime, $size\n" .
                  "locateFileMarker> $P_file{mtime}, $P_file{size}" );

      }
      else { # CRC's don't match so start of file has changed
          $file_pos = 0;
          printd( "locateFileMarker: CRC's don't match.  ($my_crc != $P_file{crc}). " .
                      "Starting from beginning." );
          $g_crc = 0;
      }
  }

  return 1;
}

#############################################################################
# getCRC()
# compute the CRC for the specified range of the file opened as filehandle F.
# Requires String::CRC32 module, so returns undef as error code if not 
# available and arg3 is true
#
# Expects FILEHANDLE F to be already open 
#  arg0: int file offset to read from
#  arg1: int bytes to compute
#  arg2: CRC initial value
#  arg3: if false, then return 1 instead of computing CRC
#############################################################################
sub getCRC
{
  my $file_offset = $_[0];
  my $bytes_left = $_[1];
  my $mycrc = $_[2];
  my $want_crc = $_[3];

  my $buf_len = 4096;
  my $buf;
  my ($total_read, $bytes_read, $read_len);

  if ( ! $want_crc ) {
      return 1;
  }
  
  eval { require String::CRC32; };
  if ($@) {
      printd( "getCRC: Couldn't load String::CRC32.  Bailing..." );
      return undef;
  }

  seek F, $file_offset, 0;

  printd( "getCRC: getCRC offset=$file_offset, num_bytes=$bytes_left, start_crc=$mycrc" );
  for ( ; $bytes_left > 0; $bytes_left -= $bytes_read ) {
      $read_len = ($buf_len >= $bytes_left) ? $bytes_left : $buf_len;
      if ( ($bytes_read = read( F, $buf, $read_len )) != $read_len ) {
          printd( "getCRC: Couldn't determine CRC.  Read only $bytes_read of $read_len");
          seek F, 0, 0;
          return -1;
      }
      $mycrc = String::CRC32::crc32( $buf, $mycrc ); 
  }

  printd( "getCRC: getCRC($_[0],$_[1],$_[2]) is returning crc=$mycrc" );
  return $mycrc;
}

sub checkParams{
  if( ($Filter_include eq "") and ($Include_file eq "") ){
          NetIQ::Nqext::CreateEvent ($Sev_fail, "No regular expression or file with regular expressions was provided", $Akpid, $resmsg, 0, "", "", 0, 0);
          return 0;
  }
  return 1;
}
# return the last saved list of log files
sub getLastLogFiles
{
my $import_d;
my @last_log_file_names = ();
eval { $import_d = NetIQ::Nqext::ImportHugeData_pl($log_list, 1); };
if ( $@ ) {
  printd( "getLastLogFiles: NetIQ::Nqext::ImportHugeData_pl($log_list) produced: $@" );
}
elsif ( defined($import_d) ) {
  printd( "getLastLogFiles: import_d is defined: @$import_d" );
  @last_log_file_names = @$import_d;
}
return @last_log_file_names;
}

sub listDifference
{
my $l = shift;
my @list1 = @$l;
my $l = shift;
my @list2 = @$l;
return grep!${{map{$_,1}@list1}}{$_},@list2;
}


sub checkFileChanges
{
my @last_log_file_names = ();
my @deleted_log_files = ();
my @new_log_files = ();
$error_msg = "";

if ($iter != 1) {
  @last_log_file_names = getLastLogFiles();
  @deleted_log_files = listDifference(\@allLogFilenames, \@last_log_file_names);
  @new_log_files     = listDifference(\@last_log_file_names,\@allLogFilenames);
  if (@deleted_log_files)
  {
    $error_msg = "The following files have been deleted:\n";
    foreach (@deleted_log_files)
    {
      $error_msg = $error_msg.$_."\n";
      printd( "checkFileChanges: There is no log file: $_" );
      # need to persist something so that it doesn't break later.
      $P_file{size} = 0;
      $P_file{mtime} = 0;
      $P_file{crc} = 0;
      $P_file_name = $_;
      $P_file_name =~ s/\//_/g;
      NetIQ::Nqext::ExportHugeData_pl($P_file_name, \%P_file);
    }
    printd ("checkFileChanges: deleted_log_files: @deleted_log_files");
    $error_msg = $error_msg."\n";
  }

  if (@new_log_files)
  {
    $error_msg = $error_msg."The following files have been added:\n";
    foreach (@new_log_files)
    {
      $error_msg = $error_msg.$_."\n";
    }
    printd ("checkFileChanges: new_log_files: @new_log_files");
  }

  if ($error_msg)
  {
    if (($iter > 1 ) && ($Do_event_if_file_lists_changed eq "y"))
    {
      NetIQ::Nqext::CreateEvent($Sev_fail, "The list of files has changed", $Akpid, $resmsg, 0, $error_msg, "", 0, 0); 
    }
    #save the list of log file names
    printd ("checkFileChanges: exporting log file names key : $log_list : >@allLogFilenames<");
    NetIQ::Nqext::ExportHugeData_pl($log_list, \@allLogFilenames);
  }
}
else
{
  #save the list of log file names
  printd ("checkFileChanges: exporting log file names key : $log_list (1st iteration): >@allLogFilenames<");
  NetIQ::Nqext::ExportHugeData_pl($log_list, \@allLogFilenames);
}


}

sub processLogFiles
{
my @last_log_file_names = getLastLogFiles();
my @new_log_files = listDifference (\@last_log_file_names, \@logFilenames);
foreach $Logfile (@logFilenames)
{
  $P_file_name = $Logfile;
  $P_file_name =~ s/\//_/g;
  printd ("processLogFiles: P_file_name: $P_file_name");
  printd ("processLogFiles: Logfile = $Logfile");

  if(openLogFile())
  {
    if ( !locateFileMarker(\@new_log_files) ) {  # find out where to monitor from
        goto end;
    }
    if ( !parseFile() ) { #check each new line of the logfile against the regexps
        goto end;
    }

    # Collect data if necessary
    if ($Do_data eq "y") {
      my $dynamicLegend = "";
      if($useNQACUtil == 1)
      {
        eval {
          my $ref_dynamicLegend = NetIQ::NQACUtil::NQDynamicLegend->new();
          $ref_dynamicLegend->Initialize("Number of Events",
                                             "",
                                             "PICRD_$KSName",
                                             "UNIX",
                                             $resmsg,
                                             "regexp matches",
                                             "",
                                             "");
          $dynamicLegend = $ref_dynamicLegend->AsXML();
          printd ("processLogFiles: dynamicLegend $dynamicLegend");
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
	  $detail_msg = "The number of matches found = $cnt_data/$total_data;";
      my $event_msg = "Number of Events in $Logfile";
      NetIQ::Nqext::CreateData ("$Logfile",$event_msg,$dynamicLegend,$resmsg,$cnt_data,$detail_msg,0);
	  
    }

    # Raise events for matches
    #if (($cnt_data > $Threshold) && ($Do_event eq "y") && ($Do_event_for_each_matching eq "n")) {
    #    if (($Limit_lines eq "y") &&
   ##         ($cnt_data > $Max_lines)) {
   #         my $numSuppressed = $cnt_data - $Max_lines;
   #         $detail_msg .= "\n$numSuppressed additional line(s) suppressed.";
   #     }
	#if ( ($Threshold > 0) && ($cnt_data > $Threshold) && ($Do_event eq "y") )
	if($Event_Eventnumber eq "y" && $cnt_data > 0) #&& $total_data > 0)
	{
        $detail_msg = "The number of matches found = $cnt_data/$total_data;"; # . $detail_msg;
        NetIQ::Nqext::CreateEvent($Sev_thresh_number, "# $cnt_data found in $Logfile", $Akpid, $resmsg, $cnt_data, $detail_msg, "", 0, 0);
    }
    #if (($Do_event_for_each_matching eq "y") && ($Limit_lines eq "y") && ($cnt_data > $Max_lines))
    #{
    #  my $numSuppressed = $cnt_data - $Max_lines;
    #  $detail_msg = "$numSuppressed additional event(s) with matching line suppressed.";
    #  NetIQ::Nqext::CreateEvent($Sev_thresh, "Event(s) suppressed", $Akpid, $resmsg, $cnt_data, $detail_msg, "", 0, 0);
    #}
    # Close file and update persistent file size and modification times in repository
    close F;
    $P_file{size} = $size;
    $P_file{mtime} = $mtime;
    $P_file{crc} = $g_crc;

    printd( "processLogFiles: Exporting: size = $size, mtime = $mtime, CRC = $g_crc");
    NetIQ::Nqext::ExportHugeData_pl($P_file_name, \%P_file);
    #if() not backup file
    unless ($P_file_name =~ /.*\.\d{8}$/ ){
    	my $LogfileDate = "$Logfile.$saveDate";
    	printd( "fsdev: processLogFiles: check file $LogfileDate");
    	
    	if (!(-e "$LogfileDate")) {
    		
    		my $P_file_name_date = "$P_file_name.$saveDate";
    		printd( "fsdev: processLogFiles: $P_file_name_date save info with date");
    
    		NetIQ::Nqext::ExportHugeData_pl($P_file_name_date, \%P_file);
    	}
    }
  }
}
}

sub isFileACLEnabled
{
my $filename = shift;
printd( "$KSName: Checking file open access for $filename");

my $status = 0;
if (open (FH, $filename)) {
  printd( "$KSName: File open check was successfull");
  $status = 1;
}
close FH;

printd( "$KSName: open access result : $status");
return $status;
}

# begin main logic
printd( "\n$KSName: -------------------------" );
printd( "$KSName: Beginning the main logic." );

# Log the date/time and iteration
$iter = NetIQ::Nqext::IterationCount();
printd( "$KSName: Iteration $iter");
printd ("$KSName: \$useNQACUtil = $useNQACUtil");
if ( $debug eq 'y') {
  # try to keep the log file < max_desired_size
  ($dev,$ino,$mode,$nlink,$uid,$gid,$rdev,$size,$atime,$mtime,$ctime,$blksize,$blocks) = stat($debug_file_name);
  if ( $size > $debug_file_max_size ) {
      printd( "$KSName: Rotate log file.  Current size = $size.  " . "Max size = $debug_file_max_size" );
      rename( $debug_file_name, "$debug_file_name.bak" );   # ignoring errors
      close($DEBUG) if(defined($DEBUG));
      undef($DEBUG);
      printd( "$KSName: Rotated log file." );
  }
  #my $debug_date = ExecCmd("date");
  #printd( "fsdev: $KSName: $debug_date" );
}

printd( "$KSName: Checking inclusion parameters." );
if(checkParams()){
  printd( "$KSName: Inclusion parameters exist." );
  if(readFiles()){ # pull in regular expressions from the include and exclude files if they were specified
  
	 
      #append to the lists of expressions any regular expressions entered as parameters 
      if($Filter_include ne ""){
          push(@include_strings,($Filter_include)); 
      }
      if($Filter_exclude ne ""){
          push(@exclude_strings,($Filter_exclude)); 
      }
      printd("$KSName: \@include_strings = @include_strings");
      printd("$KSName: \@exclude_strings = @exclude_strings");
      if(@include_strings)
      {
        printd("$KSName: include strings found");
        eval '$include_regex = qr/' . join('|', @include_strings) . "/$Filter_include_opt;";
        if($@)
        {
          my $errMsg;
          foreach my $regex (@include_strings)
          {
            eval "qr/$regex/$Filter_include_opt;";
            if($@)
            {
              $errMsg .= "Bad include filter regular expression - $regex: $@\n";
            }             
          }
          NetIQ::Nqext::AbortScript $resmsg, $errMsg, $Sev_fail, 0;
        }
      }
      if(@exclude_strings)
      {
        printd("$KSName: exclude strings found");
        eval '$exclude_regex = qr/' . join('|', @exclude_strings) . "/$Filter_exclude_opt;";
        if($@)
        {
          my $errMsg;
          foreach my $regex (@exclude_strings)
          {
            eval "qr/$regex/$Filter_exclude_opt;";
            if($@)
            {
              $errMsg .= "Bad exclude filter regular expression - $regex: $@\n";
            }             
          }
          NetIQ::Nqext::AbortScript $resmsg, $errMsg, $Sev_fail, 0;
        }
      }
      printd ("$KSName: Logfiles = $Logfiles");



	printd ("fsdev: today date is $saveDate") ;
	printd ("fsdev: Yesterday date is $backupDate") ;
	
	  

      @logs = split (/,/, $Logfiles);
      foreach $_Logfiles (@logs)
      {
        #get expanded filenames
        printd ("$KSName: _Logfiles = $_Logfiles");
        #@logFilenames = glob($_Logfiles);
        
        my $p_valcheck;
		my $checkVal = "$_Logfiles.$saveDate";
		$checkVal =~ s/\//_/g;
	  	 printd( "fsdev: get p_val $checkVal" );
		eval { $p_valcheck = NetIQ::Nqext::ImportHugeData_pl($checkVal, 1); };
		  if ( $@ ) {
		      printd( "fsdev: NetIQ::Nqext::ImportHugeData_pl($checkVal) produced: $@" );
		  }
		  elsif ( defined($p_valcheck) ) {
		      printd( "fsdev: $checkVal => p_valcheck is defined" );
		      my %P_fileCheck = %$p_valcheck;
		      while( my( $key, $value ) = each %P_fileCheck ){
		    		printd("fsdev: $checkVal => $key: $value" );
				}
		
		  }
		  
        my $bkFile = "$_Logfiles.$backupDate";
        printd ("fsdev: _Logfiles.date = $bkFile");
        @logFilenames = (glob($_Logfiles), glob($bkFile));
        
        #when glob is called without meta characters: glob("file1")
        #it returns "file1", even if the file does not exist
        printd ("$KSName: \@logFilenames = @logFilenames");
        
        my $logFileCount = @logFilenames;
        if ( ($MaxLogfiles > 0) && ($logFileCount > $MaxLogfiles) ) {
            my $msg = "The number of matches found = $logFileCount; > threshold = $MaxLogfiles\nThe following entries matched regular expressions\n";
            foreach $Logfile (@logFilenames) {
              $msg .= "$Logfile \n";
            }
            NetIQ::Nqext::CreateEvent($Sev_thresh, "Threshold excedded for number of Log file for $_Logfiles", $Akpid, $resmsg, $logFileCount, $msg, "", 0, 0);
            next;
        }
        if ($logFilenames[0] eq $_Logfiles){
          printd("$KSName: Looks like single file...");
                      if(!($check eq 'y')){
          if ( !(-T $logFilenames[0])){
            printd("$KSName: $logFilenames[0] not an ASCII text file");
            @logFilenames = ();
          }}
        }
        #check if the files are ASCII files
        my @tmpLogFilenames = @logFilenames;
        foreach $Logfile (@tmpLogFilenames)
        {
          checkFile();
        }
        printd ("$KSName: accepted \@logFilenames = @logFilenames");
        @allLogFilenames = (@allLogFilenames, @logFilenames);
        if (!@logFilenames)
        {
          my $tmp = $error_msg_file?", $error_msg_file":"";
          $error_msg_file = $_Logfiles.$tmp;
        }
        else
        {
          processLogFiles();
        }
      }
      checkFileChanges();

      if ($error_msg_file)
      {
        $error_msg = "The specified log file(s) could not be read : \n$error_msg_file\n\n";
        $error_msg .= "Either they cannot be accessed OR are not readable.";
        if ($Do_event_if_log_missing eq "y") {
          NetIQ::Nqext::CreateEvent($Sev_fail, "Error accessing File(s) : $error_msg_file", $Akpid, $resmsg, 0, $error_msg, "", 0, 0); 
        }   
      }
  } else {
    printd("$KSName: readFiles failed");
  }
} else {
  printd("$KSName: ParamCheck failed");
}

end:

%P_file = ();

close($DEBUG) if(defined($DEBUG));
close($MATCHLOG) if(defined($MATCHLOG));
close($NOTMATCHLOG) if(defined($NOTMATCHLOG));
# end of main
]]>
</Script>
</ScriptDef>

