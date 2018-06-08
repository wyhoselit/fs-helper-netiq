<PROLOGUE>
<![CDATA[

]]>
</PROLOGUE>


<KSID>
  <Type>Regular</Type>
  <Name>PICRD_NT_NumOfProc</Name>
  <Desc>Monitors the number of processesv Filter by process name. </Desc>
  <Version>
    <AppManID>8.1.82.0</AppManID>
    <KSVerID>1.6</KSVerID>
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
  <Type name="NT_WindowsOS"></Type>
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
  <Desc>Measures the total number of processes. Raises an event if the total number of processes exceeds the threshold.</Desc>
  <Param name="DO_EVENT">
    <Desc>Raise event? (y/n)</Desc>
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
  <Param name="FilterProcess">
    <Desc>Filter Process name</Desc>
    <Delim>,</Delim>
    <Value>svchost.*</Value>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="TH_PROCS">
    <Desc>Total processes threshold </Desc>
    <Delim></Delim>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>9999</Max>
    <Value>2</Value>
    <Unit>#</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent></Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="PRM_Operator">
    <Desc>Comparison Operator for threshold</Desc>
    <Value><![CDATA[>]]></Value>
    <ReqInput>0</ReqInput>
    <I_Type><![CDATA[I_COMBOBOX(<,=,>,<>)]]></I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="HowMany">
    <Desc>Number of top processes to be displayed</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>9999</Max>
    <Value>10</Value>
    <Unit>#</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN()</I_Type>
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
'### Copyright (c) 2016 NetIQ Corporation. All rights reserved.
'### VERSION: 8.1.82.0



'### This KS can be dropped on the machine or above.  It graphs on the total# of
'### the current processes.  It can be set up for threshould checking on #processes.  
'### The detail message shows the list of processes.

Dim objNT As Object
Dim objNTCPU As Object
Dim objNTSystem As Object
Dim glngNumProcessors As Long
Const PADLEN = 33 
Const PADLEN1 = 15
Const UNITNUMBER = "^^#"
Const MC_VERSION4 = "4.0"

' Added for ENG282924

Sub DoData(ByVal strStream As Variant, ByVal strLegend As String, ByVal strRes As String, ByVal dblVal As Double, ByVal strLong As String, ByVal strDynaLegend As String)
  Dim objFS As Object
  Dim lngFile As Long
  Dim lngDelete As Long
  Dim strSchema As String
  
  Set objFS = CreateObject("Scripting.FileSystemObject")
  
  If objFS.FileExists(strLong) Then
      lngFile = 1
      lngDelete = 1
  Else
      lngFile = 0
      lngDelete = 0
  End If

  Set objFS = Nothing
  
  CreateData strStream, strLegend, strDynaLegend, strRes, dblVal, strLong, lngFile, strSchema, _
      -1, -1.0, -1.0, lngDelete
End Sub

Function MyGetProgID (progid As String) As String
  Dim version As String

  MCVersion "netiqmc.exe", version
  If version < "3.0" Then
      MyGetProgID = progid
  Else
      MyGetProgID = MCGetMOID (progid,AppManID)
  End If
End Function

Function PadString(s, n)
  if (n-Len(s) > 0) THEN
      PadString = s & Space(n - Len(s))
  Else
      PadString = s & " "
  End IF
End Function

Function GetProcHeader

  GetProcHeader = PadString("Process Name", PADLEN) & " " & _
              PadString("PID", PADLEN1) & " " & _
              "% Processor Time" & chr(10)  
End Function

Sub GetOneProc (ResultString As String, ProcName As String, _
          ProcID As String,  CPUTime As String)
  ResultString = ResultString & _
      PADString(ProcName, PADLEN) & " " & _
      PadString(ProcID, PADLEN1) & " " & _
      CPUTime & chr(10)
End Sub

Sub GetNumberOfProcessors()

      Dim lngReturnCode As Long
      Dim varInstances As Variant
      Dim varInstanceCount As Variant
      Dim varErrorMessage As Variant

      ' Get the number of processors just once - value saved in memory afterwards while job running
      ' Avoiding this static counter fetch every iteration
      If glngNumProcessors = 0 Then
              lngReturnCode = objNTSystem.EnumCounterInstance("", "Processor", "% Processor Time", 0, varInstances, varInstanceCount, varErrorMessage)
              If CLng(varInstanceCount) > 1 Then
                      If InStr(1, varInstances,  "_Total") Then
                              glngNumProcessors = CLng(varInstanceCount) - 1  ' Need to subtract 1 because of the _Total instance
                      Else
                              glngNumProcessors = CLng(varInstanceCount)
                      End If
              Else
                      glngNumProcessors = 1
              End If
      End If
       
End Sub

