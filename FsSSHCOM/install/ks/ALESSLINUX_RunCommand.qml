<StringDef></StringDef>

<KSID>
  <Type>Regular</Type>
  <Name>ALESSLINUX_RunCommand</Name>
  <Desc>Runs a non-interactive UNIX command. You can use this Knowledge Script to run a batch command for appending a log file or killing a process.</Desc>
  <Version>
    <AppManID>6.0</AppManID>
    <KSVerID>1.2</KSVerID>
  </Version>
  <NeedPWD>0</NeedPWD>
  <AdminOnly>0</AdminOnly>
  <UnixOnly>0</UnixOnly>
  <DataSrcID>0</DataSrcID>
  <Platform>-1</Platform>
  <OptionExplicit>0</OptionExplicit>
</KSID>

<ObjType fullpath="1" dropfolderlist="0" styleversion="3">
  <Type name="LINUX_MACHINEFOLDER"></Type>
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
  <Desc>Runs a non-interactive UNIX command. You can use this Knowledge Script to run a batch command for appending a log file or killing a process.</Desc>
  <Param name="PRM_FOLDER_GENERAL">
    <Desc>General</Desc>
    <Type>String</Type>
    <Size>128</Size>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="USERNAME">
    <Desc>Username</Desc>
    <Type>String</Type>
    <Size>256</Size>
    <Value>root</Value>
    <ReqInput>1</ReqInput>
    <Parent>PRM_FOLDER_GENERAL</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PASSWORD">
    <Desc>Password</Desc>
    <Type>String</Type>
    <Size>256</Size>
    <ReqInput>1</ReqInput>
    <I_Type>I_EDIT(1)</I_Type>
    <Parent>PRM_FOLDER_GENERAL</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="FDR_CMD_INFO">
    <Desc>Command Setting</Desc>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="CMD">
    <Desc>UNIX command with possible arguments</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>8000</Size>
    <ReqInput>1</ReqInput>
    <Parent>FDR_CMD_INFO</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="FIND">
    <Desc>Find pattern (regular expression)</Desc>
    <Type>String</Type>
    <Size>32000</Size>
    <ReqInput>0</ReqInput>
    <Parent>FDR_CMD_INFO</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="TH_FOUND">
    <Desc>Threshold for matching lines </Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>99999</Max>
    <Value>0</Value>
    <Unit>#</Unit>
    <ReqInput>0</ReqInput>
    <Parent>FDR_CMD_INFO</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DO_OUTPUT">
    <Desc>Raise output? </Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>n</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_CMD_INFO</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DO_FIND_DATA">
    <Desc>Collect data? </Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>n</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_CMD_INFO</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DO_NOOUTPUT">
    <Desc>Event when no output return</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>y,n</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_CMD_INFO</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="SEV_OUTPUT">
    <Desc>Event severity level for output</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>30</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <Parent>FDR_CMD_INFO</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="SEV_FIND">
    <Desc>Event severity level for find matching data</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>10</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <Parent>FDR_CMD_INFO</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="SEV_NOOUTPUT">
    <Desc>Event severity level for no output return</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>5</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <Parent>FDR_CMD_INFO</Parent>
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

Dim bCreateProxyEvent
Dim machineName



Sub Main

		TRACE = TRACE & vbCrlf & "LINUX_MachineFOLDER=" & LINUX_MachineFOLDER
            'may be several server
            	NUMBER_SERVER = split (LINUX_MachineFOLDER, ",")
            	For i=0 To UBound(NUMBER_SERVER)
            		thisServer = split(NUMBER_SERVER(i),":")
            		SERVER = trim(thisServer(1))
            		
            		strResname = "LINUX_MachineFOLDER = #" & Cint(thisServer(UBound(thisServer))) & ":" & NUMBER_SERVER(i)
            		
            		GetServerInfo SERVER,strResname
            	Next

 		TRACE ="<LINUX Trace>" & vbCrlf&  TRACE & vbCrlf & "</LINUX Trace>"		
 		NQEXT.QTRACE TRACE

 		
