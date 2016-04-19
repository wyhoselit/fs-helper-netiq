<PROLOGUE>
<![CDATA[

]]>
</PROLOGUE>


<KSID>
  <Type>Regular</Type>
  <Name>Tru64_CpuUtil</Name>
  <Desc>Monitors the mounted file system available space.</Desc>
  <Version>
    <AppManID>6.0</AppManID>
    <KSVerID>1.0</KSVerID>
  </Version>
  <NeedPWD>0</NeedPWD>
  <AdminOnly>0</AdminOnly>
  <UnixOnly>0</UnixOnly>
  <DataSrcID>0</DataSrcID>
  <Platform>-1</Platform>
  <OptionExplicit>0</OptionExplicit>
</KSID>

<ObjType fullpath="1" dropfolderlist="0" styleversion="3">
  <Type name="LINUX_LOGICALDISKFOLDER"></Type>
  <Type name="LINUX_LOGICALDISKOBJ"></Type>
</ObjType>

<Schedule>
  <Default type="interval" runmode="sched">
    <Interval>
      <Hour>12</Hour>
      <Minute>0</Minute>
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
  <Desc> Monitors the mounted file systems' available space. If the percentage of file system space used exceeds the threshold you set, an event is raised.  </Desc>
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
    <ReqInput>0</ReqInput>
    <Parent>PRM_FOLDER_GENERAL</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PASSWORD">
    <Desc>Password</Desc>
    <Type>String</Type>
    <Size>256</Size>
    <ReqInput>0</ReqInput>
    <I_Type>I_EDIT(1)</I_Type>
    <Parent>PRM_FOLDER_GENERAL</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="SHELLPROMPT">
    <Desc>Shell Prompt </Desc>
    <Type>String</Type>
    <Size>5</Size>
    <Value>$</Value>
    <ReqInput>1</ReqInput>
    <Parent>PRM_FOLDER_GENERAL</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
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
  <Param name="TH_USAGE">
    <Desc>File system capacity threshold</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>100</Max>
    <Value>90</Value>
    <Unit>%</Unit>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="TH_FREE">
    <Desc>Free Space KB threshold, 0 for ignore.</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>99999999</Max>
    <Value>1000000</Value>
    <Unit>KB</Unit>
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
		TRACE = TRACE & vbCrlf & "LINUX_LOGICALDISKFOLDER=" & LINUX_LOGICALDISKFOLDER
		TRACE = TRACE & vbCrlf & "LINUX_LOGICALDISKOBJ=" & LINUX_LOGICALDISKOBJ 
	        If Len(LINUX_LOGICALDISKFOLDER) > 0 Then
            'may be several server
            	NUMBER_SERVER = split (LINUX_LOGICALDISKFOLDER, ",")
            	For i=0 To UBound(NUMBER_SERVER)
            		thisServer = split(NUMBER_SERVER(i),":")
            		SERVER = trim(thisServer(1))
            		
            		strResname = "LINUX_LOGICALDISKFOLDER = #" & Cint(thisServer(UBound(thisServer))) & ":" & NUMBER_SERVER(i)
            		
            		GetServerInfo SERVER,strResname
            	Next
			Else
			
			'Only one server
				NUMBER_INSTANCE = split (LINUX_LOGICALDISKOBJ, ",")
				'For i=0 To UBound(NUMBER_INSTANCE)
					thisInstance = split(NUMBER_INSTANCE(0),":")
					SERVER = trim(thisInstance(1))
            		strResname = "LINUX_LOGICALDISKOBJ = #" & Cint(thisInstance(UBound(thisInstance)) )& ":" & NUMBER_INSTANCE(0)
            		
            		'NQEXT.CreateEvent 20, "Test Object " &  thiscpu(UBound(thiscpu) -1), AKPID, errObj, 0.0, NUMBER_CPU_INSTANCE(i) & vbCrlf & errObj & vbCrlf &LINUX_CPUFOLDER& vbCrlf &LINUX_CPUOBJ ,"",0 , 0
            		GetServerInfo SERVER,strResname
				'Next

            End If
            	
 		TRACE ="<LINUX Trace>" & vbCrlf&  TRACE & vbCrlf & "</LINUX Trace>"		
 		NQEXT.QTRACE TRACE

 		
End Sub

Sub GetServerInfo(SERVER,strResname)
	If NQEXT.IterationCount() = 1 Then

		CheckAgentVersion
		machineName = NQExt.GetMachName()  
			
		If Len(USERNAME) <1 Or Len(PASSWORD) <1 Then

            eventMsg = "No server Infomation define " & SERVER
            
            detailMsg = "Enter USERNAME/PASSWORD value and Run Again" & vbCrlf 
           
            NQEXT.CreateEvent 20, eventMsg , AKPID, strResname, 0.0, detailMsg ,"",0 , 0
            NQEXT.MCAbort strResname, eventMsg, 40, False, True

        End If

		
	End If	

