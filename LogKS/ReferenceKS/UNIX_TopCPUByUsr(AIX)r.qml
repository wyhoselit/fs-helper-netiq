<PROLOGUE>
<![CDATA[

]]>
</PROLOGUE>


<KSID>
  <Type>Regular</Type>
  <Name>UNIX_RunCommand</Name>
  <Desc>Monitors the CPU usage by top N processes and reports processes that consume the most CPU resources. (v8.8.8.42r N.H)</Desc>
  <Version>
    <AppManID>8.8.8.42</AppManID>
    <KSVerID>1.1</KSVerID>
  </Version>
  <NeedPWD>0</NeedPWD>
  <AdminOnly>1</AdminOnly>
  <UnixOnly>1</UnixOnly>
  <DataSrcID>0</DataSrcID>
  <Platform>10</Platform>
  <OptionExplicit>0</OptionExplicit>
</KSID>

<ObjType fullpath="0" dropfolderlist="0" styleversion="3">
  <Type name="UNIX_CPUFolder"></Type>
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
  <Desc>supported on:  [*AIX UNIX PLATFORMS Only]

Monitors the CPU resources used by user processes and which processes use the most CPU resource. Raises an event if the average % of CPU use exceeds the threshold. (v8.8.8.42r N.H)</Desc>
  <Param name="$EventSettings">
    <Desc>Event Settings</Desc>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$Do_event_all">
    <Desc>Event for the sum of top processes CPU over threshold?</Desc>
    <Value>y</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX(Yes,y,n)</I_Type>
    <Parent>$EventSettings</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$Th_usage">
    <Desc>Threshold for sum of top processes CPU usage (%)</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>100</Max>
    <Value>50</Value>
    <Unit>%</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>$Do_event_all</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$TH_sum_Severity">
    <Desc>Event severity level for sum procs</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>2</Value>
    <Unit>Severity</Unit>
    <ReqInput>1</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>$Do_event_all</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$Do_event_each">
    <Desc>Event for each process CPU over threshold?</Desc>
    <Value>n</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX(Yes,y,n)</I_Type>
    <Parent>$EventSettings</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$Th_each_usage">
    <Desc>Threshold for echo process CPU usage (%)</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>100</Max>
    <Value>25</Value>
    <Unit>%</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>$Do_event_each</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$TH_each_Severity">
    <Desc>Event severity level for each procs</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>3</Value>
    <Unit>Severity</Unit>
    <ReqInput>1</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>$Do_event_each</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$Do_event_user">
    <Desc>*Event for each User CPU over threshold?</Desc>
    <Value>y</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX(Yes,y,n)</I_Type>
    <Parent>$EventSettings</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$Th_each_user">
    <Desc>Threshold for echo user CPU usage (%)</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>100</Max>
    <Value>10</Value>
    <Unit>%</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>$Do_event_user</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$TH_user_Severity">
    <Desc>Event severity level for each user</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>2</Value>
    <Unit>Severity</Unit>
    <ReqInput>1</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>$Do_event_user</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$DataSettings">
    <Desc>Data Settings</Desc>
    <ReqInput>0</ReqInput>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$Do_data">
    <Desc>Collect data? (y/n)</Desc>
    <Value>y</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX(Yes,y,n)</I_Type>
    <Parent>$DataSettings</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$Do_userdata">
    <Desc>Collect user data? (y/n)</Desc>
    <Value>y</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX(Yes,y,n)</I_Type>
    <Parent>$DataSettings</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$OtherSettings">
    <Desc>Other Settings</Desc>
    <ReqInput>0</ReqInput>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$Do_SysCpu">
    <Desc>Enable SYS CPU data? (y/n)</Desc>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX(Yes,y,n)</I_Type>
    <Parent>$OtherSettings</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$Do_avgCpu">
    <Desc>Enable average CPU data? (y/n)</Desc>
    <Value>y</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX(Yes,y,n)</I_Type>
    <Parent>$OtherSettings</Parent>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$smt_threads">
    <Desc>IBM Processor SMT threads number? (default:4, 0 for ignore)</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>256</Max>
    <Value>4</Value>
    <Unit>#</Unit>
    <ReqInput>1</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>$Do_avgCpu</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$topN">
    <Desc>Number of top processes to display (0 means all)</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>1000</Max>
    <Value>0</Value>
    <Unit>#</Unit>
    <ReqInput>1</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>$OtherSettings</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$Do_general_event">
    <Desc>Event for general error?</Desc>
    <Delim></Delim>
    <Range></Range>
    <Unit></Unit>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX(Yes,y,n)</I_Type>
    <Parent>$OtherSettings</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="$Ignore_DataLess">
    <Desc>Ignore can't find data event?</Desc>
    <Delim></Delim>
    <Range></Range>
    <Unit></Unit>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX(Yes,y,n)</I_Type>
    <Parent>$OtherSettings</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="$Severity">
    <Desc>General event severity level?</Desc>
    <Delim></Delim>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>4</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>$OtherSettings</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="$nmon_option">
    <Desc>NMON option</Desc>
    <Delim></Delim>
    <Range></Range>
    <Unit></Unit>
    <Value></Value>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent></Parent>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="$Cmd">
    <Desc>UNIX command with possible arguments(ex: nmon -fT -s 3 -c 2)</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>8000</Size>
    <Range></Range>
    <Unit></Unit>
    <Value>nmon -fT -s 3 -c 4</Value>
    <ReqInput>1</ReqInput>
    <I_Type></I_Type>
    <Parent>$nmon_option</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="$dbg_wait">
    <Desc>Wait for nmon file created</Desc>
    <Delim></Delim>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>600</Max>
    <Value>20</Value>
    <Unit>Sec</Unit>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent>$nmon_option</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="$stag">
    <Desc>Search Tag for nmon file?(ex: T0002)</Desc>
    <Delim></Delim>
    <Type>String</Type>
    <Size>64</Size>
    <Range></Range>
    <Unit></Unit>
    <Value>T0002</Value>
    <ReqInput>1</ReqInput>
    <I_Type></I_Type>
    <Parent>$nmon_option</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="$dev_option">
    <Desc>Developer Option</Desc>
    <Delim></Delim>
    <Range></Range>
    <Unit></Unit>
    <Value></Value>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent></Parent>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="$runCmd_option">
    <Desc>Command option</Desc>
    <Delim></Delim>
    <Range></Range>
    <Unit></Unit>
    <Value></Value>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent>$dev_option</Parent>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="$do_event">
    <Desc>Raise event displaying text sent to STDOUT? (y/n)</Desc>
    <Delim></Delim>
    <Range></Range>
    <Unit></Unit>
    <Value>n</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX(Yes,y,n)</I_Type>
    <Parent>$runCmd_option</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="$event_err">
    <Desc>Include STDERR in event text? (y/n)</Desc>
    <Delim></Delim>
    <Range></Range>
    <Unit></Unit>
    <Value>n</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX(Yes,y,n)</I_Type>
    <Parent>$runCmd_option</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="$do_event_empty">
    <Desc>Raise event if output is empty? (y/n)</Desc>
    <Delim></Delim>
    <Range></Range>
    <Unit></Unit>
    <Value>n</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX(Yes,y,n)</I_Type>
    <Parent>$runCmd_option</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="$cmdSev_fail">
    <Desc>Run command or output file error severity?</Desc>
    <Delim></Delim>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>4</Value>
    <Unit>Severity</Unit>
    <ReqInput>1</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>$runCmd_option</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="$dbg_option">
    <Desc>Debug option</Desc>
    <Delim></Delim>
    <Range></Range>
    <Unit></Unit>
    <Value></Value>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent>$dev_option</Parent>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="$dbg_f">
    <Desc>Debug: Use debug nmon file? (not command output file) (y/n)</Desc>
    <Delim></Delim>
    <Range></Range>
    <Unit></Unit>
    <Value>n</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX(Yes,y,n)</I_Type>
    <Parent>$dbg_option</Parent>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="$dbg_killf">
    <Desc>Delet output nmon file?</Desc>
    <Delim></Delim>
    <Range></Range>
    <Unit></Unit>
    <Value>y</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX(Yes,y,n)</I_Type>
    <Parent>$dbg_option</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="$dbg_filename">
    <Desc>Debug: File name and path for nmon file to process? (put nmon file to /usr/netiq/AM folder)</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>4096</Size>
    <Range></Range>
    <Unit></Unit>
    <Value>/usr/netiq/AM/asecl111_170105_1601.nmon1</Value>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent>$dbg_option</Parent>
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
<![CDATA[### Please do not remove the following comments.
### Version string added by setQMLVersion.exe during build process.
### Copyright (c) 2015 NetIQ Corporation. All rights reserved.
### VERSION: 8.8.8.40
### Copyright (c) 1995 - 2008 NetIQ Corp. All rights reserved.
###
### Filename:  UNIX_TopCPUByUsr(AIX)r <<- UNIX_TopCPU(AIX) <<- UNIX_CpuByUser <<- UNIX_TopCpuProcs.qml
### Branch:    main

### $Id: //SJCDepot/Applications/unix/7.7/Unix/main/ks/UNIX_TopCpuProcs.qml#1 $
### $Revision: #1 $
###
### Develop by: Neo.Hung (Foreshow)
### Last Update: 2017/2/8
### Version: v8.8.8.42r
### Note(s)	:	1. Use topas command and output screen to file, resolve file to get Top N data.
###			 	2. Add nmon to job folder function.
###				3. Process user CPU summary equl Total
###				4. Modifid $line regx, to default T000x para for cacult at single time
###				5. Modified TOP string next line not UARG(20170110-31r)
###				6. To get CPU count(logical cpu / 4 = virtual cpu), and total cpu value / vCPU = avg. cpu value.(20170213-37r)
###				7. To get SYS cpu usage and add to Top CPU value then create data stream. (20170309-40r)
###				8. Ignore can't data event. ((20170320-41/42r)
### Neo:
###	cmd: nmon -T -s 3 -c 1 -m/usr/netiq/AM <<- nmon -T -s 3 -c 1 -F/usr/netiq/AM/nqm_nmon_xxxx.nmon
### folder: /usr/netiq/AM/nmon.cpu.[jobid]

use strict;
use NetIQ::Nqext;  
use Sys::Hostname;

our $useNQACUtil = 1;
eval 'require "NetIQ/NQACUtil.pm"';

if($@)
{
  $useNQACUtil = 0;
}

our $resmsg = "UNIX_CPUFolder = $UNIX_CPUFolder";

# Neo Para get CPU number
our ($LogiCPU, $vCPU);    # get CPU number
our $vCPUmark = "";		  # use avg. CPU or not
$LogiCPU = 0;
$vCPU    = 1;

# Neo Para
our	$xCmd;																# run command
our ($idn,$filename, $line, $detail_msg, $msg, $esmsg, $ssmsg);			# file process
our (@top, @uarg);
my	$SumCPU;

# Neo Para for user CPU
our (%h, @ulines, $uline, $ure, @sorted);
our (%u, $Uval, $lastUser, $UserSummary, $UserVal, $dmsg);
our ($pid, $user, $pcpu, $ocmd, $args);
our $val_total = 0;

# check value is number
our $reg1 = qr/^-?\d+(\.\d+)?$/;
our $reg2 = qr/^-?0(\d+)?$/;

# sys cpu value
our  $vSysCPU;    		# get SysCpu value
our  $vSysCPUMark = "";	# SysCPU mark for event and data.
my	$jobID = NetIQ::Nqext::GetJobID();


$vSysCPU = -1;
###############################################################################################
###### To Get SYS CPU value from file ######
###############################################################################################
sub GetSYSCPU
{
my $tmpval;
my $gsre;

$vSysCPU = -1;
$gsre = '^CPU_ALL,' . $stag . ',\S+,(\S+),\S+,\S+,,.*$';            # ex: CPU_ALL,T0002,59.3,12.7,1.5,26.5,,32

#print $gsre;
#open NMOUR, $filename or die "error opening $filename\n";
while ($line=<NMOUR>) {
  if ($line=~/$gsre/)  {
         $tmpval = $1;
     
         if ( $1 ne "" ) {
               if ( $1 == 0) {
                  $vSysCPU = $tmpval  ;
              } elsif  ( $1 =~ $reg1 && $1 !~ $reg2 ) {
                  $vSysCPU = $tmpval ;
              } else {
                  $vSysCPU = -1;   
              }          
          } else { 
              $vSysCPU = -1;
          }
        
        seek NMOUR, 0, 0;           # Reset file.
        last;                       # exit While loop.
   } # --end if--
} # --end while--
seek NMOUR, 0, 0;           # Reset file.
}

###############################################################################################
###### To Get virtual CPU number from file ######
###############################################################################################
sub GetCPUnum
{
our $pcre = '^AAA,cpus,\d+,(\d+)$';		# ex: AAA,cpus,64,32
$LogiCPU = 0;
$vCPU = 1;
 
#open NMOUR, $filename or die "error opening $filename\n";
while ($line=<NMOUR>) {
  if ($line=~/$pcre/)  {
      if ($1 > 0) {              # if get data available.
        $LogiCPU= $1;     # Get Logical CPU number.
        
        if ( $smt_threads > 0 ) {
          $vCPU = $LogiCPU / $smt_threads;      # to get virtual CPU number.
        } else {
          $vCPU = $LogiCPU          # not use SMT.
        } 
        seek NMOUR, 0, 0;           # Reset file.
        last;                       # exit While loop.
       }
   } # --end if--
} # --end while--
seek NMOUR, 0, 0;           # Reset file.
}


###############################################################################################
###### Do user sort by top N cpu usage ######
###############################################################################################
sub DoSort
{
	my ($Gval, $datatmp, $sre, $idc);
	my (%s, @sslist, @reSortByCpu);
	my ($spid, $suser, $spcpu, $socmd, $sargs);
	
	$sre = '^ *(\w+)+\s+(\d+)+\s+(\d+\.\d+)+\s+(\S+)+\s+(.*)$';
	foreach my $Gval (%u)   
	{  
		%s = ();
		@reSortByCpu = ();			
		@reSortByCpu = split(/\n/, $u{$Gval}->[0]);			
		
		$idc = 0;	# number of count	
		foreach my $Gval (@reSortByCpu)
		{
			
			if ($Gval =~ /$sre/) 
			{
				$suser = $1;
				$spid = $2;
				$spcpu = $3;
				$socmd = $4;
				$sargs = $5;	
				$s{$spid} = [$suser, $spcpu, $socmd, $sargs];			
			}
		}
		### re-Sort Arry %s ###
		@reSortByCpu = ();
		@reSortByCpu = sort {($s{$b}->[1]) <=> ($s{$a}->[1])} (keys %s);
		### re-Save sorted to %u ###
		$datatmp = "";

		foreach $spid (@reSortByCpu) 
		{
			++$idc;
			$datatmp .= sprintf("%3s %10s %10s %6.2f %12s %22s\n", $idc, $s{$spid}->[0], $spid, $s{$spid}->[1], $s{$spid}->[2], $s{$spid}->[3]);
		}
		$u{$Gval}->[0] = $datatmp;
	 }
	 %s = ();
	 @reSortByCpu = ();	 
}


###############################################################################################
### Run nmon command ###
###############################################################################################
# Neo: add job id for nmon file.
#$xCmd =  $Cmd . "nqm_nmon_" . $jobID . ".nmon -m " . $ENV{NQMAGT_HOME};

# Create job folder: 20161213
my $dir = $ENV{NQMAGT_HOME} . '/nmon.cpu.' . $jobID;

# Check folder exist.
if (!(-e $dir and -d $dir)) {
    # Not exist and create it.
    mkdir $dir, 0755;
    if (!(-e $dir and -d $dir)) {
    	NetIQ::Nqext::CreateEvent($Severity, "Create job folder failed.", $Akpid, $resmsg, 0, "Create nmon folder failed.\nFolder name: $dir", "", 0, 0);
    }
}

# command modify: 20161209
#$xCmd =  $Cmd . " -m" . $ENV{NQMAGT_HOME};
$xCmd =  $Cmd . " -m" . $dir;

# Informs ExecCmd to put stdout in file, or both stdout and stderr in the file
my $outputOption = ($event_err eq 'y') ? 3 : 1;
my $tmpfile = NetIQ::Nqext::ExecCmd($xCmd,$outputOption);  

# command modify 20161209
# get file name
# Confirm file name
my ($sec,$min,$hour,$mday,$mon,$year,$wday,$yday,$isdst) = localtime();
my $FN = "/" . hostname() . sprintf("_%02d%02d%02d_%02d%02d.nmon",$year%100,$mon+1,$mday,$hour,$min);

if ($dbg_f eq 'n') {
	#$filename = $ENV{NQMAGT_HOME} . $FN;	# nmon filepath
	#User nmon folder , 20161213 neo modified.
	$filename = $dir . $FN;	# nmon filepath
} else{
	$filename = $dbg_filename;	# ASE nmon file for test
}

#test
#NetIQ::Nqext::CreateEvent(27, "cmd." , $Akpid, $resmsg, 0, "$xCmd\n$FN\n" . $filename . "\nCommand: " . $xCmd, "", 0, 0);
#goto KS_CLEANUP;


my $SendEvent = (($do_event eq 'y') && (($do_event_empty eq 'y') || (-s $tmpfile))) ? 1 : 0;

if ($SendEvent) {
my $title = ($event_err eq 'y') ? "STDOUT & STDERR of \"$xCmd\"" : "STDOUT of \"$xCmd\"";
# $tmpfile gets deleted by callback
NetIQ::Nqext::CreateEvent($Severity, $title, $Akpid, $resmsg, 0, $tmpfile, "", 0, 1, 1);
}
else {
unlink $tmpfile;
}
###############################################################################################
### Read file ###
###############################################################################################
# Wait for nmon file created #
sleep($dbg_wait);

# Neo: Open nmon file
if (!open(NMOUR, $filename)) {
	if ($Do_general_event eq "y")
	{
		NetIQ::Nqext::CreateEvent($cmdSev_fail, "Open nmon file failed." , $Akpid, $resmsg, 0, "Run command or nmon file create error.\n" . "Output file: " . $filename . "\nCommand: " . $xCmd, "", 0, 0);
  	}
  	goto KS_CLEANUP;
} else{
	#NetIQ::Nqext::CreateEvent(22, "Open nmon file success." , $Akpid, $resmsg, 0, "Run command and nmon file success.\n" . "Output file: " . $filename . "\nCommand: " . $xCmd, "", 0, 0);
}
###############################################################################################
### Check CPU number if get Avg. CPU data enable ###
###############################################################################################
if ($Do_avgCpu eq 'y') {
	GetCPUnum;
	if ($vCPU == 1) {
		if ($Ignore_DataLess eq "n")
		{
			NetIQ::Nqext::CreateEvent($Severity, "To get vCPU count failed." , $Akpid, $resmsg, 0, "Please check nmon file or cpu info exist.\n" . "Output file: " . $filename . "\nCommand: " . $xCmd, "", 0, 0);
	  	}	
	} else {
		$vCPUmark = " (Multiple threaded enabled, $vCPU processor(s))";
	}
	# debug use
	# NetIQ::Nqext::CreateEvent(22, "vCPU count data." , $Akpid, $resmsg, 0, "lCPU number : $LogiCPU, vCPU count: $vCPU.\n" . "Output file: " . $filename . "\nCommand: " . $xCmd, "", 0, 0);
}
###############################################################################################
### Check SYS CPU value if get SYS CPU enable ###
###############################################################################################
if ($Do_SysCpu eq 'y') {
	GetSYSCPU;
# N: dbg         
# NetIQ::Nqext::CreateEvent(24, "vSysCPU: $vSysCPU", $Akpid, $resmsg, 0, "vSysCPU: $vSysCPU", "", 0, 0); 
	
	if ($vSysCPU == -1) {
		if ($Ignore_DataLess eq "n")
		{
			NetIQ::Nqext::CreateEvent($Severity, "To get Sys Cpu data failed." , $Akpid, $resmsg, 0, "Please check nmon file or cpu info exist.\n" . "Output file: " . $filename . "\nCommand: " . $xCmd, "", 0, 0);
	  	}	
	}	

}
###############################################################################################
### Get file data ###
###############################################################################################
$idn	=	0;	# number of row
$SumCPU = 	0;	# summary of cpu usage


# For Top CPU user #
$msg  = sprintf("%3s %10s %10s %6s %6s %6s %12s %22s \n","ID","User","PID","%CPU","%Usr","%Sys","Cmd","Arg");
$msg .= "---------------------------------------------------------------------------------------------------\n";

# For user CPU use #
$dmsg = "";

while ($line=<NMOUR>){
 #print "$line", "\n";
  #  0    (1)     2     (3), (4), (5),6,7,8   , 9   ,10,  11,    12 (13) 14
  # TOP,13500622,T0002,3.83,3.66,0.17,1,194556,78040,7332,178441,0,22,oracle,Unclassified
  if ($line=~/^TOP,+\d+,$stag.*/)
  {
  	TLine:     # check double TOP lines happen, re-run $line to TOP parsing info and no get next line again.
  	
    @top = split ( /,/, $line );
    #nextline
    $line=<NMOUR>;
    # UARG,T0002,13500622, 1,oracle , 1 , oraleg, dba,oraclelegprd (LOCAL=NO)
    if ($line=~/^UARG,$stag,.*/)
    {
      @uarg = split ( /,/, $line );
    
    if (@uarg[6] ne "" && (@top[3] =~ $reg1 && @top[3] !~ $reg2)) 
    {
      # 20161216 - Neo: if Arg tab include "," will complex last more data
      my $ckid = 9;
      while (@uarg[$ckid] ne "") {
            @uarg[8] = @uarg[8] . " " . @uarg[$ckid];
            @uarg[$ckid] = "";          
            $ckid +=1;
       }
       
      if ($idn < $topN || $topN == 0)
      {
	      ++$idn;
	      $msg .= sprintf("%3s %10s %10s %6.2f %6.2f %6.2f %12s %22s", $idn, @uarg[6], @top[1], @top[3]/$vCPU, @top[4]/$vCPU, @top[5]/$vCPU, @top[13], @uarg[8]);
	 	  $SumCPU += sprintf ("%0.2f",@top[3]/$vCPU);
	 	  
	 	  ### Do user CPU ###
	 	  if ($Do_event_user eq 'y' || $Do_userdata eq 'y')
	      {	      
	      	$dmsg .= sprintf("%3s %10s %10s %6.2f %6.2f %6.2f %12s %22s", $idn, @uarg[6], @top[1], @top[3]/$vCPU, @top[4]/$vCPU, @top[5]/$vCPU, @top[13], @uarg[8]); 
	      }
	 	  
	 	  
	 	  
	 	  ### Check CPU for each process ###
	 	  if ($Do_event_each eq "y" && @top[3]/$vCPU > $Th_each_usage)
	      {	      
			$esmsg  = "Cpu usage for (@top[13]:@top[1]) is " . sprintf ("%0.2f",@top[3]/$vCPU) . " % ;> TH = $Th_each_usage % " . $vCPUmark . "\n";
			$esmsg .= sprintf("%3s %10s %10s %6s %6s %6s %12s %22s \n","ID","User","PID","%CPU","%Usr","%Sys","Cmd","Arg");
			$esmsg .= "---------------------------------------------------------------------------------------------------\n";
			$esmsg .= sprintf("%3s %10s %10s %6.2f %6.2f %6.2f %12s %22s", $idn, @uarg[6], @top[1], @top[3]/$vCPU, @top[4]/$vCPU, @top[5]/$vCPU, @top[13], @uarg[8]);
			NetIQ::Nqext::CreateEvent($TH_each_Severity, "Cpu usage for (@top[13]:@top[1]) is high", $Akpid, $resmsg, @top[3]/$vCPU, $esmsg, "", 0, 0);	      
	      }
 	  }
 	}   
 	
 	} else {	 ### check if next line include TOP string ###
 	    if ($line=~/^TOP,+\d+,$stag.*/) {	
    	goto TLine;  
      }
 	}
 	
  }
}
###############################################################################################


###############################################################################################
### Data error check ###
###############################################################################################
 if ($idn == 0) #...Neo no data...
    {
    	 if ($Ignore_DataLess eq "n")
    	 {
			NetIQ::Nqext::CreateEvent($Severity, "Get CPU data error." , $Akpid, $resmsg, 0, "Nmon output file Cpu data get failed.\n" . "Output file: " . $filename . "\nCommand: " . $xCmd, "", 0, 0);
		 }
		 goto KS_CLEANUP;
    }
    
###############################################################################################
### Summary Sys CPU and Total CPU.
###############################################################################################
 if ($Do_SysCpu eq 'y' && $vSysCPU != -1) {
 	$SumCPU += $vSysCPU;
	# add sys cpu data
	$msg .= sprintf("%3s %10s %10s %6s %6s %6s %12s %22s", "---", "sys", "---", $vSysCPU, "---", "---", "---", "---");	
	$vSysCPUMark = " [Sys Cpu usage: $vSysCPU %] ";
 }      
###############################################################################################
### Create Total CPU Event ###
###############################################################################################
	if ($Do_event_all eq "y" && $SumCPU > $Th_usage) {
		$ssmsg = "Total top Cpu usage is " . sprintf ("%0.2f",$SumCPU) . " % ;> TH = $Th_usage %" . $vSysCPUMark . $vCPUmark . "\n" . $msg;
		NetIQ::Nqext::CreateEvent($TH_sum_Severity, "Top Cpu usage is high", $Akpid, $resmsg, $SumCPU, $ssmsg, "", 0, 0);
	}
###############################################################################################
### Create Total CPU Data ###
###############################################################################################
if ($Do_data eq "y") 
{
	my $dynamicLegend = "";
	if($useNQACUtil == 1)
	{
	  eval 
	  {
	  my $ref_dynamicLegend = NetIQ::NQACUtil::NQDynamicLegend->new();
	    $ref_dynamicLegend->Initialize("UNIX Top Aix Cpu usage",
	                                   "",
	                                   "UNIX_TopCPU(AIX)",
	                                   "UNIX",
	                                   $resmsg,
	                                   "%",
	                                   "",
	                                   "");			
	    $dynamicLegend = $ref_dynamicLegend->AsXML();
	  };
				
	  if ($@)
	  {
	    my $temp = $@;
	    my $str = sprintf("%s%", $temp);
	    if (index($str, "NQACUtil::Exception") != -1)
	    {
	      $temp = $temp->{DetailXML};
	    }
	    NetIQ::Nqext::CreateEvent($Severity,"Internal failure",$Akpid,$resmsg,0,$temp,"",0,0);
	  }
	}
	
	NetIQ::Nqext::CreateData("UNIX_TopCPU(AIX)", "Top Cpu usage:", $dynamicLegend, $resmsg, sprintf ("%0.2f",$SumCPU), "Total top Cpu usage: " . sprintf ("%0.2f",$SumCPU) . " % " . $vSysCPUMark . $vCPUmark . "\n" . $msg, 0);
	
	###############################################################################################
	### Create Sys CPU Data Stream ###
	###############################################################################################
	if ($Do_SysCpu eq 'y' && $vSysCPU != -1) 
	{
		my $dynamicLegend = "";
		if($useNQACUtil == 1)
		{
		  eval {
		    my $ref_dynamicLegend = NetIQ::NQACUtil::NQDynamicLegend->new();
		    $ref_dynamicLegend->Initialize("UNIX Cpu usage by SYS",
		                                   "CPU of SYS usage",
		                                   "UNIX_TopCPU(AIX)",
		                                   "UNIX",
		                                   $resmsg,
		                                   "%",
		                                   "",
		                                   "");			
		    $dynamicLegend = $ref_dynamicLegend->AsXML();
		  };
				
		  if ($@)
		  {
		    my $temp = $@;
		    my $str = sprintf("%s%", $temp);
		    if (index($str, "NQACUtil::Exception") != -1)
		    {
		      $temp = $temp->{DetailXML};
		    }
		    NetIQ::Nqext::CreateEvent($Severity,"Internal failure",$Akpid,$resmsg,0,$temp,"",0,0);
		  }
		}
		NetIQ::Nqext::CreateData("UNIX_TopCPU(AIX)_SYS", "Cpu usage for (Sys):", $dynamicLegend, $resmsg, $vSysCPU, "Cpu usage for Sys is $vSysCPU % " . $vCPUmark . "\n", 0);
	}	

}	
###############################################################################################
### Create user CPU Data ###
###############################################################################################
if ($Do_event_user eq 'y' || $Do_userdata eq 'y')
{
	%h = ();
	%u = ();
	$lastUser = "";
	$UserSummary = "";
	$UserVal = 0;

	$ure='^ *\d+\s+(\w+)+\s+(\d+)+\s+(\d+\.\d+)+\s+\d+\.\d+\s+\d+\.\d+\s+(\S+)+\s+(.*)$';
	
	my @ulines = split /\n/, $dmsg;  
	foreach my $uline(@ulines) 
	{ 
		chomp $uline;
		if ($uline =~ /$ure/) 
		{
			$user = $1;
			$pid = $2;
			$pcpu = $3;
			$ocmd = $4;
			$args = $5;		
			$args =~ tr/\200-\377//d;
			
			$h{$pid} = [$user, $pcpu, $ocmd, $args];			
		}
	}
	########################################################################		
	# Do sort by User 
	########################################################################		
	@sorted = sort {($h{$a}->[0]) cmp ($h{$b}->[0])} (keys %h);	# Sort data by user
	########################################################################	
	# Re-save each user data to >> $u{$lastUser} = [$UserSummary, $UserVal];
	########################################################################
	foreach $pid (@sorted) 
	{
		if ($lastUser eq "") 
		{
			$lastUser = "$h{$pid}->[0]";
			$UserSummary = sprintf("%10s %10s %6.2f %12s %22s\n", $h{$pid}->[0], $pid, $h{$pid}->[1], $h{$pid}->[2], $h{$pid}->[3]);
			$UserVal = $h{$pid}->[1];				
		} else 
		{
			if ($lastUser eq "$h{$pid}->[0]") 
			{
				$UserSummary .= sprintf("%10s %10s %6.2f %12s %22s\n", $h{$pid}->[0], $pid, $h{$pid}->[1], $h{$pid}->[2], $h{$pid}->[3]);
				$UserVal += $h{$pid}->[1];
			} else 
			{
				$u{$lastUser} = [$UserSummary, $UserVal];
				$UserSummary = "";
				$UserVal = 0;
				$lastUser = "$h{$pid}->[0]";
				$UserSummary = sprintf("%10s %10s %6.2f %12s %22s\n", $h{$pid}->[0], $pid, $h{$pid}->[1], $h{$pid}->[2], $h{$pid}->[3]);	
				$UserVal = $h{$pid}->[1];		
			}
		}	
	}
	########################################################################
	# update last 1 data
	########################################################################	
	$u{$lastUser} = [$UserSummary, $UserVal]; 	

# Neo debug
#	my $xxx;
# foreach my $Uval (%u)   
# {  
# 	$xxx = "";
#	if ($u{$Uval}->[0] ne "") {
#		$xxx  = "Total CPU: $u{$Uval}->[1]\n"; 	
#		$xxx .= "$u{$Uval}->[0]";
#		NetIQ::Nqext::CreateEvent(25, "Cpu usage for ($Uval).", $Akpid, $resmsg, $u{$Uval}->[1], $xxx, "", 0, 0);		 
#	}	
# }

	########################################################################	
	# sort %u 
	########################################################################		
	DoSort;
	########################################################################
	# do user CPU event and data ###
	########################################################################	
	foreach my $Uval (%u)   
	{  
		if ($u{$Uval}->[0] ne "") 	# $Process user. ($u{$Uval}->[0])
		{
			$detail_msg  = "";
			$val_total	 = sprintf ("%0.2f","$u{$Uval}->[1]");	# $val_total is user CPU summary. ($u{$Uval}->[1])
			$msg  		 = "Cpu usage for $Uval is " . sprintf ("%0.2f",$val_total) . " % > threshold $Th_each_user %" . $vCPUmark . "\n";
			$detail_msg  = sprintf("%3s %10s %10s %6s %12s %22s \n","ID","User","PID","%CPU","Cmd","Arg");
			$detail_msg .= "----------------------------------------------------------------------\n" . "$u{$Uval}->[0]";
			 
			### Create Event ###
			if ($Do_event_user eq "y" && $val_total > $Th_each_user) {
				NetIQ::Nqext::CreateEvent($TH_user_Severity, "Cpu usage for ($Uval) is high", $Akpid, $resmsg, $val_total, $msg . $detail_msg, "", 0, 0);
			}			

			### Create Data ###
			if ($Do_userdata eq "y") 
			{
				my $dynamicLegend = "";
				if($useNQACUtil == 1)
				{
				  eval {
				    my $ref_dynamicLegend = NetIQ::NQACUtil::NQDynamicLegend->new();
				    $ref_dynamicLegend->Initialize("UNIX Cpu usage by User",
				                                   "CPU of $Uval usage",
				                                   "UNIX_TopCPU(AIX)",
				                                   "UNIX",
				                                   $resmsg,
				                                   "%",
				                                   "",
				                                   "");			
				    $dynamicLegend = $ref_dynamicLegend->AsXML();
				  };
				
				  if ($@)
				  {
				    my $temp = $@;
				    my $str = sprintf("%s%", $temp);
				    if (index($str, "NQACUtil::Exception") != -1)
				    {
				      $temp = $temp->{DetailXML};
				    }
				    NetIQ::Nqext::CreateEvent($Severity,"Internal failure",$Akpid,$resmsg,0,$temp,"",0,0);
				  }
				}
				NetIQ::Nqext::CreateData("UNIX_TopCPU(AIX)_$Uval", "Cpu usage for ($Uval):", $dynamicLegend, $resmsg, $val_total, "Cpu usage for $Uval is $val_total % " . $vCPUmark . "\n$detail_msg", 0);
			}					 
		}	
	}
	########################################################################

}
###############################################################################################

KS_CLEANUP:
close NMOUR;
if ($dbg_killf eq "y"){
	unlink $filename;
	sleep(2);
	system("rm -rf $dir");
	if (($Do_general_event) eq "y" && (-e $dir and -d $dir)) #...Neo check folder exist...
	{
			NetIQ::Nqext::CreateEvent($Severity, "Delete nmon folder failed." , $Akpid, $resmsg, 0, "Delete nmon folder failed.\n" . "Nmon folder: " . $dir, "", 0, 0);   			
	}
}

#end of main
]]>
</Script>
</ScriptDef>

