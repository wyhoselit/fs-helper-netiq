<PROLOGUE>
<![CDATA[

]]>
</PROLOGUE>


<KSID>
  <Type>Regular</Type>
  <Name>UNIX_Syslog</Name>
  <Desc>Monitors the syslog file for the search strings you specify.</Desc>
  <Version>
    <AppManID>9.18.0725.010</AppManID>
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
  <Default type="async" runmode="sched"></Default>
  <Allowed></Allowed>
</Schedule>

<DataSrc></DataSrc>

<Parameter>
  <Desc>supported on:  [ALL UNIX PLATFORMS]
Scans the syslog file for entries matching the include filter but not the exclude filter (if specified). Both filters are regular expressions (RE) in Perl language (for example, ".*" matches any string).  Optional modifiers can change the behavior of the RE, such as "i" to make a filter case-insensitive;  valid modifiers are cgimosx.  You can also supply a filename on the client machine which includes additional regular expressions to act as include filters.</Desc>
  <Param name="$EventSettings">
    <Desc>Event Settings</Desc>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$Do_event">
    <Desc>Raise event if syslog matches filter?</Desc>
    <Value>y</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX(Yes,y,n)</I_Type>
    <Parent>$EventSettings</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$specifiedEventMsg">
    <Desc>Event message to display (clearing this setting will display the matched line)</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>800</Size>
    <Range></Range>
    <Unit></Unit>
    <Value></Value>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent>$EventSettings</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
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
  <Param name="$AddFilterToEvent">
    <Desc>Add filter expression string to event message?</Desc>
    <Value>y</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX(Yes,y,n)</I_Type>
    <Parent>$EventSettings</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$Remove_timestamp">
    <Desc>Remove timestamp string from event message?</Desc>
    <Value>n</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX(Yes,y,n)</I_Type>
    <Parent>$EventSettings</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$Remove_pid">
    <Desc>Remove process id string from event message?</Desc>
    <Value>n</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX(Yes,y,n)</I_Type>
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
  <Param name="$FilterSettings">
    <Desc>Filter Settings</Desc>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$IncludeFilterSettings">
    <Desc>Include Filter </Desc>
    <ReqInput>0</ReqInput>
    <Parent>$FilterSettings</Parent>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$Filter_include">
    <Desc>Base regular expression </Desc>
    <Delim>,</Delim>
    <Range></Range>
    <Unit></Unit>
    <Value></Value>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent>$IncludeFilterSettings</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="$Filter_include_add">
    <Desc>Special regular expression</Desc>
    <Delim>,</Delim>
    <ReqInput>0</ReqInput>
    <Parent>$IncludeFilterSettings</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$Filter_include_opt">
    <Desc>Modifier for regular expression</Desc>
    <Range>cgimosx</Range>
    <ReqInput>0</ReqInput>
    <Parent>$IncludeFilterSettings</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$ExcludeFilterSettings">
    <Desc>Exclude Filter </Desc>
    <ReqInput>0</ReqInput>
    <Parent>$FilterSettings</Parent>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$Filter_exclude">
    <Desc>Base regular expression</Desc>
    <Delim>,</Delim>
    <ReqInput>0</ReqInput>
    <Parent>$ExcludeFilterSettings</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$Filter_exclude_add">
    <Desc>Special regular expression</Desc>
    <Delim>,</Delim>
    <ReqInput>0</ReqInput>
    <Parent>$ExcludeFilterSettings</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$Filter_exclude_opt">
    <Desc>Modifier for regular expression</Desc>
    <Range>cgimosx</Range>
    <ReqInput>0</ReqInput>
    <Parent>$ExcludeFilterSettings</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$Filter_file">
    <Desc>Optional file containing additional filters</Desc>
    <Delim>,</Delim>
    <Range></Range>
    <Unit></Unit>
    <Value>/usr/netiq/AM/data/syslogfilter.txt</Value>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent>$FilterSettings</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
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
    <Delim></Delim>
    <Range></Range>
    <Unit></Unit>
    <Value>y</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX(Yes,y,n)</I_Type>
    <Parent></Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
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
### VERSION: 9.18.0725.010
### Copyright (c) 1995 - 2010 NetIQ Corp. All rights reserved.
###
### Filename:  PICRD_UNIX_Syslog.qml
### Branch:    main
### $Revision: #10 $
###
### Modify by slowhand @2018/07
### origin UNIX_Syslog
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
my (@filefilters);