End Sub



Sub GetServerInfo(SERVER,strResname)
    
	If NQEXT.IterationCount() = 1 Then

		machineName = NQExt.GetMachName()  
			
		If Len(USERNAME) <1 Or Len(PASSWORD) <1 Then

            eventMsg = "No server Infomation define " & SERVER
            
            detailMsg = "Enter USERNAME/PASSWORD value and Run Again" & vbCrlf 
            
  		     NQEXT.CreateEvent 20, eventMsg, AKPID, strResname, 0, "", 0, 0
             NQEXT.MCAbort strResname, eventMsg, 20, False, True

        End If

	End If	
'
'code here
'
	Set ssh = CreateObject("Foreshow.FsSSHCom")
	ssh.host = SERVER
	ssh.user = USERNAME
	ssh.pass = PASSWORD
	ssh.connect 
	
	If(len(ssh.err) =0  And ssh.connected) Then

		
		return = ssh.runCmd(CMD)
		
		If( len(return) > 0  ) Then
		
			If len(FIND) > 0 Then
			
				found = 0
				'Prepare a regular expression object
				Set myRegExp = New RegExp
				myRegExp.IgnoreCase = True
				myRegExp.Global = True
				myRegExp.Pattern = FIND
			
				s = split(return, vbLf)
				
				For Each value In s
					Set m = myRegExp.Execute(value)
					If(m.count > 0) Then
						found = found +1
						detail = detail & value & vbCrlf
						MyCreateEvent SEV_OUTPUT, value , detail , strResname, AKPID
					End If
				Next
			
				If (found > TH_FOUND ) Then
							
					title = SERVER & "'s " & CMD & " # of "& FIND & " occurrences high" 
					detailmsg = "# matching lines for pattern " & FIND & " in " & CMD & " is " & Cstr(found) & "; >TH = " & Cstr(TH_FOUND)  & vbCrlf & _
									detail
					 MyCreateEvent SEV_FIND, title , detailmsg , strResname, AKPID
				End If
				If DO_FIND_DATA = "y" Then
				 
				 MyCreateData " Command " & CMD , SERVER & "'s " & CMD & " # of "& FIND , found , detail,strResname
				End If
			End If	

			

		Else
			If(DO_NOOUTPUT = "y") Then
				title = SERVER & "'s "& CMD &" return nothing"

			 MyCreateEvent SEV_NOOUTPUT, title , "" , strResname, AKPID
			
			End If
		
		End If
			

	Else
	
		title = SERVER & " Connection fail " 
		detailmsg = SERVER &  " Error:" & vbCrlf & _
					ssh.err
	 MyCreateEvent 10, title , detailmsg , strResname, AKPID
	
	
	End If
 	ssh.disconnect
	
	Set ssh = Nothing

End Sub


Sub CheckagentVersion ()

	Dim version

	NQEXT.MCVersion "netiqmc.exe", version
	
	' sheduled and ad-hoc maintenance
	If version < MIN_MC_VERSION Then
		bCreateProxyEvent = false
	Else
		bCreateProxyEvent = true	
	End If
	
End Sub



Sub MyCreateEvent(i_nSeverity, i_strShortMsg, i_strDetailMsg,i_strObj, i_nEventID)
	
	'If bCreateProxyEvent = False Then

		NQEXT.CreateEvent i_nSeverity, i_strShortMsg, AKPID, i_strObj,0.0, i_strDetailMsg,"",0 , 0
	'Else
		' create proxy event To support proxy maintenance
	'	NQEXT.CreateProxyEvent i_nSeverity, i_strShortMsg, AKPID, i_strObj, 0, i_strDetailMsg
	'End If
End Sub



Sub MyCreateData(i_info,legend,value,detail ,strObj)

    Dim streamID
    Dim dynaLegend

    streamID = "LINUX::" & SERVER & "::" & i_info
    dynaLegend = legend
                            
 NQEXT.CreateData streamID, legend, dynaLegend, strObj, value, detail, 0

End Sub


]]>
</Script>
</ScriptDef>

