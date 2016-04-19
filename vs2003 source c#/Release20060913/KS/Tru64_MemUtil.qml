<PROLOGUE>
<![CDATA[

]]>
</PROLOGUE>


<KSID>
  <Type>Regular</Type>
  <Name>Tru64_CpuUtil</Name>
  <Desc>Monitors the use of physical memory, virtual memory, Free.</Desc>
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
  <Desc>Monitors the use of physical memory, virtual memory, Free.</Desc>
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
  <Param name="TH_PHYSICAL">
    <Desc>Maximum physical memory used (%) threshold, 0 for ignore.</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>100</Max>
    <Value>90</Value>
    <Unit>%</Unit>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="TH_PHYSICAL_MB">
    <Desc>Minimum physical memory free (MB) threshold</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>1000000</Max>
    <Value>0</Value>
    <Unit>MB</Unit>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="TH_VIRTUAL">
    <Desc>Maximum total virtual memory used (%) threshold. 0 for ignore</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>100</Max>
    <Value>90</Value>
    <Unit>%</Unit>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="TH_VIRTUAL_MB">
    <Desc>Minimum total virtual memory free (MB) threshold</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>1000000</Max>
    <Value>0</Value>
    <Unit>MB</Unit>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="TH_FREE_MB">
    <Desc>Minimum FREE memory (MB) threshold</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>1000000</Max>
    <Value>0</Value>
    <Unit>MB</Unit>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="SEV_PHYSICAL">
    <Desc>Event severity level for physical memory</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>5</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="SEV_VIRTUAL">
    <Desc>Event severity level for total virtual memory</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>10</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="SEV_FREE">
    <Desc>Event severity level for FREE</Desc>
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

	strLine = fstelnet.sessionsend("/usr/netiq/tru64/memoryusage.pl")	
	If(InStr(strLine,"+++")) Then	


		Dim value, overallcpu
		
		
		value = split(strLine,"+++")
		
		physical_per =  0 + value(1)  
		physical_mb = 0 + value(2) 
		physical_total =  0 + value(3)
		physical_free =  physical_total - physical_mb
		
		virtual_per = 0+value(4)
		virtual_mb = 0+value(5)
		virtual_total = 0+value(6)
		virtual_free = virtual_total - virtual_mb
		
		free = 0+value(7)
		detail = value(8)
		
		
			If DO_EVENT ="y" And TH_PHYSICAL > 0 And physical_per > TH_PHYSICAL Then
			
				title = "Physical Memory Usage High"
				detailmsg = "Physical Memory Usage " & physical_per &"% > Threshold " & TH_PHYSICAL & "%" & vbCrlf & _
							detail
			 MyCreateEvent SEV_PHYSICAL, title , detailmsg , "NT_MachineFolder=" & SERVER, AKPID
			
			End If 
		
			If DO_EVENT ="y" And physical_free < TH_PHYSICAL_MB Then
			
				title = "Physical Memory Amount Free is low"
				detailmsg = "Physical Memory Free " & physical_free &"MB < Threshold " & TH_PHYSICAL_MB & "MB" & vbCrlf & _
							detail
			 MyCreateEvent SEV_PHYSICAL, title , detailmsg , "NT_MachineFolder=" & SERVER, AKPID
			
			End If 
		
			If DO_EVENT ="y" And TH_VIRTUAL > 0 And virtual_per > TH_VIRTUAL  Then
			
				title = "Virtual Memory Usage High"
				detailmsg = "Virtual Memory Usage " & virtual_per &"% > Threshold " & TH_VIRTUAL & "%" & vbCrlf & _
							detail
			 MyCreateEvent SEV_VIRTUAL, title , detailmsg , "NT_MachineFolder=" & SERVER, AKPID
			
			End If 
			If DO_EVENT ="y" And virtual_free < TH_VIRTUAL_MB Then
			
				title = "Virtual Memory Amount Free is low"
				detailmsg = "Virtual Memory Free " & virtual_free &"MB < Threshold " & TH_VIRTUAL_MB & "MB" & vbCrlf & _
							detail
			 MyCreateEvent SEV_VIRTUAL, title , detailmsg , "NT_MachineFolder=" & SERVER, AKPID
			
			End If 	
		
			If DO_EVENT ="y" And free < TH_FREE_MB Then
			
				title = "Memory Amount Free Is low"
				detailmsg = "Memory Free " & free &"MB < Threshold " & TH_FREE_MB & "MB" & vbCrlf & _
							detail
			 MyCreateEvent SEV_FREE, title , detailmsg , "NT_MachineFolder=" & SERVER, AKPID
			
			End If 	
			
			If DO_DATA = "y" Then
			 
			 MyCreateData " Physical Memory Usage", SERVER & " Physical Memory Usage % " , physical_per , detail
			 MyCreateData " Physical Memory Amount Free", SERVER & " Physical Memory Amount Free " , physical_free , detail
		
			 MyCreateData " Virtual Memory Usage", SERVER & " Virtual Memory Usage % " , virtual_per , detail
			 MyCreateData " Virtual Memory Amount Free", SERVER & " Virtual Memory Amount Free " , virtual_free , detail
		
			 MyCreateData " Memory Free", SERVER & " Memory Free MB" , free , detail
		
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
 Set fstelnet = nothing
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

