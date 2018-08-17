<PROLOGUE>
<![CDATA[

]]>
</PROLOGUE>


<KSID>
  <Type>Regular</Type>
  <Name>UNIX_MemUtil</Name>
  <Desc>Monitors physical memory, virtual memory, and paging files.</Desc>
  <Version>
    <AppManID>7.8.208.0</AppManID>
    <KSVerID>1.1</KSVerID>
  </Version>
  <NeedPWD>0</NeedPWD>
  <AdminOnly>0</AdminOnly>
  <UnixOnly>1</UnixOnly>
  <DataSrcID>0</DataSrcID>
  <Platform>15</Platform>
  <OptionExplicit>0</OptionExplicit>
</KSID>

<ObjType fullpath="0" dropfolderlist="0" styleversion="3">
  <Type name="UNIX_PhysicalMemoryObj"></Type>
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
Monitors the use of physical memory, virtual memory, and swap space. Swap space is analogous to the Windows paging file. This Knowledge Script raises an event if any usage level exceeds or falls below the threshold you specify, or if any script errors occur.</Desc>
  <Param name="$GeneralSettings">
    <Desc>General Settings</Desc>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$HPUXSettings">
    <Desc>HP-UX specific settings</Desc>
    <ReqInput>0</ReqInput>
    <Parent>$GeneralSettings</Parent>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$do_use_reserved">
    <Desc>Include reserved value in calculations?</Desc>
    <Value>y</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX(Yes,y,n)</I_Type>
    <Parent>$HPUXSettings</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$do_use_pseudo">
    <Desc>Include memory pseudo-swap values in calculations?</Desc>
    <Value>n</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX(Yes,y,n)</I_Type>
    <Parent>$HPUXSettings</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$LinuxSettings">
    <Desc>LINUX specific settings</Desc>
    <ReqInput>0</ReqInput>
    <Parent>$GeneralSettings</Parent>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$exclude">
    <Desc>Exclude buffer and cached memory in calculations?</Desc>
    <Value>y</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX(Yes,y,n)</I_Type>
    <Parent>$LinuxSettings</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$debug">
    <Desc>Enable debugging?</Desc>
    <Value>n</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX(Yes,y,n)</I_Type>
    <Parent>$GeneralSettings</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$EventSettings">
    <Desc>Event Settings</Desc>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$do_event_physical">
    <Desc>Raise event if physical memory crosses threshold?</Desc>
    <Value>n</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX(Yes,y,n)</I_Type>
    <Parent>$EventSettings</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$do_event_virtual">
    <Desc>Raise event if total virtual memory crosses threshold?</Desc>
    <Value>y</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX(Yes,y,n)</I_Type>
    <Parent>$EventSettings</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$do_event_paging">
    <Desc>Raise event if swap space crosses threshold?</Desc>
    <Value>y</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX(Yes,y,n)</I_Type>
    <Parent>$EventSettings</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$Sev_physical">
    <Desc>Event severity -- physical memory</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>5</Value>
    <Unit>Severity</Unit>
    <ReqInput>1</ReqInput>
    <Parent>$EventSettings</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$Sev_virtual">
    <Desc>Event severity -- total virtual memory</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>5</Value>
    <Unit>Severity</Unit>
    <ReqInput>1</ReqInput>
    <Parent>$EventSettings</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$Sev_paging">
    <Desc>Event severity -- swap space</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>5</Value>
    <Unit>Severity</Unit>
    <ReqInput>1</ReqInput>
    <Parent>$EventSettings</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$Sev_fail">
    <Desc>Event severity when Knowledge Script error occurs</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>10</Value>
    <Unit>Severity</Unit>
    <ReqInput>1</ReqInput>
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
  <Param name="$ThresholdSettings">
    <Desc>Threshold settings</Desc>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$thresh_physicalMemoryPercentUsed">
    <Desc>Threshold -- Maximum physical memory used</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>100</Max>
    <Value>95</Value>
    <Unit>%</Unit>
    <ReqInput>1</ReqInput>
    <Parent>$ThresholdSettings</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$thresh_physicalMemoryMBFree">
    <Desc>Threshold -- Minimum physical memory free</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>1000000</Max>
    <Value>0</Value>
    <Unit>MB</Unit>
    <ReqInput>1</ReqInput>
    <Parent>$ThresholdSettings</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$thresh_virtualMemoryPercentUsed">
    <Desc>Threshold -- Maximum total virtual memory used</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>100</Max>
    <Value>90</Value>
    <Unit> %</Unit>
    <ReqInput>1</ReqInput>
    <Parent>$ThresholdSettings</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$thresh_virtualMemoryMBFree">
    <Desc>Threshold -- Minimum total virtual memory free</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>1000000</Max>
    <Value>0</Value>
    <Unit>MB</Unit>
    <ReqInput>1</ReqInput>
    <Parent>$ThresholdSettings</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$thresh_pagingSpacePercentUsed">
    <Desc>Threshold -- Maximum swap space used</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>100</Max>
    <Value>70</Value>
    <Unit> %</Unit>
    <ReqInput>1</ReqInput>
    <Parent>$ThresholdSettings</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$thresh_pagingSpaceMBFree">
    <Desc>Threshold -- Minimum swap space free</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>1000000</Max>
    <Value>0</Value>
    <Unit>MB</Unit>
    <ReqInput>1</ReqInput>
    <Parent>$ThresholdSettings</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$CID_EventPhysicalMem">
    <Desc>Class ID for physical memory usage</Desc>
    <Value>bec7996b-fa04-4335-bdf4-09dc28954ea0</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN()</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <Metadata Type="Event">
      <EventShortMessage>Physical Memory Usage High</EventShortMessage>
      <Threshold id="PhysicalMemoryPctUsed">
        <RelatedParameter Type="OnOff">$do_event_physical</RelatedParameter>
        <RelatedParameter Type="Threshold">$thresh_physicalMemoryPercentUsed</RelatedParameter>
        <RelatedParameter Type="Severity">$Sev_physical</RelatedParameter>
      </Threshold>
      <Threshold id="PhysicalMemoryMBFree">
        <RelatedParameter Type="OnOff">$do_event_physical</RelatedParameter>
        <RelatedParameter Type="Threshold">$thresh_physicalMemoryMBFree</RelatedParameter>
        <RelatedParameter Type="Severity">$Sev_physical</RelatedParameter>
      </Threshold>
      <RelatedData>$CID_DataPhysicalMemUsed</RelatedData>
      <RelatedData>$CID_DataPhysicalMemFree</RelatedData>
    </Metadata>
  </Param>
  <Param name="$CID_EventVirtualMem">
    <Desc>Class ID for virtual memory usage</Desc>
    <Value>a65acb7d-271d-4fe9-86cb-24bdf577efb2</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN()</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <Metadata Type="Event">
      <EventShortMessage>Virtual Memory Usage High</EventShortMessage>
      <Threshold id="VirtualMemoryPctUsed">
        <RelatedParameter Type="OnOff">$do_event_virtual</RelatedParameter>
        <RelatedParameter Type="Threshold">$thresh_virtualMemoryPercentUsed</RelatedParameter>
        <RelatedParameter Type="Severity">$Sev_virtual</RelatedParameter>
      </Threshold>
      <Threshold id="VirtualMemoryMBFree">
        <RelatedParameter Type="OnOff">$do_event_virtual</RelatedParameter>
        <RelatedParameter Type="Threshold">$thresh_virtualMemoryMBFree</RelatedParameter>
        <RelatedParameter Type="Severity">$Sev_virtual</RelatedParameter>
      </Threshold>
      <RelatedData>$CID_DataVirtualMemUsed</RelatedData>
      <RelatedData>$CID_DataVirtualMemFree</RelatedData>
    </Metadata>
  </Param>
  <Param name="$CID_EventSwapSpace">
    <Desc>Class ID for Swap Space usage</Desc>
    <Value>fa470224-b5d7-418d-a025-bc45c01837f4</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN()</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <Metadata Type="Event">
      <EventShortMessage>Swap Space Usage High</EventShortMessage>
      <Threshold id="SwapSpacePctUsed">
        <RelatedParameter Type="OnOff">$do_event_paging</RelatedParameter>
        <RelatedParameter Type="Threshold">$thresh_pagingSpacePercentUsed</RelatedParameter>
        <RelatedParameter Type="Severity">$Sev_paging</RelatedParameter>
      </Threshold>
      <Threshold id="SwapSpaceMBFree">
        <RelatedParameter Type="OnOff">$do_event_paging</RelatedParameter>
        <RelatedParameter Type="Threshold">$thresh_pagingSpaceMBFree</RelatedParameter>
        <RelatedParameter Type="Severity">$Sev_paging</RelatedParameter>
      </Threshold>
      <RelatedData>$CID_DataSwapSpaceUsed</RelatedData>
      <RelatedData>$CID_DataSwapSpaceFree</RelatedData>
    </Metadata>
  </Param>
  <Param name="$CID_DataPhysicalMemUsed">
    <Desc>Class ID for data related to physical memeory usage</Desc>
    <Value>a0db09cf-6ea4-4f8b-84ac-578f5c67e7a7</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN()</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <Metadata Type="Data">
      <DataLegend>MemPhysUsage</DataLegend>
      <DataCategory>Usage</DataCategory>
      <DataUnit>Percent</DataUnit>
      <DataCalculation>Absolute</DataCalculation>
      <RelatedParameter Type="OnOff">$do_data_physicalMemoryPercentUsed</RelatedParameter>
      <RelatedEvent>$CID_EventPhysicalMem</RelatedEvent>
    </Metadata>
  </Param>
  <Param name="$CID_DataPhysicalMemFree">
    <Desc>Class ID for data related to physical memeory usage</Desc>
    <Value>a0db09cf-6ea4-4f8b-84ac-578f5c67e7a7</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN()</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <Metadata Type="Data">
      <DataLegend>MemPhysUsage</DataLegend>
      <DataCategory>Usage</DataCategory>
      <DataUnit>Percent</DataUnit>
      <DataCalculation>Absolute</DataCalculation>
      <RelatedParameter Type="OnOff">$do_data_physicalMemoryKBFree</RelatedParameter>
      <RelatedEvent>$CID_EventPhysicalMem</RelatedEvent>
    </Metadata>
  </Param>
  <Param name="$CID_DataVirtualMemUsed">
    <Desc>Class ID for data related to virtual memory usage</Desc>
    <Value>6686bc42-8761-4ff5-970e-2e1f1a7a2a88</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN()</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <Metadata Type="Data">
      <DataLegend>MemVirtualUsage</DataLegend>
      <DataCategory>Usage</DataCategory>
      <DataUnit>Percent</DataUnit>
      <DataCalculation>Absolute</DataCalculation>
      <RelatedParameter Type="OnOff">$do_data_virtualMemoryPercent</RelatedParameter>
      <RelatedEvent>$CID_EventVirtualMem</RelatedEvent>
    </Metadata>
  </Param>
  <Param name="$CID_DataVirtualMemFree">
    <Desc>Class ID for data related to virtual memory usage</Desc>
    <Value>6686bc42-8761-4ff5-970e-2e1f1a7a2a88</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN()</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <Metadata Type="Data">
      <DataLegend>MemVirtualUsage</DataLegend>
      <DataCategory>Usage</DataCategory>
      <DataUnit>Percent</DataUnit>
      <DataCalculation>Absolute</DataCalculation>
      <RelatedParameter Type="OnOff">$do_data_virtualMemoryKBFree</RelatedParameter>
      <RelatedEvent>$CID_EventVirtualMem</RelatedEvent>
    </Metadata>
  </Param>
  <Param name="$CID_DataSwapSpaceUsed">
    <Desc>Class ID for data related to Swap Space usage</Desc>
    <Value>dd4dc485-119d-4d81-a5d1-c35dd3aba2c1</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN()</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <Metadata Type="Data">
      <DataLegend>MemPGFileUsage</DataLegend>
      <DataCategory>Usage</DataCategory>
      <DataUnit>Percent</DataUnit>
      <DataCalculation>Absolute</DataCalculation>
      <RelatedParameter Type="OnOff">$do_data_pagingSpacePercentUsed</RelatedParameter>
      <RelatedEvent>$CID_EventPagingFile</RelatedEvent>
    </Metadata>
  </Param>
  <Param name="$CID_DataSwapSpaceFree">
    <Desc>Class ID for data related to Swap Space usage</Desc>
    <Value>dd4dc485-119d-4d81-a5d1-c35dd3aba2c1</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN()</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <Metadata Type="Data">
      <DataLegend>MemPGFileUsage</DataLegend>
      <DataCategory>Usage</DataCategory>
      <DataUnit>Percent</DataUnit>
      <DataCalculation>Absolute</DataCalculation>
      <RelatedParameter Type="OnOff">$do_data_pagingSpaceKBFree</RelatedParameter>
      <RelatedEvent>$CID_EventPagingFile</RelatedEvent>
    </Metadata>
  </Param>
  <Param name="$CollectDataSettings">
    <Desc>Collect data settings</Desc>
    <ReqInput>0</ReqInput>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$do_data_physicalMemoryPercentUsed">
    <Desc>Collect data for physical memory used?</Desc>
    <Value>n</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX(Yes,y,n)</I_Type>
    <Parent>$CollectDataSettings</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$do_data_physicalMemoryKBFree">
    <Desc>Collect data for physical memory free?</Desc>
    <Value>n</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX(Yes,y,n)</I_Type>
    <Parent>$CollectDataSettings</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$do_data_realMemoryPercentUsed">
    <Desc>Collect data for percentage of computational memory in use?</Desc>
    <Value>n</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX(Yes,y,n)</I_Type>
    <Parent>$CollectDataSettings</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$do_data_virtualMemoryPercent">
    <Desc>Collect data for total virtual memory used?</Desc>
    <Value>n</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX(Yes,y,n)</I_Type>
    <Parent>$CollectDataSettings</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$do_data_virtualMemoryKBFree">
    <Desc>Collect data for total virtual memory free?</Desc>
    <Value>n</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX(Yes,y,n)</I_Type>
    <Parent>$CollectDataSettings</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$do_data_pagingSpacePercentUsed">
    <Desc>Collect data for swap space used?</Desc>
    <Value>n</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX(Yes,y,n)</I_Type>
    <Parent>$CollectDataSettings</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$do_data_pagingSpaceKBFree">
    <Desc>Collect data for swap space free?</Desc>
    <Value>n</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX(Yes,y,n)</I_Type>
    <Parent>$CollectDataSettings</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="$Akpid">
    <Desc>Action Taken</Desc>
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
### Filename:  UNIX_MemUtil.qml
### Branch:    7.0
### $Id: //SJCDepot/Applications/unix/main/ks/UNIX_MemUtil.qml#47 $
### $Revision: #47 $
###
use strict;
use NetIQ::Nqext;
our $useNQACUtil = 1;
eval 'require "NetIQ/NQACUtil.pm"';
if($@)
{
  $useNQACUtil = 0;
  printd ("useNQACUtil = 0\n");
}

