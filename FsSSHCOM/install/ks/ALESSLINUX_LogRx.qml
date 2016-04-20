<PROLOGUE>
<![CDATA[

]]>
</PROLOGUE>


<KSID>
  <Type>Regular</Type>
  <Name>General_AsciiLogRX</Name>
  <Desc>Monitors an ASCII text file for specific strings and messages using regular expression.</Desc>
  <Version>
    <AppManID>7.0.0.0</AppManID>
    <KSVerID>1.1</KSVerID>
  </Version>
  <NeedPWD>0</NeedPWD>
  <AdminOnly>0</AdminOnly>
  <UnixOnly>0</UnixOnly>
  <DataSrcID>0</DataSrcID>
  <Platform>-1</Platform>
  <OptionExplicit>0</OptionExplicit>
</KSID>

<ObjType fullpath="0" dropfolderlist="0" styleversion="3">
  <Type name="NT_MachineFolder"></Type>
</ObjType>

<Schedule>
  <Default type="interval" runmode="sched">
    <Interval>
      <Hour>0</Hour>
      <Minute>0</Minute>
      <Second>3600</Second>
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
  <Desc>Scans a specified text file for changes since the last interval using regular expression. After the first interval, an event is raised if the number of lines matching the search criteria exceeds the threshold.</Desc>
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
  <Param name="FileName">
    <Desc>File name (full path)</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>500</Size>
    <Value>C:\temp\test.txt</Value>
    <ReqInput>1</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="CaseSensitive">
    <Desc>Case sensitive? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>n</Value>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="Find">
    <Desc>Find pattern (regular expression)</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>32000</Size>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="TH_USAGE">
    <Desc>Threshold for matching lines </Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>99999</Max>
    <Value>0</Value>
    <Unit>#</Unit>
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
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="AKPID">
    <Desc>Action taken</Desc>
    <Value>AKP_NULL</Value>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
</Parameter>

<ActionDef></ActionDef>

<AdvanceConfig></AdvanceConfig>

<ScriptDef>
  <Script language="BasicScript">
<![CDATA[
'### Please do not remove the following comments.
'### Version string added by setQMLVersion.exe during build process.
'### Copyright (c) 2006 NetIQ Corporation. All rights reserved.
'### VERSION: 7.0.158.0
'### Copyright (c) 1995 - 2004 NetIQ Corp. All rights reserved.
'###
'### Filename:  General_AsciiLogRX.qml
'### Branch:    main
'### $Revision: #3 $
'###
'### General_AsciiLogRX.qml
'###
'### A dumb file reader/filter.  Reports the number of lines containing the search strings.
'###
'### Assumption:
'###	- the file is an ascii file
'###	- line size is < 256
'###	- text is appended but not removed
'###

Dim NT As Object
Dim Sys As Object
Const UNITNUMBER = "^^#"
Dim offset As Long
Dim PreFileCreateTime As Long
Dim DigSig As String

Function MyGetProgID (progid As String) As String
	Dim version As String
	MCVersion "netiqmc.exe", version
	If version < "3.0" Then
		MyGetProgID = progid
	Else
		MyGetProgID = MCGetMOID (progid,AppManID)
	End If
End Function

Sub Main()

 	Dim result As Double
	Dim detailmsg As String
	Dim resname As String
	Dim ErrorCode As Variant
	Dim AgtMsg As Variant
	Dim ErrorMsg As Variant
	Dim EndOffset As Variant
	Dim FileCreateTime As Variant
  Dim progid As String

	resname = "NT_MachineFolder = " & NT_MachineFolder

	If IterationCount() = 1 Then
		If Not FileExists(FileName) Then
			MCAbort resname, "File " & FileName & " does not exists."
		End If

		progid = MyGetProgId  ("NetiQAgent.NT")
		Set NT = CreateObject (progid)
      Set Sys = NT.System
  End If

	If IterationCount() = 1 Then
		offset = 0
		PreFileCreateTime = 0
	End If

	On Error Resume Next

	result = Sys.LogRx(FileName, Find, offset, PreFileCreateTime, CaseSensitive, "", "y", AgtMsg, ErrorCode, ErrorMsg, EndOffset, DigSig, FileCreateTime)

	If (Err.Number = 423) Then
		MCAbort resname,"The KS only runs on AppManager 6.0 or later"
	End If

	On Error Goto 0

	If ErrorCode < 0 Then
		If ErrorCode = -1 Then
			' Terminate the job.
			MCAbort resname, ErrorMsg
		End If

		If ErrorCode = -2 Then
			' Informational message
			MSActions 25, "Detail message truncated", AKPID, resname, ErrorMsg
		End If
	End If

	If DO_EVENT = "y" Then
		If IterationCount() > 1 Then
			If result > TH_USAGE Then
				detailmsg = "# matching lines for pattern " & Find & " in " & FileName & " is " & Cstr(result) & "; >TH = " & Cstr(TH_USAGE) & chr$(10)
				If ErrorCode >= 0 Then
					' Display the AgtMsg only if it is not truncated
					detailmsg = detailmsg & AgtMsg
				End If
				MSActions Severity, "# occurrences high", AKPID, resname, detailmsg
			End If
		End If
	End If

	If DO_DATA = "y" Then
		If IterationCount() = 1 Then
			DataHeader "Match " & Find & " in " & FileName & UNITNUMBER, 0, 1
		End If
  	DataLog 1, result, AgtMsg
	End If
	offset = EndOffset
	PreFileCreateTime = FileCreateTime
End Sub
]]>
</Script>
</ScriptDef>