# Debugging
my $jobID = NetIQ::Nqext::GetJobID();
my $traceFile = "$ENV{NQMAGT_HOME}/log/PICRD_UNIX_Syslog_$jobID";

## Function to format the input data of the KS
sub format_string {
my ($input) = @_;
printd ("\nformat_string :\n\tInput Value : $input :");
$input =~ s/^\s+//g;
$input =~ s/\s+$//g;
chomp($input);
printd ("\nformat_string :\n\tOutput Value : $input :");
$_[0] = $input;
}

sub printd {
if ($debug eq 'y') {
  open(DEBUG, ">>$traceFile");
  print DEBUG "@_";
  close(DEBUG);
}
}

sub process_syslog {
 my ($jobid, $msg) = @_;
 my ($line, $cnt_data, $detail_msg);
 my ($filedetails);
 my ($include_file_op);
 my ($item);
 my ($matched);

 # Import data that must be preserved if a Perl Engine switch occurs.
 eval {
	   $UNIX_MachineFolder = NetIQ::Nqext::ImportData("UNIX_MachineFolder");
	   printd("UNIX_MachineFolder=$UNIX_MachineFolder\n");	
	   $Do_event = NetIQ::Nqext::ImportData("Do_event");	
	   $Do_data = NetIQ::Nqext::ImportData("Do_data");	
	   $specifiedEventMsg = NetIQ::Nqext::ImportData("specifiedEventMsg");	
	   $Filter_include = NetIQ::Nqext::ImportData("Filter_include");	
	   printd("Filter_include=$Filter_include\n");	
	   $Filter_include_add = NetIQ::Nqext::ImportData("Filter_include_add");	
	   $Filter_include_opt = NetIQ::Nqext::ImportData("Filter_include_opt");	
	   $Filter_exclude = NetIQ::Nqext::ImportData("Filter_exclude");	
	   $Filter_exclude_add = NetIQ::Nqext::ImportData("Filter_exclude_add");	
	   $Filter_exclude_opt = NetIQ::Nqext::ImportData("Filter_exclude_opt");	
	   $Filter_file = NetIQ::Nqext::ImportData("Filter_file");	
	   $Severity = NetIQ::Nqext::ImportData("Severity");	
	   $Akpid = NetIQ::Nqext::ImportData("Akpid");	
	   @filefilters = @{NetIQ::Nqext::ImportHugeData_pl("filefilters")};
	   printd("filefilters=". join("\n", @filefilters) . "\n");
	};
	
	
	if( $@ ){
		printd("Syslog:  Some import data functions have failed and produced error: $@ \n");	
	}
my $include_re;
my $include_op;
chomp($Filter_include);
if($Filter_include eq "") {
	printd("Filter_include=$Filter_include\n");
	$include_op = 0;
	printd("no include_re defined; include_op set to $include_op\n");
} else {
 $include_re = "/$Filter_include$Filter_include_add/$Filter_include_opt";
	   printd("include_re=$include_re\n");
 $include_op = '($msg =~ ' . $include_re . ') ? 1 : 0';
 	   printd("include_op=$include_op\n");
}
 my $exclude_re = "/$Filter_exclude$Filter_exclude_add/$Filter_exclude_opt";
 	   
 my $exclude_op = '($msg =~ ' . $exclude_re . ') ? 1 : 0';
 $resmsg = "UNIX_MachineFolder = $UNIX_MachineFolder";

	   printd("resmsg=$resmsg\n");
	   
 $cnt_data = 0.0;
 $detail_msg = "";

 # ENG264077 
 printd ("msg: $msg\n");
 if ($Remove_timestamp eq "y") {
   $msg =~ s/\D+\s+\d+\s+\d+:\d+:\d+\s+(.*?)/$1/; 
   printd ("msg wo timestamp: $msg\n");
 }
 if ($Remove_pid eq "y") {
   $msg =~ s/(\S+)\[\d+\]:(.*?)/$1:$2/;
   printd ("msg wo pid: $msg\n");
 }
 printd ("include_re: $include_re\n");
 printd ("exclude_re: $exclude_re\n");

 #if the user wants to display the line matched from syslog the variable will be blank.
 my $eventMsg =  $specifiedEventMsg eq "" ? $msg : $specifiedEventMsg;

 if ((eval $include_op) == 1) {
    printd ("include_op matched : $include_op\n");
    if ($Filter_exclude eq "" || (eval $exclude_op) == 0) {
      printd ("exclude_op ALSO matched : $Filter_exclude OR $exclude_op\n");
      $cnt_data = 1.0;

      if ($AddFilterToEvent eq "y") {
        $detail_msg = "The following message matches RE $include_re" . ($Filter_exclude eq "" ? "" : " but does not match RE $exclude_re") . ":\n\n";
	}
      $detail_msg .= $msg;
	printd ("Event message : $eventMsg\n");
	printd ("Detailed message : $detail_msg\n");
      if ($Do_event eq "y") {
        NetIQ::Nqext::CreateEvent $Severity, "$eventMsg", $Akpid, $resmsg, 0., $detail_msg, "", 0, 0;
      }
    }
    if ($@) {
      printd ("problem found with exclude_op. Exiting ...\n");
      NetIQ::Nqext::CreateEvent($Int_Fail_Sev, "Bad regular expression",
                          $Akpid, $resmsg, 0,
                          "Bad regular expression $exclude_op",
                          "",0,0);
      goto KS_CLEANUP;
    }
 }elsif ($@) {
    printd ("problem found with include_op. Exiting ...\n");
    NetIQ::Nqext::CreateEvent($Int_Fail_Sev, "Bad regular expression",
                          $Akpid, $resmsg, 0,
                          "Bad regular expression $include_op",
                          "",0,0);
    goto KS_CLEANUP;
 }else {
    # couldn't match the parameter;  try matching from file now
    printd ("include_op re didn't match try matching from file now...\n");
    printd ("File filters " . @filefilters . "\n");
	
    $matched = 0;
    foreach my $filteritem (@filefilters) {
      printd("filter item: $filteritem\n");
      # https://perlmaven.com/perl-split
     
      my ($item, $thismsg) = split /\|/, $filteritem;
      printd("item = $item; thismsg = $thismsg\n");
 
      $include_file_op = '($msg =~ /' . $item . '/)';
      if ((eval $include_file_op) == 1) {
         $cnt_data = 1.0;
         
	     #if the user wants to display the line matched from syslog the variable will be blank.
	 	 $thismsg =  $thismsg eq "" ? $eventMsg : $thismsg;
	     my $thisdetail_msg = "The following message matches entries from the filter file: \n$msg\n\n";
         $thisdetail_msg .= "Filters matched:\n";	
         $thisdetail_msg = $thisdetail_msg . "$include_file_op\n";
         
	    if ( $Do_event eq "y") {
	     
 	      printd ("CreateEvent $thismsg : $thisdetail_msg \n");
	      NetIQ::Nqext::CreateEvent $Severity, "$thismsg", $Akpid, $resmsg, 0., $thisdetail_msg, "", 0, 0;
	    }
	    	 
         if ($matched == 0) {
           $matched = 1;
           $detail_msg = "The following message matches entries from the filter file: \n$msg\n\n";
           $detail_msg .= "Filters matched:\n";				
         }
         $detail_msg = $detail_msg . "$include_file_op\n";
      }elsif ($@) {
         my $msg = "Bad regular expression from filter file $include_file_op";
         NetIQ::Nqext::CreateEvent($Int_Fail_Sev, "$msg",
                          $Akpid, $resmsg, 0,
                          "$msg",
                          "",0,0);
         goto KS_CLEANUP;
      }
    }
    #printd ("Event message : $eventMsg \n");
    #printd ("Detailed message : $detail_msg\n");
    #if ($detail_msg && $Do_event eq "y") {
     
    #  NetIQ::Nqext::CreateEvent $Severity, "$eventMsg", $Akpid, $resmsg, 0., $detail_msg, "", 0, 0;
    #}
 }

 if ($cnt_data && ($Do_data eq "y")) {
    my $dataMsg = "Syslog entry matched filters $include_re" . ($Filter_exclude eq "" ? "" : " but not $exclude_re");
    if ($Filter_file) {
      $dataMsg = $dataMsg . ", with filter file $Filter_file";
    }

    my $dynamicLegend = "";
    if($useNQACUtil == 1) {
       eval {
            my $ref_dynamicLegend = NetIQ::NQACUtil::NQDynamicLegend->new();
            $ref_dynamicLegend->Initialize("UNIX Syslog entry matched filters",
                              "$dataMsg",
                              "UNIX_Syslog",
                              "UNIX",
                              $resmsg,
                              "matched filters",
                              "",
                              "");
            $dynamicLegend = $ref_dynamicLegend->AsXML();
            printd ("dynamicLegend $dynamicLegend\n");
       };
       if ($@) {
         my $temp = $@;
         my $str = sprintf("%s%", $temp);
         if (index($str, "NQACUtil::Exception") != -1) {
            $temp = $temp->{DetailXML};
         }
         NetIQ::Nqext::CreateEvent($Int_Fail_Sev,"Internal failure",$Akpid,$resmsg,0,$temp,"",0,0);
       }
    }
    NetIQ::Nqext::CreateData ("syslog/$include_re/$exclude_re",$dataMsg,$dynamicLegend,$resmsg,$cnt_data,$detail_msg,0);
 }
}

