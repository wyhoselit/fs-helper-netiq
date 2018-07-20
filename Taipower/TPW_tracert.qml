<PROLOGUE>
<![CDATA[

]]>
</PROLOGUE>


<KSID>
  <Type>Regular</Type>
  <Name>tp_tracert</Name>
  <Desc>Check ip available and utility using tracert</Desc>
  <Version>
    <AppManID>9.18.703.006</AppManID>
    <KSVerID>1.3</KSVerID>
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
  <Desc>Check ip available and utility using tracert</Desc>
  <Param name="FDR_Monitoring">
    <Desc>Monitoring</Desc>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_IPList">
    <Desc>Ip Lists (comma separated, without spaces)</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>9999</Size>
    <Value>www.hinet.net,172.16.88.10,tw.yahoo.com,www.taipower.com.tw</Value>
    <ReqInput>0</ReqInput>
    <Parent>FDR_Monitoring</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_ResponseTime">
    <Desc>Threshold for Response Time Event</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>99999</Max>
    <Value>200</Value>
    <Unit>msec</Unit>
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
  <Param name="Severity_NotResponse">
    <Desc>Severity for not response, 0 for not create Event.</Desc>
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
  <Param name="Severity_ResponseTime">
    <Desc>Event Severity level for response time exceed response time threshold. 0 for not create event.</Desc>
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
  <Param name="AKPID">
    <Desc>Action Taken</Desc>
    <Value>AKP_NULL</Value>
    <ReqInput>0</ReqInput>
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
</Parameter>

<ActionDef></ActionDef>

<AdvanceConfig></AdvanceConfig>

<ScriptDef>
  <Script language="VBScript">
