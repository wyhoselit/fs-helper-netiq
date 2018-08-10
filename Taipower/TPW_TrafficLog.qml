<PROLOGUE>
<![CDATA[

]]>
</PROLOGUE>


<KSID>
  <Type>Regular</Type>
  <Name>TPW_TrafficLog</Name>
  <Desc>Get Traffic Log FIle data</Desc>
  <Version>
    <AppManID>9.18.0810.040</AppManID>
    <KSVerID>1.5</KSVerID>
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
  <Desc>Get Traffic Log File with [bandwidth total] Format</Desc>
  <Param name="FDR_Monitoring">
    <Desc>Monitoring</Desc>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_TrafficFolder">
    <Desc>Traffic Log Folder</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>9999</Size>
    <Value>C:\TPW_KS</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_FOLDER_SELECT</I_Type>
    <Parent>FDR_Monitoring</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_TrafficFile">
    <Desc>Traffic File name with </Desc>
    <Type>String</Type>
    <Size>500</Size>
    <Value>traffic-log</Value>
    <ReqInput>0</ReqInput>
    <Parent>FDR_Monitoring</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_UpdateFrequency">
    <Desc>Update Frequency in Minutes</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>100</Max>
    <Value>5</Value>
    <Unit>minutes</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FDR_Monitoring</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_BandwidthMB">
    <Desc>Threshold for Bandwidth usage (MB)</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>99999</Max>
    <Value>200</Value>
    <Unit>MB</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FDR_Monitoring</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_Utilization">
    <Desc>Threshold for Utilization</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>99999</Max>
    <Value>60</Value>
    <Unit>%</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FDR_Monitoring</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="FDR_Event">
    <Desc>Event Setting</Desc>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="Severity_NotUpdate">
    <Desc>Severity for not update, 0 for not create Event.</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>40</Max>
    <Value>8</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FDR_Event</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="Severity_utilization">
    <Desc>Event Severity level for utilization exceed threshold. 0 for not create event.</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>40</Max>
    <Value>15</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FDR_Event</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="Severity_BandwidthMB">
    <Desc>Severity for BandwidthMB, 0 for ignore</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>40</Max>
    <Value>20</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FDR_Event</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_TraceLevel">
    <Desc>Tracing Level: Set to 1 for global ks tracing to the mctrace.log, 2 for Event and mctrace.log</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>2</Max>
    <Value>0</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FDR_Events</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="FDR_Data">
    <Desc>Data Collection Setting</Desc>
    <ReqInput>0</ReqInput>
    <Parent>FDR_Monitor</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DO_Data">
    <Desc>Collect data? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_Data</Parent>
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

<AdvanceConfig></AdvanceConfig>

<ScriptDef>
  <Script language="VBScript">
