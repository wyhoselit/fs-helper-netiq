<KSID>
  <Type>Regular</Type>
  <Name>PIC_Memory Overload_90%_1</Name>
  <Desc>Monitors utilization of physical memory, virtual memory, and paging files.</Desc>
  <Version>
    <AppManID>8.1.139.0</AppManID>
    <KSVerID>1.1</KSVerID>
  </Version>
  <NeedPWD>0</NeedPWD>
  <AdminOnly>0</AdminOnly>
  <UnixOnly>0</UnixOnly>
  <DataSrcID>0</DataSrcID>
  <Platform>-1</Platform>
  <OptionExplicit>1</OptionExplicit>
  <OriginKSName>NT_MemUtil</OriginKSName>
</KSID>

<ObjType fullpath="0" dropfolderlist="0" styleversion="3">
  <Type name="NT_PagingFileFolder"></Type>
  <Type name="NT_PhysicalMemObj"></Type>
  <Type name="NT_VirtualMemObj"></Type>
</ObjType>

<Schedule>
  <Default type="interval" runmode="sched">
    <Interval>
      <Hour>0</Hour>
      <Minute>0</Minute>
      <Second>300</Second>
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
  <Desc>Monitors the use of physical memory, virtual memory, and paging files. Raises an event if memory use exceeds any threshold. If the agent computer is a virtual machine, you can choose to collect physical memory usage from the virtual machine performance data. Click Help for more information.</Desc>
  <Param name="FDR_EventNotification">
    <Desc>Event Notification</Desc>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_SeverityFail">
    <Desc>Event severity when job fails</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>5</Value>
    <Unit>Severity</Unit>
    <ReqInput>1</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FDR_EventNotification</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DO_EVENT_Physical">
    <Desc>Raise event if physical memory usage exceeds threshold?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_EventNotification</Parent>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="Sev_Physical">
    <Desc>Event severity when physical memory usage exceeds threshold</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>5</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <Parent>DO_EVENT_Physical</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DO_EVENT_Virtual">
    <Desc>Raise event if virtual memory usage exceeds threshold?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_EventNotification</Parent>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="Sev_Virtual">
    <Desc>Event severity when virtual memory usage exceeds threshold</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>5</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <Parent>DO_EVENT_Virtual</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DO_EVENT_Paging">
    <Desc>Raise event if paging file usage exceeds threshold?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_EventNotification</Parent>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="Sev_Paging">
    <Desc>Event severity when paging file usage exceeds threshold</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>5</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <Parent>DO_EVENT_Paging</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="FDR_Monitoring">
    <Desc>Monitoring</Desc>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_UseVMCounters">
    <Desc>Use virtual machine performance counters if available?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_Monitoring</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="FDR_Thresholds">
    <Desc>Thresholds</Desc>
    <ReqInput>0</ReqInput>
    <Parent>FDR_Monitoring</Parent>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="TH_Physical">
    <Desc>Threshold - Maximum physical memory usage</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>100</Max>
    <Value>90</Value>
    <Unit>%</Unit>
    <ReqInput>0</ReqInput>
    <Parent>FDR_Thresholds</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="TH_Virtual">
    <Desc>Threshold - Maximum virtual memory usage</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>100</Max>
    <Value>90</Value>
    <Unit>%</Unit>
    <ReqInput>0</ReqInput>
    <Parent>FDR_Thresholds</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="TH_Paging">
    <Desc>Threshold - Maximum paging file usage</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>100</Max>
    <Value>70</Value>
    <Unit>%</Unit>
    <ReqInput>0</ReqInput>
    <Parent>FDR_Thresholds</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="FDR_DataCollection">
    <Desc>Data Collection</Desc>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DO_DATA_Physical">
    <Desc>Collect data for physical memory usage?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>n</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_DataCollection</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DO_DATA_Virtual">
    <Desc>Collect data for virtual memory usage?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>n</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_DataCollection</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DO_DATA_Paging">
    <Desc>Collect data for paging file usage?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>n</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_DataCollection</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="AKPID">
    <Desc>Action Taken</Desc>
    <Value>1</Value>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