Function ProcessStringWithPID (ProcessString As String) As String
  Dim ProcessName As String
  Dim ProcessID As String
  Dim CPUTime As String
  Dim ResultString As String
  Dim tmp1 As Long
  Dim tmp2 As Long
  Dim cnt_findProc As Long
  Dim regEx
  
  if ProcessString = "" Then
      ProcessStringWithPID = ProcessString
  Else
      cnt_findproc = ItemCount(ProcessString, ":") -1
      if (cnt_findproc < 0) Then
          'error returned from MO
          MSActions Severity, "Invalid process list", AKPID, "", "The MO returns invalid process list."
      End If
QTrace "ProcessString" & ProcessString  'ENG223453
       
      ResultString = GetProcHeader
      For I = 1 To cnt_findproc
          oneproc = Item$(ProcessString, I,, ":")
'QTrace "oneproc: " & oneproc  'ENG223453
          tmp1 = InStr(oneproc, "/")
          tmp2 = InStr(oneproc, "\")
          if (tmp1 = 0 or tmp2 = 0 or tmp2 <=tmp1) Then
              GoTo nextone
          End If
          ProcessName = Mid(oneproc, 1, tmp1-1)
'QTrace "ProcessName" & ProcessName  'ENG223453
          Set regEx = CreateObject("VBScript.RegExp")
		  regEx.IgnoreCase = True
		  regEx.Pattern = FilterProcess
		  
'MSActions 40, "RE.Test(ProcessName)", AKPID, "", regEx.Test(ProcessName)  'ENG223453
		  If regEx.Test(ProcessName) Then

	          ProcessID = Mid(oneproc, tmp1+1, tmp2-tmp1-1)
	          CPUTime = Mid(oneproc, tmp2 + 1)
	          QTrace "NT_Processes: " & ProcessName & " has CPU time [ProcCount = " & glngNumProcessors & "] of " & CPUTime
	          If glngNumProcessors > 1 Then
	              CPUTime = (CPUTime / glngNumProcessors)
	              QTrace "NT_Processes: " & ProcessName & " now has CPU time [after] of " & CPUTime
	          End If
    	      
        	  GetOneProc ResultString, ProcessName, ProcessID, CPUTime
        End If
          
nextone:
      Next I
  End If
  ProcessStringWithPID = ResultString
End Function

Sub Main()
  Dim result As Double
  Dim result1 As Double
  Dim detailmsg As String
  Dim AgtMsg As string
  Dim newAgtMsg As String
  Dim strVersion As String
  Dim progid$
  Dim varAgtMsg As Variant
  Dim varNewAgtMsg As Variant

  If IterationCount() = 1 Then
      glngNumProcessors = 0
      progid = MyGetProgId  ("NetiQAgent.NT")
      Set objNT = CreateObject (progid)
      Set objNTCPU = objNT.CPU
      Set objNTSystem = objNT.System
  End If
  
  
  MCVersion "netiqmc.exe", strVersion
  
  GetNumberOfProcessors
      
  result = objNTCPU.TopUsageValueEx(0, varAgtMsg, 1)
  
  If result < 0 Then
      MSActions Severity, "Failed on CPU MO", AKPID, "", "Failed on the NT CPU Managed Object"
  End If
  
  newAgtMsg = ProcessStringWithPID(Cstr(varAgtMsg))
  
  result = Linecount(newAgtMsg) - 2

  
  If DO_EVENT = "y" Then
  	detailmsg = "Total # of ("& FilterProcess &") processes is " & Cstr(result) & "; "&  PRM_Operator &"TH = " & Cstr(TH_PROCS) & chr$(10) & newAgtMsg  
	shortmsg =  "Found " & Cstr(result) & " processes "& PRM_Operator &"TH = " & Cstr(TH_PROCS) &" ("& FilterProcess &") Is running"
	
	If PRM_Operator = ">" And  result > TH_PROCS Then
          MSActions Severity, shortmsg , AKPID, "", detailmsg  'ENG223453
    End If
	If PRM_Operator = "<" And  result < TH_PROCS Then
          MSActions Severity, shortmsg, AKPID, "", detailmsg  'ENG223453
    End If
	If PRM_Operator = "=" And  result = TH_PROCS Then
          MSActions Severity, shortmsg, AKPID, "", detailmsg  'ENG223453
    End If
	If PRM_Operator = "<>" And  result <> TH_PROCS Then
          MSActions Severity, shortmsg , AKPID, "", detailmsg  'ENG223453
    End If
  	
  End If

  If DO_DATA = "y" Then
      DoData 1, "Found # of processes ("& FilterProcess &") " & UNITNUMBER, "", result, newAgtMsg, ""  
  End If
End Sub
]]>
</Script>
</ScriptDef>