### beginning of execution
my $filteritem;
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

if ($Filter_file) {
 if (open(my $FILTER_FILE, $Filter_file)) {
    while (<$FILTER_FILE>) {
      #chomp whitespace before and after
      if (/\s*(.*\S+)\s*/) {
         $filteritem = $1;
         if( $filteritem =~ /^#/ ) {
         	printd("Ignore filter: $filteritem.");
         }
         else {
         	@filefilters = (@filefilters, $filteritem);
         }
      }
    }
    close($FILTER_FILE);
 }
 else {
   NetIQ::Nqext::CreateEvent ($Severity, "Unable to read from filter file $Filter_file" , $Akpid, $resmsg, 0, "", "", 0, 0);
 }
}

NetIQ::Syslog::RegisterAsync("process_syslog");

&format_string($Filter_include);
&format_string($Filter_include_add);
&format_string($Filter_include_opt);
&format_string($Filter_exclude);
&format_string($Filter_exclude_add);
&format_string($Filter_exclude_opt);

KS_CLEANUP:
# Export data that must be saved in case of a Perl Engine Switch in the Agent.
NetIQ::Nqext::ExportData("UNIX_MachineFolder", $UNIX_MachineFolder);	
NetIQ::Nqext::ExportData("Do_event", $Do_event);	
NetIQ::Nqext::ExportData("Do_data", $Do_data);	
NetIQ::Nqext::ExportData("specifiedEventMsg", $specifiedEventMsg);	
NetIQ::Nqext::ExportData("Filter_include", $Filter_include);	
NetIQ::Nqext::ExportData("Filter_include_add", $Filter_include_add);	
NetIQ::Nqext::ExportData("Filter_include_opt", $Filter_include_opt);	
NetIQ::Nqext::ExportData("Filter_exclude", $Filter_exclude);	
NetIQ::Nqext::ExportData("Filter_exclude_add", $Filter_exclude_add);	
NetIQ::Nqext::ExportData("Filter_exclude_opt", $Filter_exclude_opt);	
NetIQ::Nqext::ExportData("Filter_file", $Filter_file);	
NetIQ::Nqext::ExportData("Severity", $Severity);	
NetIQ::Nqext::ExportData("Akpid", $Akpid);	
NetIQ::Nqext::ExportHugeData_pl("filefilters", \@filefilters);	

KS_CLEANUP:
]]>
</Script>
</ScriptDef>