</Parameter>

<ActionDef>
  <Action id="1">
    <OnNewEvt>1</OnNewEvt>
    <KS ctrl="start" name="PIC-Action_SysLogSender(MemUtil)">
      <RunAtMS>1</RunAtMS>
      <ActSched useuitime="0" uitype="1"></ActSched>
    </KS>
  </Action>
</ActionDef>

<AdvanceConfig>
  <EventOp>
    <OccurCnt nCount="1" nInterval="1">0</OccurCnt>
    <StateChange evtsev="22" autoack="1"></StateChange>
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
  <Script language="VBScript">
<![CDATA[
'### Please do not remove the following comments.
'### Version string added by setQMLVersion.exe during build process.
'### Copyright (c) 2017 NetIQ Corporation. All rights reserved.
'### VERSION: 8.1.139.0



Const UNIT_PERCENT = "^^%"
Const VMWARE_COUNTER_AVAILABILITY = "VMWARE_COUNTERS"
Const VM_MEM_PERFOBJ = "VM Memory"
Const VM_MEM_ACTIVE_CTR = "Memory Active in MB"
Const VM_MEM_LIMIT_CTR = "Memory Limit in MB"
Const VM_MEM_MAPPED_CTR = "Memory Mapped in MB"
Const MAX_LONG = 2147483647.0
Const cintTraceLevel = 0        ' Set to 1 for global ks tracing to the mctrace.log

Private objNT
Private objNTSystem
Private objNTMemory

Private gbVirtualAvailable
Private gbUsingVirtual ' Set to True when the value gets actually collected successfully
Private gstrLRKeyName
Private glngJobIteration
Private glngJobID


' Turn on QTrace debugging on KS level
Sub NQTrace(strMessage)
      If (cintTraceLevel > 0) Then
              If Len(strMessage) < 150 Then
                      NQExt.QTrace "NT_MemUtil - " & strMessage & "                                          "
              Else
                      NQExt.QTrace "NT_MemUtil - " & strMessage & "                 "
              End If
      End If
End Sub



' Retrieve a value from the local repository - pass in the unique key name
Function GetLRValue(ByVal strKey)
      Dim bOK
      Dim varRet

      bOK = False
      bOK = NQExt.DictionaryRetrieveValue(strKey, varRet)       ' Takes [BSTR, VARIANT]
      
      If bOK Then
              GetLRValue = CStr(varRet)
              NQTrace "GetLRValue:  Returning value = " & CStr(varRet)
      Else
              GetLRValue = CStr("")
      End If

End Function


Sub SetLRValue(ByVal strKey, ByVal strValue)
      Dim lngRet
          
      lngRet = NQExt.DictionaryInsertValue(strKey, strValue)    ' Takes [BSTR, BSTR]

      If lngRet <> 0 Then     
              NQTrace "SetLRValue: Failed to insert value for " & strKey & ", Error: " & CStr(lngRet)
      End If     
End Sub 



Sub Main()
      Dim dblPhysicalMemory
      Dim dblCommittedBytes
      Dim dblCommitLimit
      Dim dblVirtualMemory
      Dim dblPageFile
      Dim dblPageFileMax
      Dim strEventMsg
      Dim strDetailMsg
      Dim dblVMLimit
      Dim dblVMTotal
      Dim dblVMUsedMB
      Dim strVirtualCountersAvail
      Dim strPhysMemResource
      Dim strVirtualMemResource
      Dim strPagingResource

      glngJobIteration = NQExt.IterationCount()
      glngJobID = NQExt.GetJobID()
      gbVirtualAvailable = True
      gbUsingVirtual = False ' Set to True when the value gets actually collected successfully
      strPhysMemResource = ""
      strVirtualMemResource = ""
      strPagingResource = ""

      dblPhysicalMemory = 0
      dblCommittedBytes = 0
      dblCommitLimit = 0
      dblVirtualMemory = 0
      dblPageFile = 0
      dblPageFileMax = 0
      dblVMLimit = 0
      dblVMTotal = 0
      dblVMUsedMB = 0

      gstrLRKeyName = CStr(glngJobID) & "_" & VMWARE_COUNTER_AVAILABILITY

      NQTrace "Main: Enter for job iteration " & CStr(glngJobIteration) & " of job ID " & CStr(glngJobID)

   	If glngJobIteration = 1 Then
              Set objNT = CreateObject("NetIQAgent.NT")
   		    Set objNTSystem = objNT.System
              Set objNTMemory = objNT.Memory
   	End If

      ' See if we've saved the status of VMWare counters to the LR to know whether they are usable 
      ' on this agent (after the first job iteration)
      If (glngJobIteration > 1) Then
              strVirtualCountersAvail = ""
              strVirtualCountersAvail = GetLRValue(gstrLRKeyName)
              If CStr(strVirtualCountersAvail) <> "" Then
                      If CStr(strVirtualCountersAvail) = "0" Then
                              NQTrace "Main: From the local repository, we know the virtual counters are not available on this agent"
                              gbVirtualAvailable = False
                      End If
              End If
      End If


      ' Physical memory usage
      If NT_PhysicalMemObj <> "" Then

              strPhysMemResource = "NT_PhysicalMemObj = " & NT_PhysicalMemObj

              ' Use virtual counters, if available and desired
              dblVMLimit = 0
              dblVMTotal = 0
              If ((PRM_UseVMCounters = "y") And (gbVirtualAvailable = True)) Then
              
                      ' Memory limit for virtual machine
                      NQTrace "Main: Retrieving VM counters - get the mem limit set for this VM"
                      dblVMLimit = objNTSystem.CounterValue(VM_MEM_PERFOBJ, VM_MEM_LIMIT_CTR, "")
                      dblVMLimit = CDbl(dblVMLimit)
                      NQTrace "Main: VM Memory\\Memory Limit In MB counter value returned = " & CStr(dblVMLimit) & " [using if > 0 and not over max long size]"

                      ' Ensure memory limit set for VM - if it is not, use memory mapped
                      If dblVMLimit <= 0 Or (dblVMLimit >= MAX_LONG) Then
                              ' VM memory limit not set, set to over max size, or it could not be found on agent, 
                              ' so try mapped memory setting
                              NQTrace "Main: Since VM memory limit not found or set to its max (or unexpected) value, retrieving VM Memory\\Memory Mapped In MB counter"
                              dblVMTotal = objNTSystem.CounterValue(VM_MEM_PERFOBJ, VM_MEM_MAPPED_CTR, "")
                              dblVMTotal = CDbl(dblVMTotal)
                              If dblVMTotal > 0 Then
                                      ' VM mapped memory level is set, so using it as total available
                                      NQTrace "Main: VM Memory\\Memory Mapped In MB counter was found, so using it as total = " & CStr(dblVMTotal)
                              Else
                                      NQTrace "Main: VM Memory\\Memory Mapped In MB counter not available, so not using virtual counters on this agent"
                              End If 

                      Else
                              ' VM memory limit is set
                              dblVMTotal = dblVMLimit
                              NQTrace "Main: VM Memory\\Memory Limit In MB counter was found, so using it as total = " & CStr(dblVMTotal)
                      End If

                      ' Only retrieve VM memory in use if a memory limit is set; if it is not, no need
                      ' to try and retrieve the value
                      If dblVMTotal > 0 Then
                              gbUsingVirtual = True
                              SetLRValue gstrLRKeyName, CStr("1")
                              NQTrace "Main: Retrieved VM memory limit or mapped in MB [total available] of " & CStr(dblVMTotal) & " MB"
                              dblVMUsedMB = objNTSystem.CounterValue(VM_MEM_PERFOBJ, VM_MEM_ACTIVE_CTR, "")
                              dblVMUsedMB = CDbl(dblVMUsedMB)
                              If dblVMUsedMB >= 0 Then
                                      NQTrace "Main: Retrieved VM memory in-use of " & CStr(dblVMUsedMB) & " MB"
                                      If dblVMTotal >= dblVMUsedMB Then
                                              dblPhysicalMemory = CDbl((dblVMUsedMB / dblVMTotal) * 100)
                                              NQTrace "Main: % of physical memory for VM in-use = " & CStr(dblPhysicalMemory)
                                      Else
                                              NQTrace "Main: VM memory limit retrieved is less than used value retrieved, not using VM counters!"
                                              gbUsingVirtual = False
                                              SetLRValue gstrLRKeyName, CStr("0")
                                      End If

                              Else
                                      NQTrace "Main: Unable to retrieve VM memory in use, so not using VM counters!"
                                      gbUsingVirtual = False
                                      SetLRValue gstrLRKeyName, CStr("0")
                              End If
                      Else
                              gbUsingVirtual = False
                              SetLRValue gstrLRKeyName, CStr("0")
                              NQTrace "Main: VM memory limit is not set or could not be retrieved, not using VM counters!"
                      End If
              End If ' end if trying to use VM counters

              ' If we are not using VM counter values, collect physical host metrics
              If gbUsingVirtual = False Then
                      NQTrace "Main: We are not using the VM counters, so retrieving physical memory usage via OS counters by calling Memory.PhysUsageValue()"
                      dblPhysicalMemory = objNTMemory.PhysUsageValue(True)
              End If


              ' Check result and raise event for threshold crossing, if necessary
		        If CDbl(dblPhysicalMemory) < 0 Then
                      NQTrace "Main: dblPhysicalMemory is negative value, so raising event for inability to get the physical memory used counter values"
                      strEventMsg = "Error attempting to retrieve counter values for physical memory usage"
                      strDetailMsg = "Unable to read counter for physical memory - either the VMWare counter or physical Memory object counter could not be accessed."
                      NQExt.CreateEvent PRM_SeverityFail, strEventMsg, AKPID, strPhysMemResource, 0.0, strDetailMsg, "", 0, 0 
		        Else
                      NQTrace "Main: dblPhysicalMemory was retrieved, found to be " & CStr(dblPhysicalMemory)
              		If DO_EVENT_Physical = "y" And (CDbl(dblPhysicalMemory) > CDbl(TH_Physical)) Then
                              If gbUsingVirtual = False Then
                                      strEventMsg = "Physical memory usage on system exceeded threshold"
              			            strDetailMsg = "Physical memory usage on this computer is " & FormatNumber(dblPhysicalMemory, 2, -1) & " %, which exceeds the threshold of " & CStr(TH_Physical) & " %."
                              Else
                                      strEventMsg = "Physical memory usage on virtual machine exceeded threshold"
                                      strDetailMsg = "Physical memory usage on this virtual machine is " & FormatNumber(dblPhysicalMemory, 2, -1) & " %, which exceeds the threshold of " & CStr(TH_Physical) & " %."
                              End If
                              NQExt.CreateEvent Sev_Physical, strEventMsg, AKPID, strPhysMemResource, 0.0, strDetailMsg, "", 0, 0 
              		End If
	            End If

      End If ' end if physical memory treeview object
      

      ' Virtual memory usage
	    If NT_VirtualMemObj <> "" Then
              strVirtualMemResource = "NT_VirtualMemObj=" & NT_VirtualMemObj

              If ((DO_EVENT_Virtual = "y") Or (DO_DATA_Virtual = "y")) Then
                      NQTrace "Main: For virtual memory monitoring, calling System.CounterValue() for Memory\\Committed Bytes counter"
                      dblCommittedBytes = objNTSystem.CounterValue("Memory", "Committed Bytes", "")
                      dblCommittedBytes = CDbl(dblCommittedBytes)
                      NQTrace "Main: System.CounterValue() returned " & CStr(dblCommittedBytes) & " for Memory\\Committed Bytes counter"

                      NQTrace "Main: For virtual memory monitoring, calling System.CounterValue() for Memory\\Commit Limit counter"
      		        dblCommitLimit = objNTSystem.CounterValue("Memory", "Commit Limit", "")
                      dblCommitLimit = CDbl(dblCommitLimit)
                      NQTrace "Main: System.CounterValue() returned " & CStr(dblCommitLimit) & " for Memory\\Commit Limit counter"

      		        If dblCommittedBytes = -1 Or dblCommitLimit <= 0 Then
                              ' If either value is -1, meaning the counter could not be retrieved, or if commit limit is 0, such that
                              ' we cannot do the calculation below
                              NQTrace "Main: dblCommittedBytes or dblCommitLimit were returned as negative values, so raising event for inability to get the virtual memory counter values"
                              strEventMsg = "Error attempting to retrieve counter values for virtual memory usage"
                              strDetailMsg = "Unable to read counter(s) for committed bytes or commit limit (Bytes: " & CStr(dblCommittedBytes) & ", Limit: " & CStr(dblCommitLimit) & ")"
                              NQExt.CreateEvent PRM_SeverityFail, strEventMsg, AKPID, strVirtualMemResource, 0.0, strDetailMsg, "", 0, 0 
      		        Else
                              NQTrace "Main: Calculating virtual memory % in use"
              		        dblVirtualMemory = CDbl(dblCommittedBytes / dblCommitLimit * 100)
              		        If DO_EVENT_Virtual = "y" And (CDbl(dblVirtualMemory) > CDbl(TH_Virtual)) Then
              			            strEventMsg = "Virtual Memory usage is above threshold set"
              			            strDetailMsg = "Virtual memory usage % is " & FormatNumber(dblVirtualMemory, 2, -1) & ", greater than threshold of " & CStr(TH_Virtual) & "% that was set."
                                      NQExt.CreateEvent Sev_Virtual, strEventMsg, AKPID, strVirtualMemResource, 0.0, strDetailMsg, "", 0, 0 
              		        End If
       	            End If
              End If

      End If ' end if virtual memory treeview object


      ' Paging file usage
	    If NT_PagingFileFolder <> "" Then

              strPagingResource = "NT_PagingFileFolder=" & NT_PagingFileFolder

              If DO_EVENT_Paging = "y" Or DO_DATA_Paging = "y" Then
                      NQTrace "Main: For paging file monitoring, calling System.CounterValue() for Paging File\\% Usage\\_Total counter"
      		        dblPageFile = objNTSystem.CounterValue("Paging File", "% Usage", "_Total")
                      dblPageFile = CDbl(dblPageFile)
                      NQTrace "Main: System.CounterValue() returned " & CStr(dblPageFile) & " for Paging File\\% Usage\\_Total counter"

                      NQTrace "Main: For paging file monitoring, calling System.CounterValue() for Paging File\\% Usage Peak\\_Total counter"
      		        dblPageFileMax = objNTSystem.CounterValue("Paging File", "% Usage Peak", "_Total")
                      dblPageFileMax = CDbl(dblPageFileMax)
                      NQTrace "Main: System.CounterValue() returned " & CStr(dblPageFileMax) & " for Paging File\\% Usage Peak\\_Total counter"

      		        If dblPageFile = -1 Or dblPageFileMax = -1 Then
                              ' If either value is -1, meaning the counter could not be retrieved, raise an event for failure
                              NQTrace "Main: dblPageFile or dblPageFileMax were returned as negative values, so raising event for inability to get the paging file counter values"
                              strEventMsg = "Error attempting to counter values for paging files"
                              strDetailMsg = "Unable to read counter values for paging file(s). Please ensure paging files are enabled on this agent computer."
                              NQExt.CreateEvent PRM_SeverityFail, strEventMsg, AKPID, strPagingResource, 0.0, strDetailMsg, "", 0, 0 
      		        Else
                      		If DO_EVENT_Paging = "y" And (CDbl(dblPageFile) > CDbl(TH_Paging)) Then
      			                    strEventMsg = "Paging file usage is above threshold set"
      			                    strDetailMsg = "Paging file % usage is " & FormatNumber(dblPageFile, 2, -1) & ", greater than threshold of " & CStr(TH_Paging) & " % that was set."
                                      NQExt.CreateEvent Sev_Paging, strEventMsg, AKPID, strPagingResource, 0.0, strDetailMsg, "", 0, 0 
                      		End If
       	            End If

              Else
                      NQTrace "Main: User not monitoring paging files in this job"
              End If

      End If  ' end if paging folder treeview object

      
      '
      ' Data Collection 
      '
	    If NT_PhysicalMemObj <> "" And DO_DATA_Physical = "y" Then
      
              If gbUsingVirtual = False Then
		                strDetailMsg = objNTMemory.PhysUsageAgtMsg(TRUE)
                      NQTrace "Main: Creating datastream for physical memory usage (OS counter)"
              Else
                      ' Construct detail message from gathered metrics - can assume
                      ' both values collected are valid
                      strDetailMsg = "Virtual machine memory usage: " & Chr(10) & _
                                     "Avail    : " & CStr(dblVMTotal - dblVMUsedMB) & " (MB)" & Chr(10) & _
                                     "Used     : " & CStr(dblVMUsedMB) & " (MB)" & Chr(10) & _
                                     "VM Total : " & CStr(dblVMTotal) & " (MB)" & Chr(10) & _
                                     "% In Use : " & FormatNumber(dblPhysicalMemory, 2, -1) & " %"

                      NQTrace "Main: Creating datastream for physical memory usage (VMWare counters)"
              End If

              ' Use stream ID 0 for physical memory
              NQExt.CreateData 0, "MemPhysUsage" & UNIT_PERCENT, "", strPhysMemResource, FormatNumber(dblPhysicalMemory, 2, -1), strDetailMsg, 0, "", -1, -1, -1, 0

      End If  ' end if collecting phys mem data

      
      If NT_VirtualMemObj <> "" And DO_DATA_Virtual = "y" Then
              strDetailMsg = "Avail =  " & FormatNumber((dblCommitLimit - dblCommittedBytes)/1024, 2, -1) & " KB" & Chr(10) & _
              		       "Used =   " & FormatNumber(dblCommittedBytes/1024, 2, -1) & " KB" & Chr(10) & _
              			   "Total =  " & FormatNumber(dblCommitLimit/1024, 2, -1) & " KB" & Chr(10) & _
              			   "Used % = " & FormatNumber(dblVirtualMemory, 2, -1)
                  
              ' Use stream ID 1 for virtual memory
              NQTrace "Main: Creating datastream for virtual memory usage"
              NQExt.CreateData 1, "MemVirtualUsage" & UNIT_PERCENT, "", strVirtualMemResource, dblVirtualMemory, strDetailMsg, 0, "", -1, -1, -1, 0
  	End If

      
	    If NT_PagingFileFolder <> "" And DO_DATA_Paging = "y" Then
		        strDetailMsg = "Used % = " & FormatNumber(dblPageFile, 2, -1) & Chr(10) & _
			                   "PeakUsed % = " & FormatNumber(dblPageFileMax, 2, -1)
              
              ' Use stream ID 2 for paging file usage
              NQTrace "Main: Creating datastream for paging file usage"
              NQExt.CreateData 2, "MemPGFileUsage" & UNIT_PERCENT, "", strPagingResource, dblPageFile, strDetailMsg, 0, "", -1, -1, -1, 0
	    End If
      
      NQTrace "Main: Exit"

End Sub
]]>
</Script>
</ScriptDef>

