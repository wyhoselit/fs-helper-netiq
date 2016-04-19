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

<ObjType fullpath="0" dropfolderlist="0" styleversion="3">
  <Type name="NT_MachineFolder"></Type>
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
  <Param name="SERVER">
    <Desc>Remote Tru64 host name</Desc>
    <Type>String</Type>
    <Size>256</Size>
    <ReqInput>0</ReqInput>
    <Parent>PRM_FOLDER_GENERAL</Parent>
    <Folder>0</Folder>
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
    <Delim></Delim>
    <Type>String</Type>
    <Size>5</Size>
    <Range></Range>
    <Unit></Unit>
    <Value>$</Value>
    <ReqInput>1</ReqInput>
    <I_Type></I_Type>
    <Parent>PRM_FOLDER_GENERAL</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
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
  <Param name="MonitorDisk">
    <Desc>Mount disk name for monitor sperate by comma, blank for all disk</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>9999</Size>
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
	If NQEXT.IterationCount() = 1 Then

		CheckAgentVersion
		machineName = NQExt.GetMachName()  
			
		If Len(SERVER)<1 Or Len(USERNAME) <1 Or Len(PASSWORD) <1 Then

            eventMsg = "No server Infomation define " & SERVER
            
            detailMsg = "Enter SERVER/USERNAME/PASSWORD value and Run Again" & vbCrlf 
            errObj = "NT_MachineFolder=" & machineName
            
  		     NQEXT.CreateEvent 40, eventMsg, AKPID, errObj, 0, detailMsg, "NetIQ::Tru64", EVENT_ID, 0
             NQEXT.MCAbort errObj, eventMsg, 40, False, True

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


If errmsg = "" Then

	strLine = fstelnet.sessionsend("/usr/netiq/tru64/diskfreespace.pl " & MonitorDisk)	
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

			If DO_EVENT ="y" And thisUsage > TH_USAGE Then
			
				title = thismount & " Usage High"
				detailmsg = thismount & " Disk Usage " & thisUsage &"% > Threshold " & TH_USAGE & "%" & vbCrlf & _
							detail
			 MyCreateEvent Severity, title , detailmsg , "NT_MachineFolder=" & SERVER, AKPID
			
			End If 

			If DO_EVENT ="y" And TH_FREE > 0 And thisFree < TH_FREE Then
			
				title = thismount & " Free space low"
				detailmsg = thismount & " Freespace low " & thisFree &"Kb < Threshold " & TH_FREE & "Kb" & vbCrlf & _
							"Total Space " & thisTotal &"Kb" & vbCrlf & _
							detail
			 MyCreateEvent Severity, title , detailmsg , "NT_MachineFolder=" & SERVER, AKPID
			
			End If 
									
			If DO_DATA = "y" Then
			 
			 MyCreateData " "& thismount &" Usage", SERVER & " "& thismount &" Usage % " , thisUsage , detail
			 MyCreateData " "& thismount &" FreeSpace", SERVER & " "& thismount &" Free Space (Kb) " , thisFree , detail
			End If


		End If
	
	Next

	Else

	title = SERVER & " Return Error " 
	detailmsg = SERVER &  " Error:" & vbCrlf & _
				strLine
	 MyCreateEvent Severity, title , detailmsg , "NT_MachineFolder=" & SERVER, AKPID

	
	End If
	
Else

	title = SERVER & " Connection fail " 
	detailmsg = SERVER &  " Error:" & vbCrlf & _
				errmsg
 MyCreateEvent Severity, title , detailmsg , "NT_MachineFolder=" & SERVER, AKPID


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
	
	If bCreateProxyEvent = False Then

		NQEXT.CreateEvent i_nSeverity, i_strShortMsg, AKPID, i_strObj,0, i_strDetailMsg
	Else
		' create proxy event To support proxy maintenance
		NQEXT.CreateProxyEvent i_nSeverity, i_strShortMsg, AKPID, i_strObj, 0, i_strDetailMsg
	End If
End Sub


Sub MyCreateData(i_info,legend,value,detail )

    Dim streamID
    Dim dynaLegend

    streamID = "Tru64::" & SERVER & "::" & i_info
    dynaLegend = legend
                            
 NQEXT.CreateData streamID, legend, dynaLegend, "NT_MachineFolder = " & SERVER, value, detail, 0

End Sub


]]>
</Script>
</ScriptDef>

