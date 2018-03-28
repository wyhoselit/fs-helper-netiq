<PROLOGUE>
<![CDATA[

]]>
</PROLOGUE>


<KSID>
  <Type>Regular</Type>
  <Name></Name>
  <Desc>Loading Test for Create Event for Windows </Desc>
  <Version>
    <AppManID>6.5</AppManID>
    <KSVerID>1.0</KSVerID>
  </Version>
  <NeedPWD>0</NeedPWD>
  <AdminOnly>0</AdminOnly>
  <UnixOnly>0</UnixOnly>
  <DataSrcID>0</DataSrcID>
  <Platform>-1</Platform>
  <OptionExplicit>0</OptionExplicit>
</KSID>

<ObjType fullpath="0" dropfolderlist="0" styleversion="3"></ObjType>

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
  <Param name="PRM_LogFolder">
    <Desc>LogFolder</Desc>
    <Delim></Delim>
    <Range></Range>
    <Unit></Unit>
    <Value>C:\temp</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_FOLDER_SELECT</I_Type>
    <Parent></Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="PRM_NumberOfLoop">
    <Desc></Desc>
    <Delim></Delim>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>100</Max>
    <Value>5</Value>
    <Unit></Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent></Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
</Parameter>

<ActionDef></ActionDef>

<AdvanceConfig></AdvanceConfig>

<ScriptDef>
  <Script language="VBScript">
<![CDATA[


Sub MyCreateEvent(i_strShortMsg)
	i_strObj = "NT_MachineFolder = " & NT_MachineFolder 
	NQEXT.CreateEvent 40, i_strShortMsg, AKPID, i_strObj,0.0, "","",0 , 0
		
	trace(i_strShortMsg)
End Sub


Function trace(msg)
'https://msdn.microsoft.com/en-us/library/314cz14s(v=vs.84).aspx
	Const ForReading = 1, ForWriting = 2, ForAppending = 8
	Const TristateUseDefault = -2, TristateTrue = -1, TristateFalse = 0

	If(Len(PRM_LogFolder) >0) Then
		Set objFSO=CreateObject("Scripting.FileSystemObject")
		logFilename = PRM_LogFolder & "\CreateEvent_" _
						& KPName _
						& "_" & JobID _
						& "_" & Year(Now()) & Right("00" & Month(Now()),2) & Right("00" & Day(Now()),2) _
						& ".log"
		'If Not objFSO.FileExists( logFilename ) Then
	        
		'	Set objFile = objFSO.CreateTextFile(logFilename,True)
		'	objFile.Write msg & vbCrlf 
		'	objFile.Close 
		'Else
		    Set objFile = objFSO.OpenTextFile(logFilename, ForAppending,True,TristateTrue)
			objFile.WriteLine( msg) 
			objFile.Close 
	
	    'End If
		
	End If

End Function


Sub Main


	For ascii = 65 To 90
	  For i = 1 To PRM_NumberOfLoop
		CurrentDate =  Right("00" & Month(Now()),2) &"/"& Right("00" & Day(Now()),2) &"/"& Year(Now())
		CurrentTime = CurrentDate & " "& Right("00" & Hour(Now()), 2) &":"& Right("00" &Minute(Now()),2) &":"& Right("00" & Second(Now()),2) 
	
		msg = "["& CurrentTime & "] Loading CreateEvent Testaaa"& Chr(ascii) & "_test00"& i
		MyCreateEvent msg
	  Next
	Next

	
	
	
End Sub
]]>
</Script>
</ScriptDef>