<![CDATA[
Function Console(strCmd)

	strobj = "NT_MachineFolder = " & NT_MachineFolder 	
	
'https://gist.github.com/simply-coded/a06d1adc4c6c96e1282bcb9be6e55ed7
'@description: Run command prompt command and get its output.
'@author: Jeremy England ( SimplyCoded )    
  Dim Wss, Cmd, Return, Output
  Set Wss = CreateObject("WScript.Shell")
  Set Cmd = Wss.Exec("cmd.exe")
  Cmd.StdIn.WriteLine strCmd & " 2>&1"
  Cmd.StdIn.Close
  While InStr(Cmd.StdOut.ReadLine, ">" & strCmd) = 0 : Wend
  Do : Output = Cmd.StdOut.ReadLine
    If Cmd.StdOut.AtEndOfStream Then 
    	Exit Do 
    Else 
    	If Len(Output) > 0 Then
		    'MyCreateEvent 40, "From CMD: " & Output, Output ,strobj
	    	Return = Return & Output & vbCrlf
	    End If
   	End If
  Loop
  Console = Return
  'https://stackoverflow.com/questions/6060876/vbscript-getting-results-from-shell
End Function



Sub MyCreateEvent(i_nSeverity, i_strShortMsg, i_strDetailMsg,i_strObj)
	
	If bCreateProxyEvent = False Then

		NQEXT.CreateEvent i_nSeverity, i_strShortMsg, AKPID, i_strObj,0.0, i_strDetailMsg,"",0 , 0
	Else
		' create proxy event To support proxy maintenance
		NQEXT.CreateProxyEvent i_nSeverity, i_strShortMsg, AKPID, i_strObj, 0, i_strDetailMsg
	End If
End Sub
Const cstrQuo = """"


Sub MyCreateData(i_info,legend,value,detail ,strObj)

    Dim streamID
    Dim dynaLegend

    ' streamID = "TraceRT::"  & SERVER & "::" & i_info
    streamID = "TraceRT::"  & i_info
    dynaLegend = legend
                            
 NQEXT.CreateData CStr(streamID), legend, dynaLegend, strObj, value, detail, 0

End Sub



Function Tracert(host)
Dim strCommand

	strobj = "NT_MachineFolder = " & NT_MachineFolder 	
	
	 
	strCommand =	"tracert -d -h 5 -w 5000 " & host
	 MyCreateEvent 40, "strCommand: " & strCommand, line ,strobj
			      			
	cmdstdout = Console(strCommand)
	detail = "cmdstdout type = " & TypeName(cmdstdout) & vbCrlf & _
				cmdstdout
      MyCreateEvent 40, "cmdstdout: " & strCommand, detail ,strobj
	'https://stackoverflow.com/questions/13517027/for-each-loop-string
	Dim lines 
	lines = split(cmdstdout, vbCrlf)
	For Each line In lines
	   
 	detail = "line:"& line &  vbCrlf _
 			& "stdout: " & stdout & vbCrlf _
      		& "strCommand: " & strCommand & vbCrlf
      MyCreateEvent 40, "stdout: " & strCommand, detail ,strobj
	Next
	
End Function

Function TraceResult(host)
	Dim strCommand
	Dim cmdstdout

	strobj = "NT_MachineFolder = " & NT_MachineFolder 	
	 
	strCommand =	"tracert -d -h 5 -w 5000 " & host
'MyCreateEvent 40, "strCommand: " & strCommand, line ,strobj
			      			
	cmdstdout = Console(strCommand)


	Dim lines 
	Set objRegEx = CreateObject("VBScript.RegExp")

	avail = 0
	
	'https://www.tutorialspoint.com/vbscript/vbscript_reg_expressions.htm
	objRegEx.Global = True
	objRegEx.IgnoreCase = True
	' objRegEx.Pattern = "\s+(\d+).*+(\d+)\s(\w+)\s+.*+\s+(.*)"
	objRegEx.Pattern = "^\s+(\d+)\s+((\*)|((\w+)\s(\w+)))\s+((\*)|(\w+\s\w+))\s+((\*)|(\w+\s\w+))\s+(.*)"

	Set objRegExF2 = CreateObject("VBScript.RegExp")
	objRegExF2.Global = True
	objRegExF2.IgnoreCase = True
	objRegExF2.Pattern = "^\s+(\d+)\s+([^\\ ]*)\s+(.*)"

	
	lines = split(cmdstdout, vbCrlf)
	availmsg = ""
	For Each orgline In lines
		On Error Resume Next
		line = replace(orgline,"<","")
	
		If(objRegEx.Test(line)) Then
		
			
		
			' Wscript.Echo "line match:" & line
			hop = objRegEx.Replace(line,"$1")
			'	Wscript.Echo "Result $1:" & hop
			responsetime = objRegEx.Replace(line,"$5")
			
			'  shortmsg = "responsetime debug: [" & responsetime &"]"
			'  detailmsg = line
			'	MyCreateEvent 40, shortmsg, detailmsg ,strobj
				
			currentip =  Trim( objRegEx.Replace (line,"$13") )
			
			If responsetime = "*" Or responsetime = "" Or len(responsetime) = 0 Then
				responsetime = -1
				availmsg = availmsg & vbCrlf &  orgline
				If (Severity_ResponseTime > 0 ) Then
					shortmsg = "["& host &"] Gateway ("& currentip &") trace time over threshold"
					detailmsg = "["& host &"] Gateway ("& currentip &") trace time is "& responsetime &" > threshold "& PRM_ResponseTime &"ms" & vbCrlf _
								& orgline  
					MyCreateEvent Severity_ResponseTime, shortmsg, detailmsg ,strobj
								 
				End If
				avail = 0
			Else
				responsetime =CDbl( responsetime )
				avail = 100
			End If
			
			If Err.Number <> 0 Then
			  shortmsg = "responsetime error: " & line
			  detailmsg = Err.Description
				'MyCreateEvent 40, shortmsg, detailmsg ,strobj
			  Err.Clear
			  'responsetime = objRegEx.Replace(line,"$5")
			End If

			'Wscript.Echo "Result $5:" & responsetime
			'If(Len(responsetime) > 0 ) Then		
			'If(responsetime >= 0) Then 
			'	avail = 100
			'	End if
			'else
			'	avail = 0
			'End If
			responseunit = objRegEx.Replace(line,"$6")
			
			'	Wscript.Echo "Result $6:" & responseunit
			other = "other $7: " & objRegEx.Replace(line,"$7")
			'MyCreateEvent 40, "other $7: " & other, line ,strobj
			'Wscript.Echo "Result $7:" & other
			other =  other & vbCrlf & "other $12: " &  objRegEx.Replace(line,"$12")
			'Wscript.Echo "Result $12:" & other
			other = other & vbCrlf & "other $13: " & objRegEx.Replace (line,"$13")
			
			
			'Wscript.Echo "Result $13:" & other
			
			detail = "hop $1: " & hop & vbCrlf _
					 & "currentip $13: " & currentip & vbCrlf _
					 & "responsetime $5: " & responsetime & vbCrlf _
					 & "responseunit $6: " & responseunit & vbCrlf _
					 & "other: " & other & vbCrlf _
					 & line  & vbCrlf
			'PRM_ResponseTime
			'Severity_ResponseTime 
			'MyCreateEvent 40, "line match ", detail ,strobj
			
			
			If (Severity_ResponseTime > 0 And responsetime > PRM_ResponseTime) Then
				shortmsg = "["& host &"] Gateway ("& currentip &") trace time over threshold"
				detailmsg = "["& host &"] Gateway ("& currentip &") trace time is "& responsetime & responseunit &" > threshold "& PRM_ResponseTime &"ms" & vbCrlf _
							& orgline  
				MyCreateEvent Severity_ResponseTime, shortmsg, detailmsg ,strobj
							 
			End If
			
			'DO_Data
			If (DO_Data = "y" And responsetime <> -1 ) Then
					legend = "("& hop &") ["& host &"] trace time for " & currentip & "^^" & responseunit
					thisdetail = orgline
					MyCreateData  hop & host & currentip , legend, responsetime, thisdetail, strobj
			End If
			
		else
			
			if(objRegExF2.Test(line)) Then
				avail = 0
				
				'Wscript.Echo "line not match:" & line
				other ="other $1: " &  objRegExF2.Replace(line,"$1")
				'Wscript.Echo "Result $1:" & other
				other =  other & vbCrlf & "other $2: " & objRegExF2.Replace(line,"$2")
				'Wscript.Echo "Result $2:" & other
				other = other & vbCrlf & "other $3: " & objRegExF2.Replace(line,"$3")
				'Wscript.Echo "Result $3:" & other
				
				thistile = "Reponse Error: " & line
				detail = other & vbCrlf _
						 & line  & vbCrlf & vbCrlf _
						 & cmdstdout  & vbCrlf

'MyCreateEvent 40, thistile, detail, strobj

				'If (PRM_ResponseTime > 0 ) Then
				'	shortmsg = "trace  ("& currentip &") trace time over threshold"
				'	detailmsg = "Gateway ("& currentip &") trace time is "& responsetime &"ms > threshold "& PRM_ResponseTime &"ms" & vbCrlf _
				'			& orgline   
				'End If
				
				'If (Severity_NotResponse > 0 ) Then
					'Severity_NotResponse
				'	MyCreateEvent 40, "line not match: ", detail ,strobj
				'End If
				availmsg = availmsg & vbCrlf &  line
			end if
				
			'Wscript.Echo "line not match:" & line
		end if
			'Wscript.Echo "Avail: " & avail
		
		Next
		
		
		'Severity_NotResponse
		If ( Severity_NotResponse > 0 And avail <=  0 ) Then
			shortmsg = "Trace to "& host &" failed"
			detailmsg = "avail = " & avail & vbCrlf _ 
						& availmsg & vbCrlf _ 
						& "--------------------------------" & vbCrlf _
						& cmdstdout
			
			MyCreateEvent Severity_NotResponse, shortmsg , detailmsg ,strobj
		End If
		'DO_Data
		If (DO_Data = "y" ) Then
				legend = "Trace to ["& host &"] status^^up-down" 
				thisdetail = "avail: " & avail
				
				MyCreateData host,legend, avail ,thisdetail ,strobj
		End If
			'Wscript.Echo "Avail: " & avail
			
End Function



Sub Main

'FDR_Monitoring
'PRM_IPList
'PRM_ResponseTime
'FDR_Event
'Severity_NotResponse
'Severity_ResponseTime
'FDR_Data
'DO_Data

	'PRM_IPList
	iplists = Split(PRM_IPList ,",")
	
	
	For i=0 To Ubound(iplists)
		'MyCreateEvent 40, "trace ip: " & iplists(i), "IPList: " & PRM_IPList ,"NT_MachineFolder = " & NT_MachineFolder 
		TraceResult(iplists(i))

    Next 

End Sub
]]>
</Script>
</ScriptDef>

