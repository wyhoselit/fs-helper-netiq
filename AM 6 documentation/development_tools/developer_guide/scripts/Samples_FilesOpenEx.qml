<PROLOGUE>
<![CDATA[
	(c) 1996-2002 NetIQ Corporation.  All rights reserved.
]]>
</PROLOGUE>


<KSID>
  <Type>Regular</Type>
  <Name>NT_FilesOpen</Name>
  <Desc>Monitors the number of open files.</Desc>
  <Version>
    <AppManID>4.5.78.0.8</AppManID>
    <KSVerID>1.0</KSVerID>
  </Version>
  <NeedPWD>0</NeedPWD>
  <AdminOnly>0</AdminOnly>
  <UnixOnly>0</UnixOnly>
  <DataSrcID>0</DataSrcID>
  <Platform>-1</Platform>
</KSID>

<ObjType v3style="1" fullpath="0" dropfolderlist="0">
  <Type name="NT_MachineFolder"></Type>
</ObjType>

<Schedule>
  <Default type="interval" runmode="sched">
    <Interval>
      <Hour>0</Hour>
      <Minute>0</Minute>
      <Second>1800</Second>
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
  <Desc>Monitors the number of open files. Raises an event if the number of open files exceeds the threshold.</Desc>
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
  <Param name="TH_FILES">
    <Desc>Number of files open maximum threshold </Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>999999</Max>
    <Value>200</Value>
    <Unit> #-files</Unit>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="TH_TOTAL_FILES">
    <Desc>Total number of files opened.</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>999999</Max>
    <Value>2000</Value>
    <Unit>#-files</Unit>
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
  <Script language="VBScript">
<![CDATA[Dim NT 
Dim SYSTEM
Const UNITNUMBER = "^^#"
Const ErrorSeverity = 35

Sub Main()
	Dim dblValue
	Dim strProgID
	
	Dim dblTotalValue

	If NQEXT.IterationCount() = 1 Then
		strProgID = NQEXT.GetProgID ("NetiQAgent.NT", AppManID)
		Set NT = CreateObject (strProgID)
		Set SYSTEM = NT.System
	End If

	' Retrieve the counter value for the Server/Files Open counter
	dblValue = SYSTEM.CounterValue("Server", "Files Open", "")
	If dblValue = -1 Then
		NQEXT.CreateEvent ErrorSeverity, _
			"Failed to retrieve the counter for Server/Files Open.", _
			"AKP_NULL", "", 0, "", "", 0, 0
		Exit Sub
	End If

	' Retrieve the counter value for the Server/Files Opened Total counter
	dblTotalValue = SYSTEM.CounterValue ("Server", "Files Opened Total", "")
	If dblTotalValue = -1 Then
		NQEXT.CreateEvent ErrorSeverity, _
			"Failed to retrieve the counter for Server/Files Opened Total.", _
			"AKP_NULL", "", 0, "", "", 0, 0
		Exit Sub
	End If


	' Check threshold and raise an event if the threshold is exceeded
	If DO_EVENT = "y" Then
		Dim strDetailMsg

		If dblValue > TH_FILES Then
			strDetailMsg = "# of files open is " & dblValue & "; >TH = " & TH_FILES
			NQEXT.CreateEvent Severity, "High number of files opened.", _
				AKPID, "", 0, strDetailMsg, "", 0, 0
		End If
		
		If dblTotalValue > TH_TOTAL_FILES Then
			strDetailMsg = "Total # of files open is " & dblTotalValue & "; >TH = " & TH_TOTAL_FILES
			NQEXT.CreateEvent Severity, "High total number of files.", _
				AKPID, "", 0, strDetailMsg, "", 0, 0
		End If		
	End If

	' Collect data
	If DO_DATA = "y" Then
		NQEXT.CreateData 1, "Files Opened" & UNITNUMBER, "", "", dblValue, _
			"# of files open = " & dblValue, 0

		NQEXT.CreateData 2, "Total Files Opened" & UNITNUMBER, "", "", dblTotalValue, _
			"# of files open = " & dblTotalValue, 0
	End If
End Sub







]]>
</Script>
</ScriptDef>

