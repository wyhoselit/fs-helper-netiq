<PROLOGUE>
<![CDATA[

]]>
</PROLOGUE>


<KSID>
  <Type>Regular</Type>
  <Name>Tru64_CpuUtil</Name>
  <Desc>Monitors the CPU resources used by all processes and which processes use the most CPU resource. Raises an event if the average % of CPU use exceeds the threshold.</Desc>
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
      <Hour>0</Hour>
      <Minute>15</Minute>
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
  <Desc>Monitors CPU utilization.  If CPU usage exceed the thresholds, CPU is overloaded</Desc>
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
    <Delim></Delim>
    <Type>String</Type>
    <Size>256</Size>
    <Range></Range>
    <Unit></Unit>
    <Value></Value>
    <ReqInput>1</ReqInput>
    <I_Type></I_Type>
    <Parent>PRM_FOLDER_GENERAL</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="USERNAME">
    <Desc>Username</Desc>
    <Delim></Delim>
    <Type>String</Type>
    <Size>256</Size>
    <Range></Range>
    <Unit></Unit>
    <Value>root</Value>
    <ReqInput>1</ReqInput>
    <I_Type></I_Type>
    <Parent>PRM_FOLDER_GENERAL</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="PASSWORD">
    <Desc>Password</Desc>
    <Delim></Delim>
    <Type>String</Type>
    <Size>256</Size>
    <Range></Range>
    <Unit></Unit>
    <Value></Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_EDIT(1)</I_Type>
    <Parent>PRM_FOLDER_GENERAL</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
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
  <Param name="TH_USAGE">
    <Desc>Maximum CPU usage (%) for all processes threshold</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>100</Max>
    <Value>90</Value>
    <Unit>%</Unit>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="HOWMANY">
    <Desc>Number of top processes to display</Desc>
    <Delim></Delim>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>9999</Max>
    <Value>15</Value>
    <Unit>#</Unit>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent></Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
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

	strLine = fstelnet.sessionsend("/usr/netiq/tru64/top.pl " & HOWMANY)	
	If(InStr(strLine,"+++")) Then	

		Dim value
		
		
		value = split(strLine,"+++")
		
		total = 0+ value(1)
		detail = value(2)
		
		
			If DO_EVENT ="y" And total > TH_USAGE Then
			
				title = "TOP "& HOWMANY &  " CPU Usage High"
				detailmsg = "Top " & HOWMANY &  " CPU Usage " & total &"% > Threshold " & TH_USAGE & "%" & vbCrlf & _
							detail
			 MyCreateEvent Severity, title , detailmsg , "NT_MachineFolder=" & SERVER, AKPID
			
			End If 
		
			If DO_DATA = "y" Then
			 
			 MyCreateData " TOP CPU Usage", SERVER & " Top CPU Usage % " , total , detail
			End If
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