<![CDATA[
Dim version : version = "9.18.0810.040"
'### Edit by slowhand

Private glngJobID
Private gstrResourceName
Private eventMsgShort
Private eventMsgDetail


Sub MyCreateEvent(i_nSeverity, i_strShortMsg, i_strDetailMsg)
	
	Dim i_strObj
	
	If bCreateProxyEvent = False Then

		NQEXT.CreateEvent i_nSeverity, i_strShortMsg, AKPID, gstrResourceName,0.0, i_strDetailMsg,"",0 , 0
	Else
		' create proxy event To support proxy maintenance
		NQEXT.CreateProxyEvent i_nSeverity, i_strShortMsg, AKPID, gstrResourceName, 0, i_strDetailMsg
	End If
End Sub
Const cstrQuo = """"


Sub MyCreateData(i_info,legend,value,detail )

    Dim streamID
    Dim dynaLegend

    streamID = "TrafficLog::"  & i_info
    dynaLegend = legend
                            
 NQEXT.CreateData CStr(streamID), legend, dynaLegend, gstrResourceName, value, detail, 0

End Sub


' Turn on QTrace debugging on KS level
Sub NQTrace(strMessage)
  If PRM_TraceLevel > 0 Then
     NQExt.QTrace "FSRD_TPW_Traffic - " & strMessage 
     If PRM_TraceLevel > 1 Then 
		MyCreateEvent 40, "FSRD: "& strMessage, "FSRD: "& strMessage
	 End If
	
	
  End If
End Sub


Function GetTrafficFile()
	NQTrace "GetTrafficFile Start"
	Dim isFound,isChecked 
	
	Dim oFile
	Dim lstFile : Set lstFile = Nothing
	Dim Legend
	
	'isFound = False
	isChecked = False 
	
	Dim goFS    : Set goFS    = CreateObject("Scripting.FileSystemObject")
	
	On Error Resume Next
	    
	For Each oFile In goFS.GetFolder(PRM_TrafficFolder).Files

	     NQTrace "GetTrafficFile: " & oFile.Name &  oFile.DateLastModified
		
		If Instr(oFile.Name , PRM_TrafficFile ) > 0 Then
		
			If lstFile Is Nothing Then
				Set lstFile = oFile ' the first could be the last
			Else
	      		If lstFile.DateLastModified < oFile.DateLastModified Then
		
			          Dim name : name = lstFile.name
			          ' Delete old File
			            'goFS.DeleteFile(lstFile.Path)
			          lstFile.Delete True
			          If Err Then
			             NQTrace "GetTrafficFile: Error deleting:" & Name & " - " & Err.Description
			          Else
		            	 NQTrace "GetTrafficFile: Deleted:" & Name
			          End If 'If Err Then'
			
			          Set lstFile = oFile
		         End If 'If lstFile.DateLastModified < oFile.DateLastModified Then
	      	End If 'If lstFile Is Nothing Then
	      	
	      	'isFound = True
	      	
		End If 'If Instr(oFile.Name , "traffic-log.") > 0 Then
		
	   
	
	Next 'For Each oFile In goFS.GetFolder(PRM_TrafficFolder).Files
	
	On Error GoTo 0
	 
	'check last file
	If lstFile Is Nothing Then
		NQTrace "GetTrafficFile: cannot get log File @ " & PRM_TrafficFolder &"\"& PRM_TrafficFile
		
		If Severity_NotUpdate > 0 Then
			eventMsgShort = "No latest traffic log file was found."
			
			NQTrace "GetTrafficFile:  CreateEvent: " & eventMsgShort
			
			eventMsgDetail = eventMsgShort & vbCrlf & PRM_TrafficFolder & "\" & PRM_TrafficFile
			MyCreateEvent Severity_NotUpdate, eventMsgShort , eventMsgDetail
		End If 'If Severity_NotUpdate > 0 Then
		If DO_Data = "y" Then
			legend = "Traffic log File status^^up-down" 
			NQTrace "GetTrafficFile:  CreateData: " & legend
			
			eventMsgDetail = eventMsgShort & vbCrlf & PRM_TrafficFolder & "\" & PRM_TrafficFile
			MyCreateData  legend , legend, 0 , eventMsgDetail

		End If ' If DO_Data = "y" Then			
		Set lstFile = Nothing
		Set oFile = Nothing
		Set goFs = Nothing
		NQTrace "GetTrafficFile: Exit with no lstFile"
		Exit Function
	End If
	
	'Bandwidth utilization(%) over threshold.
	Dim updateAt : updateAt = DateDiff("n",lstFile.DateLastModified,Now)
	NQTrace "GetTrafficFile: Last File " &  lstFile.Name & "@u:" & lstFile.DateLastModified & "/c:" &  Now & "@diff:"& updateAt
	Dim isCollected: isCollected = inStr(lstFile.Path, ".collected")
	If isCollected > 1 then
	  NQTrace "GetTrafficFile: Data Collected " & lstFile.Path
	  isChecked = True
	End If 'If isCollected > 1 then

	Dim objFileToRead : Set objFileToRead = goFS.OpenTextFile(lstFile.Path,1)
	Dim strLine, total, bandwidth, utilization , trafficDetail
	total = -1
	bandwidth = -1
	Do While Not objFileToRead.AtEndOfStream
       strLine = objFileToRead.ReadLine()
       trafficDetail = trafficDetail & vbCrlf & strLine 
       NQTrace "GetTrafficFile: Read: " & strLine
       
       Dim thisVal : thisVal =  Split(strLine, " ")

       NQTrace "GetTrafficFile: Ubound: " &  Ubound(thisVal)
       If(Ubound(thisVal) = 1) then
        bandwith = CDbl(thisVal(0))
        total = CDbl(thisVal(1))
        Exit Do
       End If 'If(Ubound(thisVal) = 1)
       'Do something with the line
	  Loop 'Do While
	  
	  objFileToRead.Close
	  Set objFileToRead = Nothing

	  NQTrace "GetTrafficFile- bandwith: " & bandwith
	  NQTrace "GetTrafficFile- total: " &  total
	  
	If total > 0 & bandwidth >= 0 Then
			
		utilization = bandwith /  total *100
		NQTrace "GetTrafficFile- utilization: " &  utilization

		If Not isChecked Then
			' New 
			'1.Bandwidth usage(MB) over threshold.
		
    		If Severity_BandwidthMB > 0 And  bandwith > PRM_BandwidthMB   Then
    			eventMsgShort = "Bandwidth usage(MB) over threshold." 
				eventMsgDetail =  "Bandwidth usage(MB) "& bandwith &" over threshold("& PRM_BandwidthMB &")."  & vbCrlf & trafficDetail
				NQTrace "GetTrafficFile- CreateEvent " & eventMsgShort
				
				MyCreateEvent Severity_BandwidthMB, eventMsgShort , eventMsgDetail
    		End If'If PRM_BandwidthMB > 0 Then
    		'2. Bandwidth utilization(%) over threshold.
    		If Severity_utilization > 0 And utilization > PRM_Utilization Then
    			eventMsgShort = "Bandwidth utilization(%) over threshold." 
				eventMsgDetail =  "Bandwidth utilization(%) "& utilization &"  over threshold("& PRM_Utilization &")."  & vbCrlf & trafficDetail
				NQTrace "GetTrafficFile- CreateEvent " & eventMsgShort
				
				MyCreateEvent Severity_utilization, eventMsgShort , eventMsgDetail
  		
    		End If 'If PRM_Utilization > 0 Then
		End If ' If isCollect < 1 Then
'DO_Data
			If DO_Data = "y" Then
'(Data stream):
'  Legend: Traffic Bandwidth usage

					legend = "Traffic Bandwidth usage^^MB" 
					eventMsgDetail = trafficDetail
					NQTrace "GetTrafficFile- MyCreateData " & legend
					MyCreateData  "TrafficeLog-" & legend , legend, bandwith, eventMsgDetail
'2 Legend: Total bandwidth(MB)

					legend = "Traffic Total bandwidth^^MB" 
					eventMsgDetail = trafficDetail
					NQTrace "GetTrafficFile- MyCreateData " & legend
					MyCreateData  "TrafficeLog-" & legend , legend, total, eventMsgDetail
'3. Legend: Bandwidth utilization(%)
					legend = "Traffic Bandwidth utilization^^%" 
					eventMsgDetail = trafficDetail
					NQTrace "GetTrafficFile- MyCreateData " & legend
					MyCreateData  "TrafficeLog-" & legend , legend, utilization, eventMsgDetail

			End If
			
  
	Else
		' get format Error
		If Severity_NotUpdate > 0 And Not isChecked  Then
			
			eventMsgShort = "traffic log file format error."
			NQTrace "GetTrafficFile- MyCreateEvent " & eventMsgShort
			eventMsgDetail = eventMsgShort & vbCrlf & trafficDetail & vbCrlf & lstFile.Path
			MyCreateEvent Severity_NotUpdate, eventMsgShort , eventMsgDetail
		End If ' If Severity_NotUpdate > 0 & isCollected = 1  Then
		
	End If 'If total > 0 & bandwidth >= 0 Then
	
	If Not isChecked  Then
	
		Dim date: date = Replace( FormatDateTime( lstFile.DateLastModified ,vbShortdate) ,"/","") & "_"
 		Dim time: time = Replace(FormatDateTime(lstFile.DateLastModified,vbShorttime), ":", "") & "_"

		Dim mvname: mvname =  lstFile.Path & "_" & date & time & ".collected"
		NQTrace "GetTrafficFile: Rename file to " &  mvname
		If goFs.FileExists(mvname) Then
			goFs.DeleteFile mvname
		End If
	  goFS.MoveFile lstFile.Path , mvname
	End If
	
'4.  Legend: Traffic log status
'  (value Is 0 Or 100, successfully To get data Is 100, Else Is 0)
	Dim logFileState : logFileState = 0
	
	If updateAt > PRM_UpdateFrequency  Then
		logFileState = 0 
		NQTrace "GetTrafficFile: outdate" 
		If Severity_NotUpdate > 0 Then
			
			eventMsgShort = "traffic log file not update over threshold."
			
			NQTrace "GetTrafficFile- CreateEvent  " & eventMsgShort
					
			eventMsgDetail = eventMsgShort & vbCrlf 
			eventMsgDetail = eventMsgDetail & "GetTrafficFile: Last File " &  lstFile.Name & vbCrlf 
			eventMsgDetail = eventMsgDetail & "Modified @ " & lstFile.DateLastModified & vbCrlf 
			eventMsgDetail = eventMsgDetail & "Now:" &  Now & vbCrlf 
			eventMsgDetail = eventMsgDetail & "diff: " & updateAt & " min >" & PRM_UpdateFrequency & " min"
							 
			MyCreateEvent Severity_NotUpdate, eventMsgShort , eventMsgDetail
		End If 'If Severity_NotUpdate > 0 Then
	Else
	
		logFileState = 100
	End If
	If DO_Data = "y" Then
		legend = "Traffic log File status^^up-down" 
		
		NQTrace "GetTrafficFile: " & legend & ": State" &   logFileState
		eventMsgDetail = eventMsgShort & vbCrlf & PRM_TrafficFolder & "\" & PRM_TrafficFile
		MyCreateData  "TrafficeLog-" & legend , legend, logFileState , eventMsgDetail
	
	End If ' If DO_Data = "y" Then	
		
	Set lstFile = Nothing
	Set oFile = Nothing
	Set goFs = Nothing
	
	'NQTrace "isFound: " & isFound
	
	NQTrace "GetTrafficFile End"

End Function 'GetTrafficFile()



Sub Main

      glngJobID = NQExt.GetJobID()
      gstrResourceName = "NT_MachineFolder = " & NT_MachineFolder

		NQTrace "version: " & version
		NQTrace "Main: Enter for job ID = " & CStr(glngJobID)
		NQTrace "PRM_TrafficFolder:" & PRM_TrafficFolder
		NQTrace "PRM_TrafficFile:" & PRM_TrafficFile
		NQTrace "PRM_UpdateFrequency:" & PRM_UpdateFrequency
		NQTrace "PRM_BandwidthMB:" & PRM_BandwidthMB
		NQTrace "PRM_Utilization:" & PRM_Utilization
		NQTrace "Severity_NotUpdate:" & Severity_NotUpdate
		NQTrace "Severity_utilization:" & Severity_utilization
		NQTrace "Severity_BandwidthMB:" & Severity_BandwidthMB
		NQTrace "PRM_TraceLevel:" & PRM_TraceLevel
		NQTrace "DO_Data:" & DO_Data
	
		GetTrafficFile
	


      
      NQTrace "Main: Exit"

End Sub
]]>
</Script>
</ScriptDef>

