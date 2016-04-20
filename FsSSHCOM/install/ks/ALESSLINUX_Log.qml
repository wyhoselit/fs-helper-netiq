<StringDef></StringDef>

<KSID>
  <Type>Regular</Type>
  <Name>ALESSLINUX_Log</Name>
  <Desc>Monitors an ASCII text file for specific strings and messages using regular expression.</Desc>
  <Version>
    <AppManID>6.0</AppManID>
    <KSVerID>1.3</KSVerID>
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
  <Param name="PRM_FOLDER_LOG">
    <Desc>Log file setting</Desc>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="Logfile">
    <Desc>File name (full path)</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>500</Size>
    <Value>/var/log/messages</Value>
    <ReqInput>1</ReqInput>
    <Parent>PRM_FOLDER_LOG</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="Find">
    <Desc>Find pattern (regular expression)</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>32000</Size>
    <ReqInput>0</ReqInput>
    <Parent>PRM_FOLDER_LOG</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="Tmpdir">
    <Desc>Temp Dir for Log</Desc>
    <Type>String</Type>
    <Size>500</Size>
    <Value>C:\temp</Value>
    <ReqInput>0</ReqInput>
    <Parent>PRM_Folder_LOG</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="CaseSensitive">
    <Desc>Case sensitive?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>n</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>PRM_FOLDER_LOG</Parent>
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
    <Parent>PRM_FOLDER_LOG</Parent>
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
    <Parent>PRM_Folder_LOG</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DO_EVENT">
    <Desc>Raise event?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DO_DATA">
    <Desc>Collect data?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>n</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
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
Dim TRACE
Dim SERVERS
Dim NT 
Dim Sys 
Const UNITNUMBER = "^^#"
Dim offset 
Dim PreFileCreateTime 
Dim DigSig


Sub Main
	'If NQEXT.IterationCount() = 1 Then
'LINUX_CPUFOLDER=LINUX:WWW:CPU:176
'resname = "SQLT_DatabaseObj = #" & 10 & full_object
 'MSActions severity, eventmsg, AKPID, resname, detailmsg
'NQEXT.CreateEvent 20, "Test Object " &  thiscpu(UBound(thiscpu) -1), AKPID, errObj, 0.0, NUMBER_CPU_INSTANCE(i) & vbCrlf & errObj & vbCrlf &LINUX_CPUFOLDER& vbCrlf &LINUX_CPUOBJ ,"",0 , 0
 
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
 	Dim result 
	Dim detailmsg 
	Dim resname 
	Dim ErrorCode 
	Dim AgtMsg
	Dim ErrorMsg
	Dim EndOffset
	Dim FileCreateTime
  	Dim progid
	Dim JobID

	resname = strResname
	JobId = NQEXT.GetJobId
	
	If NQEXT.IterationCount() = 1 Then

		machineName = NQExt.GetMachName()  
		
		
		If Len(USERNAME) <1 Or Len(PASSWORD) <1 Then

            eventMsg = "No server Infomation define " & SERVER
            
            detailMsg = "Enter USERNAME/PASSWORD value and Run Again" & vbCrlf 
            
            NQEXT.CreateEvent 20, eventMsg , AKPID, strResname, 0.0, detailMsg ,"",0 , 0
            NQEXT.MCAbort strResname, eventMsg, 40, False, True

        End If

	End If	
	
	
	Set ssh = CreateObject("Foreshow.FsSSHCom")
	ssh.host = SERVER
	ssh.user = USERNAME
	ssh.pass = PASSWORD
	
	
	ssh.connect 
	
	If(len(ssh.err) =0 And ssh.connected) Then
		FileName = ssh.logandsavefile (LogFile,Tmpdir,JobId)
		'NQEXT.MSActions Severity, "File " & FileName & " does not exists.", AKPID, resname, ""

			If Not FileName = "-1"  Then
					'If Not FileExists(FileName) Then
					'	NQEXT.MCAbort resname, "File " & FileName & " does not exists."
					'End If
					
				If NQEXT.IterationCount() = 1 Then
					progid = MyGetProgId  ("NetiQAgent.NT")
					Set NT = CreateObject (progid)
			      	Set Sys = NT.System
					offset = 0
					PreFileCreateTime = 0
				End If
			
				'On Error Resume Next
			
				result = Sys.LogRx(FileName, Find, offset, PreFileCreateTime, CaseSensitive, "", "y", AgtMsg, ErrorCode, ErrorMsg, EndOffset, DigSig, FileCreateTime)
			
				If (Err.Number = 423) Then
					NQEXT.MCAbort resname,"The KS only runs on AppManager 6.0 or later"
				End If
				On Error Goto 0
			
				If ErrorCode < 0 Then
					If ErrorCode = -1 Then
						' Terminate the job.
						NQEXT.MCAbort resname, ErrorMsg
					End If
			
					If ErrorCode = -2 Then
						' Informational message
						NQEXT.MSActions 25, "Detail message truncated", AKPID, resname, ErrorMsg
					End If
				End If
				
				If DO_EVENT = "y" Then
					If NQEXT.IterationCount() > 1 Then
						If result > TH_USAGE Then
							detailmsg = "# matching lines for pattern " & Find & " in " & LogFile & " is " & Cstr(result) & "; >TH = " & Cstr(TH_USAGE) 
							If ErrorCode >= 0 Then
								' Display the AgtMsg only if it is not truncated
								detailmsg = detailmsg & AgtMsg
							End If
							NQEXT.MSActions Severity, SERVER & "'s "& LogFile &" # occurrences high", AKPID, resname, detailmsg
						End If
					End If
				End If
			
				If DO_DATA = "y" Then
					If NQEXT.IterationCount() = 1 Then
						NQEXT.DataHeader SERVER & " Match " & Find & " in " & LogFile & UNITNUMBER, 0, 1
					End If
			  	NQEXT.DataLog 1, result, AgtMsg
				End If
				offset = EndOffset
				PreFileCreateTime = FileCreateTime
				
			Else 
				title = SERVER & " No Log information Return. " 
				detailmsg = SERVER &  " Error:" & vbCrlf & _
							ssh.err
			    NQEXT.CreateEvent Severity, title , AKPID, strResname, 0.0, detailMsg ,"",0 , 0

			End If
	Else
		title = SERVER & " Connection fail " 
		detailmsg = SERVER &  " Error:" & vbCrlf & _
					ssh.err
		
	    NQEXT.CreateEvent Severity, title , AKPID, strResname, 0.0, detailMsg ,"",0 , 0
	
	End If
	ssh.disconnect
	
	Set ssh = Nothing

'End user code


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


Function MyGetProgID (progid ) 
	Dim version
	NQEXT.MCVersion "netiqmc.exe", version
	If version < "3.0" Then
		MyGetProgID = progid
	Else
		MyGetProgID = NQEXT.MCGetMOID (progid,AppManID)
	End If
End Function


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

