<PROLOGUE>
<![CDATA[

]]>
</PROLOGUE>


<KSID>
  <Type>Regular</Type>
  <Name>Tru64_CpuUtil</Name>
  <Desc>Monitors the number of processes currently running on a system. If the number of processes exceeds the threshold you set, an event is raised.</Desc>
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
  <Type name="TRU64_MACHINEFOLDER"></Type>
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
  <Param name="TH_UTIL">
    <Desc>Maximum number of processes threshold, 0 for ignore.</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Value>100</Value>
    <Unit>#</Unit>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="TH_RUNNING">
    <Desc>Maximum number of running processes threshold, 0 for ignore.</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Value>50</Value>
    <Unit>#</Unit>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="Severity">
    <Desc>Event severity level</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>10</Value>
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
	'If NQEXT.IterationCount() = 1 Then
'TRU64_CPUFOLDER=TRU64:dbs1 :CPU:176
'TRU64_CPUOBJ=TRU64:dbs1 :CPU:cpu0:177,TRU64:dbs1 :CPU:cpu1:178
'resname = "SQLT_DatabaseObj = #" & 10 & full_object
 'MSActions severity, eventmsg, AKPID, resname, detailmsg
'NQEXT.CreateEvent 20, "Test Object " &  thiscpu(UBound(thiscpu) -1), AKPID, errObj, 0.0, NUMBER_CPU_INSTANCE(i) & vbCrlf & errObj & vbCrlf &TRU64_CPUFOLDER& vbCrlf &TRU64_CPUOBJ ,"",0 , 0

            'may be several server
            	NUMBER_SERVER = split (TRU64_MACHINEFOLDER, ",")

            
                For i=0 To UBound(NUMBER_SERVER)
            		thisServer = split(NUMBER_SERVER(i),":")
            		SERVER = trim(thisServer(1))
            		strResname = "TRU64_MACHINEFOLDER = #" & Cint(thisServer(UBound(thisServer)) )& ":" & NUMBER_SERVER(i)
            		GetServerInfo SERVER,strResname
            	Next
            	    	
 		TRACE ="<Tru64 Trace>" & vbCrlf&  TRACE & vbCrlf & "</TRU64 Trace>"		
 		NQEXT.QTRACE TRACE

 		
End Sub




Sub GetServerInfo(SERVER,strResname)
	If NQEXT.IterationCount() = 1 Then


		CheckAgentVersion
		machineName = NQExt.GetMachName()  
			
		If Len(SERVER)<1 Or Len(USERNAME) <1 Or Len(PASSWORD) <1 Then

            eventMsg = "No server Infomation define " & SERVER
            
            detailMsg = "Enter SERVER/USERNAME/PASSWORD value and Run Again" & vbCrlf 
            
  		     NQEXT.CreateEvent 40, eventMsg, AKPID, strResname, 0, "", 0, 0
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

If errmsg = "" Then

	strLine = fstelnet.sessionsend("/usr/netiq/tru64/numprocess.pl")	
	If(InStr(strLine,"+++")) Then	
	
		Dim value
		
		
		value = split(strLine,"+++")
		
		numProcess = split(value(1) ,"++")
		
		AllProcess = 0+numProcess(0)
		run = 0+numProcess(1)
		sleeping = 0+numProcess(2)
		idel = 0+numProcess(3)
		detail = numProcess(4)
		
			If DO_EVENT ="y" And TH_UTIL > 0 And AllProcess > TH_UTIL Then
			
				title = SERVER & " number of Processes High"
				detailmsg = "number of Processes " & AllProcess &" > Threshold " & TH_UTIL  & vbCrlf & _
							detail
			 MyCreateEvent Severity, title , detailmsg , strResname, AKPID
			
			End If 
			If DO_EVENT ="y" And TH_RUNNING > 0 And run > TH_RUNNING Then
			
				title = SERVER & " number of Running Processes High"
				detailmsg = "Number of Running Process " & run &" > Threshold " & TH_RUNNING & vbCrlf & _
							detail
			 MyCreateEvent Severity, title , detailmsg , strResname, AKPID
			
			End If 
		
			If DO_DATA = "y" Then
			 
			 MyCreateData " Number of Processes", SERVER & " Number of Processes" , AllProcess ,detail,strResname
			 MyCreateData " Number of Running Processes", SERVER & " Number of Running Processes" , run, detail ,strResname
			End If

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

    streamID = "Tru64::" & SERVER & "::" & i_info
    dynaLegend = legend
                            
 NQEXT.CreateData streamID, legend, dynaLegend, strObj, value, detail, 0

End Sub



]]>
</Script>
</ScriptDef>

