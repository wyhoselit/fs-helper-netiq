<PROLOGUE>
<![CDATA[
	(c) 2002 NetIQ Corporation.  All rights reserved.
]]>
</PROLOGUE>


<KSID>
  <Type>Regular</Type>
  <Name>NT_CpuLoaded</Name>
  <Desc>Monitors CPU usage and queue length.</Desc>
  <Version>
    <AppManID>4.5.78.0.8</AppManID>
    <KSVerID>1.0</KSVerID>
  </Version>
  <NeedPWD>0</NeedPWD>
  <AdminOnly>0</AdminOnly>
  <UnixOnly>0</UnixOnly>
  <DataSrcID>0</DataSrcID>
  <Platform>0</Platform>
</KSID>

<ObjType v3style="1" fullpath="0" dropfolderlist="0">
  <Type name="NT_CPUFolder"></Type>
  <Type name="NT_CPUNumber"></Type>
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
  <Desc>Monitors CPU utilization and queue length. CPU usage can be over 100% for multiple CPUs. If CPU usage and queue length exceed thresholds, CPU is overloaded. "Overall Load?" monitors individual CPU ('n') or all CPUs ('y').</Desc>
  <Param name="DO_EVENT">
    <Desc>Event? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DO_DATA">
    <Desc>Collect data? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>n</Value>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DO_OVERALL">
    <Desc>Overall load? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>n</Value>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="TH_UTIL">
    <Desc>% CPU maximum threshold </Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>100</Max>
    <Value>90</Value>
    <Unit> %</Unit>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="TH_QLEN">
    <Desc>CPU queue length maximum threshold </Desc>
    <Type>Integer</Type>
    <Min>-1</Min>
    <Max>999</Max>
    <Value>2</Value>
    <Unit> #</Unit>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="Severity">
    <Desc>Event severity level</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>5</Value>
    <Unit> SevLevel</Unit>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_KSERR">
    <Desc>Severity for an unexpected KS error</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>35</Value>
    <Unit>SevLevel</Unit>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="AKPID">
    <Desc>Action Taken</Desc>
    <Value>AKP_NULL</Value>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
</Parameter>

<ActionDef></ActionDef>

<ScriptDef>
  <Script language="BasicScript">
<![CDATA[Dim NT As Object
Dim CPU As Object
Const UNITPERCENT = "^^%"

' This sub routine checks for the processor time, user time, and queue length 
' to see if they exceed the given thresholds for a given cpu, or the overall cpu
Sub CpuCheck(sCPUName As String)
	Dim dUserTime#, dPrivilegeTime#, dTotalTime#, dQueueLen#
	Dim sDetailMsg$, sObjectList$, sCPUMsg$
	Dim lStreamID As Long

	Dim sProcessNames As String
	Dim lRetCode As Long

	If (sCPUName = "") Then
		' Set the machine object as the resource. This will cause the machine object to blink
		' if there is an event.
		sObjectList = "NT_CPUFolder = " + NT_CPUFolder
		lStreamID = 0
		sCPUMsg = "Overall CPU"
	Else
		' Set the individual cpu name as the resource. This will cause the individual cpu object
		' to blink if there is an event for each individual cpu.
		sObjectList = "NT_CPUNumber = " + sCPUName
		lStreamID = Val(sCPUName)
		sCPUMsg = "CPU# " + sCPUName
	End If

	dTotalTime = CPU.UtilValue("PROCESSOR", sCPUName)
	dUserTime  = CPU.UtilValue("USER", sCPUName)
	If dTotalTime = -1 Or dUserTime = -1 Then
		' A return value of -1 indicates a failure to retrieve the value of the counter
		MSActions PRM_KSERR, "Counter not found", "AKP_NULL", sObjectList, _
			"Processor or User counter not found (Proc: " & Cstr(dTotalTime) & _
			", User: " & Cstr(dUserTime) & ")" 
		Exit Sub 
	End If

	If dTotalTime > dUserTime Then
		dPrivilegeTime = dTotalTime - dUserTime
	Else
		dPrivilegeTime = 0
	End If

	If IterationCount() = 1 Then
		If DO_DATA = "y" Then
			DataHeader "PROCESSOR Utilization - " & sCPUMsg & UNITPERCENT, 0, lStreamID
		End If
	End If

	If DO_EVENT = "y" And dTotalTime > TH_UTIL Then
		dQueueLen = CPU.QueueLengthValue
		If dQueueLen = -1 Then
			MSActions PRM_KSERR, "Counter not found", "AKP_NULL", sObjectList, _
				"The queue length counter could not be found" 
			Exit Sub 
   		End If

		' if TH_QLEN = -1 ignore query length value and raise event 
		' else if query length value exceeds threshold value then raise event
		If TH_QLEN = -1 Then
			lRetCode = CPU.TopUsageValue(5, sProcessNames, 1)
			sDetailMsg = sCPUMsg + " utilization% is " & Format$(dTotalTime, "0.00") & _
				"; >TH = " & Cstr(TH_UTIL) & chr$(10) & chr$(10) & _
				"Top 5 processes are:" & chr$(10) & chr$(10) & sProcessNames
			MSActions Severity, sCPUMsg & " Overloaded", AKPID, sObjectList, sDetailMsg 
		Elseif dQueueLen > TH_QLEN Then
			lRetCode = CPU.TopUsageValue(5, sProcessNames, 1)
		   	sDetailMsg = sCPUMsg + " utilization% is " & Format$(dTotalTime, "0.00") & "; >TH = " & _
				Cstr(TH_UTIL)  & "   AND" & chr$(10) & "CPU queue length is " & _
				Cstr(dQueueLen) & "; >TH = " & Cstr(TH_QLEN) & chr$(10) & chr$(10) & _
				"Top 5 processes are:" & chr$(10) & chr$(10) & sProcessNames
   	   		MSActions Severity, sCPUMsg & " Overloaded", AKPID, sObjectList, sDetailMsg 
		End If
	End If
	
	If DO_DATA = "y" Then
        sDetailMsg = sCPUMsg + " utilization% is: " & chr$(10) & _
        	"Privileged " & Format$(dPrivilegeTime, "0.00") & chr$(10) & _
			"User " & Format$(dUserTime, "0.00") & chr$(10) & _
			"Total " & Format$(dTotalTime, "0.00")
		DataLog lStreamID, dTotalTime, sDetailMsg
	End If
End Sub



Sub Main()
	Dim sCPUName$, sProgID$
	Dim iNumberCPU As Integer

	If IterationCount() = 1 Then
		' Retrieve the prog id of the NetIQ NT MO COM object
		sProgID = MCGetMOID ("NetiQAgent.NT", AppManID)
		Set NT = CreateObject (sProgID)
		Set CPU = NT.CPU
	End If

 	iNumberCPU = ItemCount(NT_CPUNumber, ",")
	If iNumberCPU = 1 Or DO_OVERALL = "n" Then
		' Check each individual CPU in the object list
		For I = 1 To iNumberCPU
			sCPUName = Item$(NT_CPUNumber, I,, ",")
			CpuCheck sCPUName
		Next I
	Else
		' Just check the overall CPU usage
		CpuCheck ""
	End If
End Sub











]]>
</Script>
</ScriptDef>