'
'code here
'
		Set fstelnet= createobject("Foreshow.FsTelnetCom")        
		fstelnet.hostname = SERVER
		fstelnet.username = USERNAME
		fstelnet.password = PASSWORD
		fstelnet.cmdtimeout = 50000
		fstelnet.shellprompt  = SHELLPROMPT
errmsg = fstelnet.telnetsessionconnect() 

	Dim MonitorDisk
	
If errmsg = "" Then
		MonitorDisk = ""
		
				NUMBER_INSTANCE = split (LINUX_LOGICALDISKOBJ, ",")
				For i=0 To UBound(NUMBER_INSTANCE)
					thisInstance = split(NUMBER_INSTANCE(i),":")
					thisSERVER = trim(thisInstance(1))
					
					If thisSERVER = SERVER Then
						If MonitorDisk = "" Then
							MonitorDisk = thisInstance(UBound(thisInstance) -1)
						Else
							MonitorDisk = MonitorDisk & "," & thisInstance(UBound(thisInstance) -1)
						End If
						
					End If
				Next
		

	strLine = fstelnet.sessionsend("/usr/netiq/aless/diskfreespace.pl " & MonitorDisk)	
	If(InStr(strLine,"+++")) Then	

	Dim value,logicaldisk
	
	
	value = split(strLine,"+++")
	
	
	logicaldisk = split(value(1),";")
	 
	 detail = value(2)
	 
	For i=0 To UBound(logicaldisk)
		If InStr(logicaldisk(i),",") > 0 Then
			thisdisk = split(logicaldisk(i),",")
			thismount = trim(thisdisk(0))
			thisFree = 0+ thisdisk(1)
			thisTotal = 0+thisdisk(2)
			thisUsage = 0+thisdisk(3)
			' reset thisstrResname
			thisstrResname = strResname
			
			thisNUMBER_INSTANCE = split (LINUX_LOGICALDISKOBJ, ",")
			For j=0 To UBound(thisNUMBER_INSTANCE)
				thisInstance = split(thisNUMBER_INSTANCE(j),":")
				'NQEXT.CreateEvent 20, "Test Object " &  thisInstance(1), AKPID, errObj, 0.0, thisNUMBER_INSTANCE(j) & vbCrlf & errObj & vbCrlf &LINUX_LOGICALDISKOBJ& vbCrlf &LINUX_LOGICALDISKFolder ,"",0 , 0
            		
				thisSERVER = trim(thisInstance(1))
				
				If thisSERVER = SERVER  And thismount = thisInstance(UBound(thisInstance) -1) Then
            		thisstrResname = "LINUX_LOGICALDISKOBJ = #" & Cint(thisInstance(UBound(thisInstance)) )& ":" & thisNUMBER_INSTANCE(j)
				Exit For
				End If
			Next
			
			
			If DO_EVENT ="y" And thisUsage > TH_USAGE Then
			
				title = SERVER & " " & thismount & " Usage High"
				detailmsg = thismount & " Disk Usage " & thisUsage &"% > Threshold " & TH_USAGE & "%" & vbCrlf & _
							detail
			 MyCreateEvent Severity, title , detailmsg , thisstrResname, AKPID
			
			End If 

			If DO_EVENT ="y" And TH_FREE > 0 And thisFree < TH_FREE Then
			
				title = SERVER & " " & thismount & " Free space low"
				detailmsg = thismount & " Freespace low " & thisFree &"Kb < Threshold " & TH_FREE & "Kb" & vbCrlf & _
							"Total Space " & thisTotal &"Kb" & vbCrlf & _
							detail
			 MyCreateEvent Severity, title , detailmsg , thisstrResname, AKPID
			
			End If 
									
			If DO_DATA = "y" Then
			 
			 MyCreateData " "& thismount &" Usage", SERVER & " "& thismount &" Usage % " , thisUsage , detail, thisstrResname
			 MyCreateData " "& thismount &" FreeSpace", SERVER & " "& thismount &" Free Space (Kb) " , thisFree , detail, thisstrResname
			End If


		End If
	
	Next

	Else

	title = SERVER & " Return Error " 
	detailmsg = SERVER &  " Error:" & vbCrlf & _
				strLine
	 MyCreateEvent Severity, title , detailmsg , strResname, AKPID

	
	End If
	
Else

	title = SERVER & " Connection fail " 
	detailmsg = SERVER &  " Error:" & vbCrlf & _
				errmsg
 MyCreateEvent Severity, title , detailmsg , strResname, AKPID


End If
 
 fstelnet.disconnect()
 Set fstelnet = Nothing
 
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