#$UNIX_PhysicalMemoryObj =~ s/\s+//;
our $resmsg = "UNIX_PhysicalMemoryObj = $UNIX_PhysicalMemoryObj";
our ($ret, $sysname, $nodename, $release, $version, $machine);  
our $agentOwner = "";
my $RunTime = localtime();
my $KsVersion = '$Revision: #47 $ $DateTime: 2017/05/22 03:54:19 $';
my $JobID = NetIQ::Nqext::GetJobID();

sub printd {
  if ($debug eq 'y') {
      open(DEBUG, ">> $ENV{NQMAGT_HOME}/log/UNIX_MemUtil_$JobID");
      print DEBUG "@_";
      close(DEBUG);  
  }
}

$ret = NetIQ::Nqext::Uname ($sysname, $nodename, $release, $version, $machine);
printd("UNIX_MemUtil ($KsVersion): Run at $RunTime, JobID=$JobID\n");
printd("Uname returned sysname=$sysname, nodename=$nodename, release=$release, version=$version, machine=$machine\n");

printd("th_PhysMemPctUsed=$thresh_physicalMemoryPercentUsed 
      th_PhysMemMBFree=$thresh_physicalMemoryMBFree 
      th_VirtMemPctUsed=$thresh_virtualMemoryPercentUsed 
      th_VirtMemMBFree=$thresh_virtualMemoryMBFree 
      th_PgSpacePctUsed=$thresh_pagingSpacePercentUsed 
      th_PgSpaceMBFree=$thresh_pagingSpaceMBFree\n");

printd("do_event_physical=$do_event_physical 
      do_event_virtual=$do_event_virtual 
      do_event_paging=$do_event_paging 
      do_data_RealMemPctUsed=$do_data_realMemoryPercentUsed 
      do_data_PhysMemPctUsed=$do_data_physicalMemoryPercentUsed 
      do_data_PhysMemKBFree=$do_data_physicalMemoryKBFree 
      do_data_VirtMemPct=$do_data_virtualMemoryPercent 
      do_data_VirtMemKBFree=$do_data_virtualMemoryKBFree 
      do_data_PgSpacePctUsed=$do_data_pagingSpacePercentUsed 
      do_data_PgSpaceKBFree=$do_data_pagingSpaceKBFree\n");

printd("do_use_reserved=$do_use_reserved 
      do_use_pseudo=$do_use_pseudo\n");

my $agentVersion = (split(/\./, NetIQ::Nqext::GetVersion()))[0];
if ($agentVersion >= 6) {
	$agentOwner = NetIQ::Nqext::GetAgentOwner();
  if ($agentOwner eq "") {
		NetIQ::Nqext::CreateEvent ($Sev_fail, "GetAgentOwner callback Failed" , $Akpid, $resmsg, 0, "", "", 0, 0);
		goto KS_CLEANUP;
	}
}

printd("AgentVersion=$agentVersion, AgentOwner=$agentOwner\n");

# these are the numbers pulled from system tools and interfaces
our $physicalMemorySize;     
our $physicalMemoryUsed;     
our $pagingSpaceSize;     
our $pagingSpaceUsed;    
our $virtualMemorySize;
our $virtualMemoryUsed;
our $realMemoryUsed;

### To Fix ENG341111
our $isNonGlobalZone = 0;
our $isMemoryValueChanged = 0;


# Pseudo-swap area i.e. memory that is used for swap/paging purposes
my $pseudoSwapSize = 0;
my $pseudoSwapUsed = 0;
my $pseudoSwapFree = 0;

# Paging-space on reserve. It hasn't actually been allocated yet.
my $reserveUsed = 0;

# these are the target numbers we want to report back
our $physicalMemoryPercentUsed;
our	$physicalMemoryKBFree;
our $realMemoryPercentUsed;
our	$pagingSpacePercentUsed;
our	$pagingSpaceKBFree;
our	$virtualMemoryPercentUsed;
our	$virtualMemoryKBFree;

our $thresh_physicalMemoryKBFree = $thresh_physicalMemoryMBFree * 1024;
our $thresh_pagingSpaceKBFree = $thresh_pagingSpaceMBFree * 1024;
our $thresh_virtualMemoryKBFree = $thresh_virtualMemoryMBFree * 1024;

#check thresholds for Virtual memory and then create events 
sub createEventVirtual(){
	if ($virtualMemoryPercentUsed > $thresh_virtualMemoryPercentUsed)  {
		NetIQ::Nqext::CreateEvent($Sev_virtual, "Virtual Memory Usage High", $Akpid, $resmsg, $virtualMemoryPercentUsed,  
		   	"Virtual Memory Usage% is " . sprintf("%.2f", $virtualMemoryPercentUsed) . "; >TH = $thresh_virtualMemoryPercentUsed", "", 0, 0);    
	}
	if ($virtualMemoryKBFree < $thresh_virtualMemoryKBFree)  {
		NetIQ::Nqext::CreateEvent($Sev_virtual, "Virtual Memory Amount Free is low", $Akpid, $resmsg, $virtualMemoryKBFree,  
		   	"Virtual Memory Amount FreeKB is " . sprintf("%.2f", $virtualMemoryKBFree) . "; <TH = $thresh_virtualMemoryKBFree", "", 0, 0);    
	}
}

#check thresholds for Virtual memory and then create events 
sub createEventPaging(){
	if ($pagingSpacePercentUsed > $thresh_pagingSpacePercentUsed)  {
		NetIQ::Nqext::CreateEvent($Sev_paging, "Paging Space Usage High", $Akpid, $resmsg, $pagingSpacePercentUsed,  
		   	"Paging Space Usage% is " . sprintf("%.2f", $pagingSpacePercentUsed) . "; >TH = $thresh_pagingSpacePercentUsed", "", 0, 0);    
	}
	if ($pagingSpaceKBFree < $thresh_pagingSpaceKBFree )  {
		NetIQ::Nqext::CreateEvent($Sev_paging, "Paging Space Amount Free is low", $Akpid, $resmsg, $pagingSpaceKBFree,  
		   	"Paging Space Amount FreeKB is " . sprintf("%.2f", $pagingSpaceKBFree) . "; <TH = $thresh_pagingSpaceKBFree", "", 0, 0);    
	}
}

#check thresholds for Physical memory and then create events 
sub createEventPhysical(){
	my $tempSolarisMemoryMsg = "";
	if ($sysname eq "SunOS" && $isMemoryValueChanged == 1 && $isNonGlobalZone == 1) {
			$tempSolarisMemoryMsg = "NOTE: \n Physical Memory used: $physicalMemoryUsed [KB] \n Total Memory available: $physicalMemorySize [KB]\n Check whether rcapd daemon is running on the machine. If it is running then it will try to bring the memory usage less than capped memory. \n";
	}
	
	if ($physicalMemoryPercentUsed > $thresh_physicalMemoryPercentUsed)  {
		NetIQ::Nqext::CreateEvent($Sev_physical, "Physical Memory Usage High", $Akpid, $resmsg, $physicalMemoryPercentUsed,  
		   	"Physical Memory Usage% is " . sprintf("%.2f", $physicalMemoryPercentUsed) . "; >TH = $thresh_physicalMemoryPercentUsed" . "\n\n $tempSolarisMemoryMsg", "", 0, 0);    
	}
	if ($physicalMemoryKBFree < $thresh_physicalMemoryKBFree)  {
		NetIQ::Nqext::CreateEvent($Sev_physical, "Physical Memory Amount Free is low", $Akpid, $resmsg, $physicalMemoryKBFree,  
		   	"Physical Memory Amount FreeKB is " . sprintf("%.2f", $physicalMemoryKBFree) . "; <TH = $thresh_physicalMemoryKBFree", "", 0, 0);    
	}
}

#check which events the user would like to have thresholds checked
sub createEvent { 
	if ($do_event_physical eq "y"){	
		&createEventPhysical();
	}
	if ($do_event_paging eq "y"){	
		&createEventPaging();
	}
	if ($do_event_virtual eq "y"){	
		&createEventVirtual();
	}
} 

# check if a data point needs to be generated and then generate it
sub createData { 
#Virtual memory
	our $detailedMsg;
	$detailedMsg =  "Avail	" . $virtualMemoryKBFree . " KB\n" . 
					"Used	" . $virtualMemoryUsed . " KB\n" .
					"Total	" . $virtualMemorySize . " KB\n" .
					"Used%	" . sprintf("%.2f", $virtualMemoryPercentUsed) . "%";
	if ($do_data_virtualMemoryPercent eq "y") {    
  my $dynamicLegend = "";
  if($useNQACUtil == 1)
  {
    eval {
      my $ref_dynamicLegend = NetIQ::NQACUtil::NQDynamicLegend->new();
      $ref_dynamicLegend->Initialize("UNIX virtual memory percent used",
                                       "",
                                       "UNIX_MemUtil",
                                       "UNIX",
                                       $resmsg,
                                       "%",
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
  NetIQ::Nqext::CreateData("MemUtil/virtualPercentUsed", "MemVirtualUsage^^%", $dynamicLegend,  
     $resmsg, $virtualMemoryPercentUsed, "$detailedMsg", 0);   		 
	}
	if ($do_data_virtualMemoryKBFree eq "y") {    
  my $dynamicLegend = "";
  if($useNQACUtil == 1)
  {
    eval {
      my $ref_dynamicLegend = NetIQ::NQACUtil::NQDynamicLegend->new();
      $ref_dynamicLegend->Initialize("UNIX virtual memory free",
                                       "",
                                       "UNIX_MemUtil",
                                       "UNIX",
                                       $resmsg,
                                       "KB",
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
	    NetIQ::Nqext::CreateData("MemUtil/virtualKBFree", "MemVirtualKBFree^^KB", $dynamicLegend,  
	    	$resmsg, $virtualMemoryKBFree, "$detailedMsg", 0);   		 
	}

# Real memory (computational memory in use for AIX)
	$detailedMsg =  "Avail	" . $physicalMemoryKBFree . " KB\n" . 
					"Used	" . $physicalMemoryUsed . " KB\n" .
					"Total	" . $physicalMemorySize . " KB\n" .
					"Comp%	" . sprintf("%.2f", $realMemoryPercentUsed) . "%"; 
	if ($do_data_realMemoryPercentUsed eq "y") {    
  my $dynamicLegend = "";
  if($useNQACUtil == 1)
  {
    eval {
      my $ref_dynamicLegend = NetIQ::NQACUtil::NQDynamicLegend->new();
      $ref_dynamicLegend->Initialize("UNIX - AIX computational memory percent used",
                                       "",
                                       "UNIX_MemUtil",
                                       "UNIX",
                                       $resmsg,
                                       "%",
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

	    NetIQ::Nqext::CreateData("MemUtil/realPercentUsed", "RealMemUsage^^%", $dynamicLegend,  
	    	$resmsg, $realMemoryPercentUsed, "$detailedMsg", 0);   		 
	}

#Physical Memory
	$detailedMsg =  "Avail	" . $physicalMemoryKBFree . " KB\n" . 
					"Used	" . $physicalMemoryUsed . " KB\n" .
					"Total	" . $physicalMemorySize . " KB\n" .
					"Used%	" . sprintf("%.2f", $physicalMemoryPercentUsed) . "%"; 
	if ($do_data_physicalMemoryPercentUsed eq "y") {    
  my $dynamicLegend = "";
  if($useNQACUtil == 1)
  {
    eval {
      my $ref_dynamicLegend = NetIQ::NQACUtil::NQDynamicLegend->new();
      $ref_dynamicLegend->Initialize("UNIX physical memory percent used",
                                       "",
                                       "UNIX_MemUtil",
                                       "UNIX",
                                       $resmsg,
                                       "%",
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

	    NetIQ::Nqext::CreateData("MemUtil/physicalPercentUsed", "MemPhysUsage^^%", $dynamicLegend,  
	    	$resmsg, $physicalMemoryPercentUsed, "$detailedMsg", 0);   		 
	}
	if ($do_data_physicalMemoryKBFree eq "y") {    
  my $dynamicLegend = "";
  if($useNQACUtil == 1)
  {
    eval {
      my $ref_dynamicLegend = NetIQ::NQACUtil::NQDynamicLegend->new();
      $ref_dynamicLegend->Initialize("UNIX physical memory free",
                                       "",
                                       "UNIX_MemUtil",
                                       "UNIX",
                                       $resmsg,
                                       "KB",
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

	    NetIQ::Nqext::CreateData("MemUtil/physicalKBFree", "MemPhysKBFree^^KB", $dynamicLegend,  
	    	$resmsg, $physicalMemoryKBFree, "$detailedMsg", 0);   		 
	}
#Paging file
	$detailedMsg =  "Avail	" . $pagingSpaceKBFree . " KB\n" . 
					"Used	" . $pagingSpaceUsed . " KB\n" .
					"Total	" . $pagingSpaceSize . " KB\n" .
					"Used%	" . sprintf("%.2f", $pagingSpacePercentUsed) . "%"; 
	if ($do_data_pagingSpacePercentUsed eq "y") {    
  my $dynamicLegend = "";
  if($useNQACUtil == 1)
  {
    eval {
      my $ref_dynamicLegend = NetIQ::NQACUtil::NQDynamicLegend->new();
      $ref_dynamicLegend->Initialize("UNIX swap memory percent used",
                                       "",
                                       "UNIX_MemUtil",
                                       "UNIX",
                                       $resmsg,
                                       "%",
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
	    NetIQ::Nqext::CreateData("MemUtil/swapPercentUsed", "SwapUsage^^%", $dynamicLegend,  
	    	$resmsg, $pagingSpacePercentUsed, "$detailedMsg", 0);   		 
	}
	if ($do_data_pagingSpaceKBFree eq "y") {    
  my $dynamicLegend = "";
  if($useNQACUtil == 1)
  {
    eval {
      my $ref_dynamicLegend = NetIQ::NQACUtil::NQDynamicLegend->new();
      $ref_dynamicLegend->Initialize("UNIX swap memory free",
                                       "",
                                       "UNIX_MemUtil",
                                       "UNIX",
                                       $resmsg,
                                       "KB",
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
	    NetIQ::Nqext::CreateData("MemUtil/swapFreeKB", "SwapFree^^KB", $dynamicLegend,  
	    	$resmsg, $pagingSpaceKBFree, "$detailedMsg", 0);   		 
	}
} 

sub getSunOSData {

  my @results         = ();
  my $zfsUsage        = 0;
  my @rel             = split(/\./, $release);

  if (($rel[0] > 5) || ($rel[0] == 5 && $rel[1] >= 10)) {
      my $zcmd = "zonename";
      my $zone = NetIQ::Nqext::ExecCmd(
          "LC_MESSAGES=C;
          export LC_MESSAGES;
          $zcmd",
          0
      );

      chomp $zone;

      if (length($zone) > 0) {

          printd("We got data back from the zonename command\n");

          if ($zone ne "global") {
              $isNonGlobalZone = 1;
				printd("This is a non-global zone\n");
          }
      }

      $zcmd = "kstat -p -m zfs -n arcstats -s size | awk '{print \$NF}'"; 

      my $kstatOutput = NetIQ::Nqext::ExecCmd(
          "LC_MESSAGES=C; 
          export LC_MESSAGES;
          unset LD_LIBRARY_PATH;
          unset PERL5LIB;
          $zcmd", 
          0
      );

      chomp $kstatOutput;

      if (length($kstatOutput) > 0) {
          $zfsUsage = $kstatOutput / 1024;
      }

      printd("kstat returns $kstatOutput ZFS $zfsUsage (KB)\n");

  }

  # Get the physical memory size
  my $cmd     = "/usr/sbin/prtconf";
  my $details = "for memory size";
  my $lines   = NetIQ::Nqext::ExecCmd(
      "LC_MESSAGES=C; 
      export LC_MESSAGES; 
      $cmd", 
      2
 ); 

  printd("Running $cmd\nreturns [$lines]\n");

  if ( $lines =~ /Memory size:\s+(\d+)\s+Megabytes/ ) { 
      $physicalMemorySize = $1 * 1024;     
  } 
  elsif ( $lines =~ /Memory size:\s+(\d+)\s+Gigabytes/ ) { 
      $physicalMemorySize = $1 * 1024 * 1024;     
  } 
  elsif ( $lines eq "" || $lines =~ /Out of memory|Broken Pipe/ ) { 
      &ReportCommandError( $cmd, $lines );
      return; 
  } 
  else { 

      NetIQ::Nqext::CreateEvent( 
          $Sev_fail, 
          "There was trouble parsing output of the command \"$cmd\" $details" ,
			$Akpid, $resmsg, 0,
          "The returned text:\n$lines", 
          "", 
          0, 
          0
      );

      return; # failure

  }

  # Get the physical memory used
  if ($isNonGlobalZone == 0) {

      $cmd     = "vmstat 1 2";
      $details = "for memory amount free";
      $lines   = NetIQ::Nqext::ExecCmd(
          "LC_MESSAGES=C;
          export LC_MESSAGES;
          $cmd",
          2
      ); 

      printd("Running $cmd\nreturns [$lines]\n");

      if ( $lines eq "" ||  $lines =~ /Out of memory|Broken Pipe/ ) { 
          &ReportCommandError( $cmd, $lines );
          return;
      }

      # Remove "<<State change>>" and similar lines
      if ($lines =~ /<<.*>>/) {
          $lines =~ s/^.*<<(.*)>>//gm;
          $lines =~ s/^[\r\n]+//gm;
      }

      @results = split(/\n/,$lines); 
      if ( $results[1] =~ /\sr\sb\sw\s+swap\s+free/ ) { 

          if ($results[-1] =~ /^\s+(\d+)\s+(\d+)\s+(\d+)\s+(\d+)\s+(\d+)/) {

              $physicalMemoryUsed = $physicalMemorySize - $5;     

          } 
          else { 

              NetIQ::Nqext::CreateEvent( 
                  $Sev_fail, "There was trouble parsing output of the command \"$cmd\" $details" ,
					$Akpid, $resmsg, 0, "The returned text:\n$lines", "", 0, 0
              );
              return; 
          }
      }
      else { 
          NetIQ::Nqext::CreateEvent ($Sev_fail, 
			    "The headers of the ouput of the command \"$cmd\" have changed.  This KS needs to be updated" ,
			    $Akpid, $resmsg, 0, "The returned text:\n$lines", "", 0, 0
          );
          return; #failure
      }
  } 
  else {

      $physicalMemoryUsed = 0;

      # For non-global zones use prstat instead of vmstat
      $cmd = "prstat -Z 1 1 | tail -2 | awk '{print \$4}' | head -1";

      my $prstatOutput = NetIQ::Nqext::ExecCmd("LC_MESSAGES=C;export LC_MESSAGES;$cmd",0);

      chomp $prstatOutput;

      if (length($prstatOutput) > 0) {
          $prstatOutput =~ /^(\d+)(\w)$/;

          if ((length($1) > 0) && (length($2) == 1) && (($2 eq "K") || ($2 eq "M") || ($2 eq "G"))) {
              $physicalMemoryUsed = $1;

              if ($2 eq "M") {
                  $physicalMemoryUsed *= (1024);
              }
              elsif ($2 eq "G") {
                  $physicalMemoryUsed *= (1024 * 1024);
              }
              elsif ($2 ne "K") {
                  NetIQ::Nqext::CreateEvent(
                      $Sev_fail, 
                      "There was trouble parsing output of the command \"$cmd\" $details" ,
				        $Akpid, 
                      $resmsg, 
                      0, 
                      "The returned text:\n$lines", 
                      "", 
                      0, 
                      0
                  );
                  return;
              }
          } 
          else {
              printd("There was a problem parsing the prstat output, \"$prstatOutput\"\n");

              NetIQ::Nqext::CreateEvent (
                  $Sev_fail, 
                  "Error parsing output \"$prstatOutput\" from command \"$cmd\".",
                  $Akpid, 
                  $resmsg, 
                  "0", 
                  "Parsing error for prstat output", 
                  "", 
                  0, 
                  0
              );
              return;
          }
      } 
      else {
          printd("Nothing was returned from prstat, the prstat command probably failed\n");
          NetIQ::Nqext::CreateEvent(
          $Sev_fail, 
          "No data was returned from \"$cmd\".  Unable to determine physical memory used.",
          $Akpid, 
          $resmsg, 
          0, 
          "No data returned", 
          "", 
          0, 
          0
          );
          return; 
      }
  }

  printd("physicalMemoryUsed $physicalMemoryUsed ZFS Usage $zfsUsage\n");

  if ($isNonGlobalZone == 0) {
    $physicalMemoryUsed -= $zfsUsage;
  }

  printd("physicalMemoryUsed After ZFS calculation $physicalMemoryUsed \n");

  $cmd = "/usr/sbin/swap -l";

  $details = "for swapfile size and amount in use";

  $lines = NetIQ::Nqext::ExecCmd("LC_MESSAGES=C;export LC_MESSAGES;$cmd",2); 

  printd("Running $cmd\nreturns [$lines]\n");

  if ( $lines eq "" ||  $lines =~ /Out of memory|Broken Pipe/ ) { 
      &ReportCommandError( $cmd, $lines );
      return; #failure
  }
  @results = split(/\n/,$lines); 

  $pagingSpaceSize = 0;

  $pagingSpaceUsed = 0;

  if ( $results[0] =~ /swapfile\s+dev\s+swaplo\s+blocks\s+free/ ) { 
      for ( my $ctr = 1; $ctr < @results; $ctr++ ) {
          if ($results[$ctr] =~ /^(\S+)\s+(\S+)\s+(\d+)\s+(\d+)\s+(\d+)/ ) {
              $pagingSpaceSize += $4 / 2;      
              $pagingSpaceUsed += ($4 - $5) / 2;      
          }
          else { 
              NetIQ::Nqext::CreateEvent(
                  $Sev_fail, 
                  "There was trouble parsing output of the command \"$cmd\" $details" ,
                  $Akpid, 
                  $resmsg, 
                  0, 
                  "The returned text:\n@results", 
                  "", 
                  0, 
                  0
              );
              return; #failure
          }
      }
  } 
  else { 
      NetIQ::Nqext::CreateEvent(
          $Sev_fail, 
          "The headers of the ouput of the command \"$cmd\" have changed.  This KS needs to be updated" ,
		    $Akpid, 
          $resmsg, 
          0, 
          "The returned text:\n@results", 
          "", 
          0, 
          0
      );
      return; 
  }
  return 1; 
}

# From /proc/meminfo
# The Mem: and Swap: lines are not available in later versions of Linux.
#        total:    used:    free:  shared: buffers:  cached:
#Mem:  260042752 251555840  8486912        0 106090496 79970304
#Swap: 1069277184 17465344 1051811840
#MemTotal:       253948 kB
#MemFree:          8288 kB
#Buffers:        103604 kB
#Cached:          75052 kB
#SwapTotal:     1044216 kB
#SwapFree:      1027160 kB

sub getLinuxData{	
	my $cmd = "cat /proc/meminfo";
	my $details = "for physical memory size";
	my $lines = NetIQ::Nqext::ExecCmd("LC_MESSAGES=C;export LC_MESSAGES;$cmd",2); 
      printd("Running $cmd\nreturns [$lines]\n");

	if ( $lines =~ /MemTotal:\s+(\d+) kB/ ){ 
		$physicalMemorySize = $1;     
	} elsif ( $lines eq "" ||  $lines =~ /Out of memory|Broken Pipe/ ){ 
          &ReportCommandError( $cmd, $lines );
          return; #failure
	}else{ 
	    NetIQ::Nqext::CreateEvent ($Sev_fail, 
	    		"There was trouble parsing output of the command \"$cmd\" $details" ,
			$Akpid, $resmsg, 0, "The returned text:\n$lines", "", 0, 0);
	    return; #failure
	}

	$details = "for physical memory amount free";
		if ( $lines =~ /MemFree:\s+(\d+) kB/ ){ 
		$physicalMemoryUsed = $physicalMemorySize - $1;     
	}else{ 
	    NetIQ::Nqext::CreateEvent ($Sev_fail, 
	    		"There was trouble parsing output of the command \"$cmd\" $details" ,
			$Akpid, $resmsg, 0, "The returned text:\n$lines", "", 0, 0);
	    return; #failure
	}

	# Reduce the "Memory Used" by the amounts for "Buffers" and "Cached"
	
	if (($lines =~ /Buffers:\s+(\d+) kB/) && ($exclude eq "y")) {
		$physicalMemoryUsed -= $1;
	}
	if (($lines =~ /Cached:\s+(\d+) kB/) && ($exclude eq "y")) {
		$physicalMemoryUsed -= $1;
	}

	$details = "for pagefile size";
	if ( $lines =~ /SwapTotal:\s+(\d+) kB/ ){ 
		$pagingSpaceSize = $1;     
	}else{ 
	    NetIQ::Nqext::CreateEvent ($Sev_fail, 
	    		"There was trouble parsing output of the command \"$cmd\" $details" ,
			$Akpid, $resmsg, 0, "The returned text:\n$lines", "", 0, 0);
	    return; #failure
	}

	$details = "for pagefile amount free";
	if ( $lines =~ /SwapFree:\s+(\d+) kB/ ){ 
		$pagingSpaceUsed = $pagingSpaceSize - $1;     
	}else{ 
	    NetIQ::Nqext::CreateEvent ($Sev_fail, 
	    		"There was trouble parsing output of the command \"$cmd\" $details" ,
			$Akpid, $resmsg, 0, "The returned text:\n$lines", "", 0, 0);
		return; #failure
	}
	return 1; # success
}

# swapinfo -t
#             Kb      Kb      Kb   PCT  START/      Kb
#TYPE      AVAIL    USED    FREE  USED   LIMIT RESERVE  PRI  NAME
#dev     4194304  120612 4073692    3%       0       -    1  /dev/vg00/lvol2
#reserve       -  197296 -197296
#memory  1551156 1366688  184468   88%
#total   5745460 1684596 4060864   29%       -       0    -
sub getHPUXData {
my $details = "";

# Total amount of RAM installed
$physicalMemorySize = NetIQ::Nqext::CounterValue("UX Generic", "Physical Memory", "_Total");
printd("PHY SIZE = $physicalMemorySize\n");
$physicalMemorySize *= 1024;
printd("PHY SIZE kb = $physicalMemorySize\n");
$details = "libperfcnt, physicalMemorySize";
if ($physicalMemorySize < 0) {
  NetIQ::Nqext::CreateEvent($Sev_fail, 
  		"There was trouble accessing the performance library $details" ,
		$Akpid, $resmsg, 0, "", "", 0, 0);
  return; #failure
}

# Amount of physical memory in use
$physicalMemoryUsed = NetIQ::Nqext::CounterValue("UX Virtual Memory", "Physical Used", "_Total");
$details = "libperfcnt, physicalMemoryUsed";
if ($physicalMemoryUsed < 0) {
  NetIQ::Nqext::CreateEvent($Sev_fail, 
  		"There was trouble accessing the performance library $details" ,
		$Akpid, $resmsg, 0, "", "", 0, 0);
  return; #failure
}

# Invoke "swapinfo -t" to get swap memory usage
my $SwapCmd;
if (($agentOwner == 0) || ($agentVersion < 6)) {
  $SwapCmd = "swapinfo -t";
} else {
  $SwapCmd = "$ENV{'NQMAGT_HOME'}/bin/sudo swapinfo -t";
}

my $SwapLines = NetIQ::Nqext::ExecCmd("LC_MESSAGES=C;export LC_MESSAGES;$SwapCmd", 2);
printd("Running $SwapCmd returns [\n$SwapLines]\n");

$details = "for amount of swap on reserve by system";
if ($SwapLines =~ /reserve\s+(\S+)\s+(\S+)\s+(\S+)/) {
  # This number is not the same as the amount of ram installed.
  $reserveUsed = $2;
} elsif ($SwapLines eq "" || $SwapLines =~ /Out of memory|Broken Pipe/) {
    &ReportCommandError($SwapCmd, $SwapLines);
    return; #failure
} else {
    NetIQ::Nqext::CreateEvent($Sev_fail, 
    		"There was trouble parsing output of the command \"$SwapCmd\" $details" ,
		$Akpid, $resmsg, 0, "The returned text:\n$SwapLines", "", 0, 0);
    return; #failure
}

# The "memory" line is for any pseudo-swap area.
# Will be subtracted from total to get the actual amount of paging space.
$details = "for memory amount in use";
if ($SwapLines =~ /memory\s+(\S+)\s+(\S+)\s+(\S+)/) {
  # This number is not the same as the amount of RAM installed.
  $pseudoSwapSize = $1;
  $pseudoSwapUsed = $2;
  $pseudoSwapFree = $3;
} else {
  # Invoke "kmtune -q swapmem_on" to check the kernel swapmem_on value
  my $kmtunecmd;
  if (($agentOwner == 0) || ($agentVersion < 6)) {
    $kmtunecmd = "kmtune -q swapmem_on";
  } else {
    $kmtunecmd = "$ENV{'NQMAGT_HOME'}/bin/sudo kmtune -q swapmem_on";
  }

  my $swapmem_on = "0";
  my $swapmem_on_lines = NetIQ::Nqext::ExecCmd("LC_MESSAGES=C;export LC_MESSAGES;$kmtunecmd",2);
  printd("Running $kmtunecmd returns [$swapmem_on_lines]\n");
  if ($swapmem_on_lines =~ /swapmem_on\s+(\S+)\s+(\S+)/) {
    $swapmem_on = $1;
  }

  if ($swapmem_on eq "1") {
    # If memory paging is on, the "memory" line should appear.
    NetIQ::Nqext::CreateEvent($Sev_fail, 
    		"There was trouble parsing output of the command \"$SwapCmd\" $details" ,
		$Akpid, $resmsg, 0, "The returned text:\n$SwapLines", "", 0, 0);
    return; #failure
  }
}

$details = "for total memory size/use for memory and pagefile";
if ($SwapLines =~ /total\s+(\S+)\s+(\S+)\s+(\S+)\s+(\S+)\s+(\S+)\s+(\S+)\s+(\S+)/ ) {
  # The amount of real memory listed with this command as AVAIL is not the same as the amount of RAM installed.
  # Determine the actual amount of disk-based paging-space that is in-use by removing "memory" and "reserved" amounts from the "total".

  $pagingSpaceSize = $1 - $pseudoSwapSize;
  $pagingSpaceUsed = $2 - $pseudoSwapUsed - $reserveUsed;
} else {
  NetIQ::Nqext::CreateEvent($Sev_fail, 
  		"There was trouble parsing output of the command \"$SwapCmd\" $details" ,
		$Akpid, $resmsg, 0, "The returned text:\n$SwapLines", "", 0, 0);
  return; #failure
}

return 1; #success
}


# svmon -G
#
#               size      inuse       free        pin    virtual           
#memory       131062     128272       2790       6895     118651 
#pg space     131072      49623
#
#               work       pers       clnt
#pin            6895          0          0
#in use        80232      47557        483

# a frame is a 4k block of real memory
sub getAIXData{
	my $cmd = "";
	if (($agentOwner == 0) || ($agentVersion < 6)) {
		$cmd = "svmon";
	} else {
		$cmd = "$ENV{'NQMAGT_HOME'}/bin/sudo svmon";
	}
	my $details = "for memory size and amount in use";
	my $lines = NetIQ::Nqext::ExecCmd("LC_MESSAGES=C;export LC_MESSAGES;$cmd > /dev/null; $cmd",2); 
      printd("Running $cmd\nreturns [$lines]\n");

  if ($lines =~ /in use\s+(\d+)\s+(\d+)\s+(\d+)/) {
      $realMemoryUsed = 4 * $1;
  }

	if ( $lines =~ /memory\s+(\d+)\s+(\d+)\s+(\d+)\s+(\d+)\s+(\d+)/ ){  # numbers are in terms of frames
		$physicalMemorySize = 4 * $1;     
		$physicalMemoryUsed = 4 * $2;     
	} elsif ( $lines eq "" ||  $lines =~ /Out of memory|Broken Pipe/ ){ 
          &ReportCommandError( $cmd, $lines );
          return; #failure
	}else{ 
	    NetIQ::Nqext::CreateEvent ($Sev_fail, 
	    		"There was trouble parsing output of the command \"$cmd\" $details" ,
			$Akpid, $resmsg, 0, "The returned text:\n$lines", "", 0, 0);
	    return; #failure
	}
	$details = "for pagefile size and amount in use";
	if ( $lines =~ /pg space\s+(\d+)\s+(\d+)/ ){ 	
		$pagingSpaceSize = 4 * $1;     
		$pagingSpaceUsed = 4 * $2;     
	}else{ 
	    NetIQ::Nqext::CreateEvent ($Sev_fail, 
	    		"There was trouble parsing output of the command \"$cmd\" $details" ,
			$Akpid, $resmsg, 0, "The returned text:\n$lines", "", 0, 0);
	    return; #failure
	}
	return 1; # success
}

#branch into each platforms own way of retrieving the desired numbers
sub getNumbersFromOS{
	if ($sysname eq "SunOS") { # also need to deal with virtual interfaces 
		return(&getSunOSData);
	}elsif ($sysname eq "HP-UX") {  
		return(&getHPUXData);
	}elsif ($sysname eq "Linux") {  
		return(&getLinuxData);
	}elsif ($sysname eq "AIX") {  
		return(&getAIXData);
	}else{
        NetIQ::Nqext::CreateEvent($Int_Fail_Sev, "$sysname is not supported",
                          "The OS, $sysname, does not support this KS.",
                          "",0,0);
        goto KS_CLEANUP;
	}
}

#obtain data from system and crunch numbers to get desired results
sub getData{
	if(!defined(&getNumbersFromOS())){ # 
		printd("Failed to get OS-data\n");
		return; #failure of some sort
	}

	printd("PhysMemSize=$physicalMemorySize, PhysMemUsed=$physicalMemoryUsed\n");
	printd("PageSpaceSize=$pagingSpaceSize, PageSpaceUsed=$pagingSpaceUsed\n");
	printd("PseudoSwapSize=$pseudoSwapSize, PseudoSwapUsed=$pseudoSwapUsed, PseudoSwapFree=$pseudoSwapFree\n");
	printd("ReserveUsed=$reserveUsed\n");

	# Optionally include "reserved" area in pagespace calculations
	if ($do_use_reserved eq 'y') {
	  $pagingSpaceUsed += $reserveUsed;
	  printd("Add reserve: PageSpaceSize=$pagingSpaceSize, PageSpaceUsed=$pagingSpaceUsed\n");
	}
	
	$virtualMemorySize = $physicalMemorySize + $pagingSpaceSize;
	$virtualMemoryUsed = $physicalMemoryUsed + $pagingSpaceUsed;

	printd("VmSize=$virtualMemorySize, VmUsed=$virtualMemoryUsed\n");

	$virtualMemoryPercentUsed = 100 * $virtualMemoryUsed / $virtualMemorySize;
	$physicalMemoryPercentUsed = 100 * $physicalMemoryUsed / $physicalMemorySize;
  $realMemoryPercentUsed = 100 * $realMemoryUsed / $physicalMemorySize;

	# Optionally include pseudo-swap "memory" area in pagespace calculations
	# These numbers are already included in the virtual-memory figures
	if ($do_use_pseudo eq 'y') {
	  $pagingSpaceSize += $pseudoSwapSize;
	  $pagingSpaceUsed += $pseudoSwapUsed;
	  printd("Add pseudo: PageSpaceSize=$pagingSpaceSize, PageSpaceUsed=$pagingSpaceUsed\n");
	}

	$pagingSpacePercentUsed = $pagingSpaceSize ? (100 * $pagingSpaceUsed / $pagingSpaceSize) : 0;

	printd("VmPctUsed=$virtualMemoryPercentUsed, PhysMemPctUsed=$physicalMemoryPercentUsed, PageSpacePctUsed=$pagingSpacePercentUsed RealMemPctUsed=$realMemoryPercentUsed\n");

	$virtualMemoryKBFree = $virtualMemorySize - $virtualMemoryUsed;
	$physicalMemoryKBFree = $physicalMemorySize - $physicalMemoryUsed;
	$pagingSpaceKBFree = $pagingSpaceSize - $pagingSpaceUsed;

	printd("VmKBFree=$virtualMemoryKBFree, PhysMemKBFree=$physicalMemoryKBFree, PageSpaceKBFree=$pagingSpaceKBFree\n\n");
	
	if($physicalMemoryUsed > $physicalMemorySize && $sysname eq "SunOS" && $isNonGlobalZone == 1){
	    $isMemoryValueChanged = 1; 
		$physicalMemoryPercentUsed = 100;
		$physicalMemoryKBFree = 0;
		printd("As the physical memory usage has crossed more than the allocated [used = $physicalMemoryUsed [KB ]and allocated = $physicalMemorySize [KB]] in solaris zone, So instead of calculating percentage of memory usage more than 100 made it to 100 and memory free value to 0 [instead of negative value]\n");		
	}

	return 1;
}

####################################################################
#  ReportCommandError -- creates event when a failure has been detected
#       in ExecCmd.
#
#  Arguments:
#   $cmd -- command that failed
#   $lines -- output of the command
####################################################################
sub ReportCommandError
{
  my $cmd = shift;
  my $lines = shift;

  printd("Error detected in command\n");
  NetIQ::Nqext::CreateEvent ($Sev_fail, 
              "The command $cmd failed.  You may be out of virtual memory.",
              $Akpid, $resmsg, 0, "The returned text:\n$lines", "", 0, 0);
}

#begin the main section
if(defined(&getData())){ # only create events and data is there are no problems
	&createEvent(); #check thresholds and threshold crossing count and event if appropriate
	&createData();
}

KS_CLEANUP:

]]>
</Script>
</ScriptDef>

