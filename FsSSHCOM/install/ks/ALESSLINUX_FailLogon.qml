<StringDef></StringDef>

<KSID>
  <Type>Regular</Type>
  <Name>ALESSLINUX_FailLogon</Name>
  <Desc>Monitors the number of failed login and su attempts since the last interval.</Desc>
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
  <Desc>Monitors failed login and su attempts to the server in the syslog since the last interval. Raises an event if the number of failed login or su attempts exceeds threshold.  (Note that you may need to first reconfigure the syslog daemon in /etc/syslog.conf to *.debug/*.info/*.notice to properly log failed login and su attempts.)</Desc>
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
    <Desc>Faillogin Setting</Desc>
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
  <Param name="TH_LOGIN">
    <Desc>Maximum number of failed login attempts</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>99999</Max>
    <Value>1</Value>
    <Unit>#</Unit>
    <ReqInput>0</ReqInput>
    <Parent>PRM_FOLDER_LOG</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="TH_SU">
    <Desc>Maximum number of failed su attempts</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>9999</Max>
    <Value>1</Value>
    <Unit>#</Unit>
    <ReqInput>0</ReqInput>
    <Parent>PRM_FOLDER_LOG</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="SEV_LOGIN">
    <Desc>Event severity level for failed login</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>10</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <Parent>PRM_Folder_LOG</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="SEV_SU">
    <Desc>Event severity level for failed su</Desc>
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
  <Param name="DO_EVENT_LOGON">
    <Desc>Event for failed login?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>n</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DO_EVENT_SU">
    <Desc>Event for failed su?</Desc>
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
	Dim ErrorCodeLogon 
	Dim AgtMsgLogon
	Dim ErrorMsgLogon
	Dim ErrorCodeSU
	Dim AgtMsgSU
	Dim ErrorMsgSU
	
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
				FindLogon = "FAILED LOGIN .* FROM .*"
				FindSu = "(su.*pam_unix.*authentication failure)|(FAILED SU )"
				
				resultLogon = Sys.LogRx(FileName, FindLogon, offset, PreFileCreateTime, "n", "", "y", AgtMsgLogon, ErrorCodeLogon, ErrorMsgLogon, EndOffset, DigSig, FileCreateTime)
			
				If (Err.Number = 423) Then
					NQEXT.MCAbort resname,"The KS only runs on AppManager 6.0 or later"
				End If
				On Error Goto 0
			
				If ErrorCodeLogon < 0 Then
					If ErrorCodeLogon = -1 Then
						' Terminate the job.
						NQEXT.MCAbort resname, ErrorMsgLogon
					End If
			
					If ErrorCodeLogon = -2 Then
						' Informational message
						NQEXT.MSActions 25, "Logon Detail message truncated", AKPID, resname, ErrorMsgLogon
					End If
				End If
				
				If DO_EVENT_LOGON = "y" Then
					If NQEXT.IterationCount() > 1 Then
						If resultLogon > TH_LOGON Then
							detailmsg = Cstr(resultLogon) & " failed login(s) during last period, which exceeds the threshold of "&  Cstr(TH_LOGIN)  & vbCrlf
							If ErrorCodeLogon >= 0 Then
								' Display the AgtMsg only if it is not truncated
								detailmsg = detailmsg & AgtMsgLogon
							End If
							NQEXT.MSActions Severity, SERVER & "'s Failed login(s) exceed threshold.", AKPID, resname, detailmsg
						End If
					End If
				End If

				' for su
				resultSU = Sys.LogRx(FileName, FindSu, offset, PreFileCreateTime, "n", "", "y", AgtMsgSU, ErrorCodeSU, ErrorMsgSU, EndOffset, DigSig, FileCreateTime)
			
				If (Err.Number = 423) Then
					NQEXT.MCAbort resname,"The KS only runs on AppManager 6.0 or later"
				End If
				On Error Goto 0
			
				If ErrorCodeSU < 0 Then
					If ErrorCodeSU = -1 Then
						' Terminate the job.
						NQEXT.MCAbort resname, ErrorMsgSU
					End If
			
					If ErrorCodeSU = -2 Then
						' Informational message
						NQEXT.MSActions 25, "SU Detail message truncated", AKPID, resname, ErrorMsgSU
					End If
				End If
				
				If DO_EVENT_SU = "y" Then
					If NQEXT.IterationCount() > 1 Then
						If resultSU > TH_SU Then
						
							detailmsg = Cstr(resultSU) & " failed su(s) during last period, which exceeds the threshold of  "&  Cstr(TH_SU)  & vbCrlf
							
							If ErrorCodeSU >= 0 Then
								' Display the AgtMsg only if it is not truncated
								detailmsg = detailmsg & AgtMsgSU
							End If
							NQEXT.MSActions Severity, SERVER & "'s Failed su(s) exceed threshold.", AKPID, resname, detailmsg
						End If
					End If
				End If
				
			
				If DO_DATA = "y" Then
					If NQEXT.IterationCount() = 1 Then
						If DO_EVENT_Logon = "y" Then
							NQEXT.DataHeader SERVER & " failed logins" & UNITNUMBER, 0, 1
						End If
						If DO_EVENT_SU = "y" Then
							NQEXT.DataHeader SERVER & " failed su's" & UNITNUMBER, 0, 2
						End If
					End If
					If NQEXT.IterationCount() > 1 Then
					
						If DO_EVENT_Logon = "y" Then
						  	NQEXT.DataLog 1, resultLogon, AgtMsgLogon
						End If
						If DO_EVENT_SU = "y" Then
						  	NQEXT.DataLog 2, resultSU,AgtMsgSU
						End If
					End If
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

