<PROLOGUE>
<![CDATA[

]]>
</PROLOGUE>


<KSID>
  <Type>Regular</Type>
  <Name>Tru64_CpuUtil</Name>
  <Desc>Monitors collective memory usage for specified processes.</Desc>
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
  <Type name="LINUX_MEMORYFOLDER"></Type>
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
  <Desc>Monitors the user-specified processes collectively for total memory usage . Raises an event if thresholds are exceeded.</Desc>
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
  <Param name="DO_NOPROCESS">
    <Desc>Raise event for not running process? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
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
  <Param name="TH_PROCESS">
    <Desc>Process list to monitor, seprate by comma.</Desc>
    <Delim>,</Delim>
    <Value>oracle,telnetd</Value>
    <ReqInput>1</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="TH_MEM_UTIL">
    <Desc>Threshold memory usage for specified process, 0 for ignore.</Desc>
    <Delim></Delim>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>100</Max>
    <Value>50</Value>
    <Unit>%</Unit>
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
    <Value>10</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="NOPROCESS_Sev">
    <Desc>Severity for not running process</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>3</Value>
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
Dim ProcessList



Sub Main
	'If NQEXT.IterationCount() = 1 Then
'LINUX_CPUFOLDER=LINUX:dbs1 :CPU:176
'LINUX_CPUOBJ=LINUX:dbs1 :CPU:cpu0:177,LINUX:dbs1 :CPU:cpu1:178
'resname = "SQLT_DatabaseObj = #" & 10 & full_object
 'MSActions severity, eventmsg, AKPID, resname, detailmsg
'NQEXT.CreateEvent 20, "Test Object " &  thiscpu(UBound(thiscpu) -1), AKPID, errObj, 0.0, NUMBER_CPU_INSTANCE(i) & vbCrlf & errObj & vbCrlf &LINUX_CPUFOLDER& vbCrlf &LINUX_CPUOBJ ,"",0 , 0

            'may be several server
            	NUMBER_SERVER = split (LINUX_MEMORYFOLDER, ",")

            
                For i=0 To UBound(NUMBER_SERVER)
            		thisServer = split(NUMBER_SERVER(i),":")
            		SERVER = trim(thisServer(1))
            		strResname = "LINUX_MEMORYFOLDER = #" & Cint(thisServer(UBound(thisServer)) )& ":" & NUMBER_SERVER(i)
            		GetServerInfo SERVER,strResname
            	Next
            	    	
 		TRACE ="<LINUX Trace>" & vbCrlf&  TRACE & vbCrlf & "</LINUX Trace>"		
 		NQEXT.QTRACE TRACE

 		
End Sub


Sub GetServerInfo(SERVER,strResname)
    
	If NQEXT.IterationCount() = 1 Then


		CheckAgentVersion
		machineName = NQExt.GetMachName()  
			
		If Len(SERVER)<1 Or Len(USERNAME) <1 Or Len(PASSWORD) <1 Then

            eventMsg = "No server Infomation define " & SERVER
            
            detailMsg = "Enter USERNAME/PASSWORD value and Run Again" & vbCrlf 
            
  		     NQEXT.CreateEvent 40, eventMsg, AKPID, strResname, 0, "", 0, 0
             NQEXT.MCAbort strResname, eventMsg, 40, False, True

        End If

	End If	
  	Set fstelnet= createobject("Foreshow.FsTelnetCom")      
		fstelnet.hostname = SERVER
		fstelnet.username = USERNAME
		fstelnet.password = PASSWORD
		fstelnet.shellprompt  = SHELLPROMPT
		fstelnet.cmdtimeout = 50000
		
        ProcessList = Replace(TH_PROCESS,"<", "\<")
        ProcessList = Replace(ProcessList,">", "\>")
        ProcessList  = Replace (ProcessList,","," ")
'
'code here
'
errmsg = fstelnet.telnetsessionconnect() 

If errmsg = "" Then
	strLine = fstelnet.sessionsend("/usr/netiq/aless/processdetail.pl " &  ProcessList)	
	If(InStr(strLine,"+++")) Then	
	
		Dim  str2Array,value
		str2Array = split(strLine,"++++")
		value = split(str2Array(1),";")
		 
		For i=0 To UBound(value)
		
		
			If InStr(value(i),"++") > 0 Then
					thisprocess = split(value(i),"++")
				If thisprocess(1)= "NA" And DO_NOPROCESS = "y" Then
		
					title = "Process Not Running (" & thisprocess(0) & ")"
					detailmsg = SERVER & " Process not Running (" & thisprocess(0) & ")"
				 	MyCreateEvent Severity, title , detailmsg , strResname, AKPID
		
					thisprocessname = thisprocess(0)
					totalcpu = -1
					totalmem = -1
					detail = thisprocessname & " not Running"
				
				Else
					thisprocessname = trim(thisprocess(0))
					totalmem = 0+thisprocess(2)
					detail = thisprocess(3)
			
		
					If DO_EVENT ="y" And TH_MEM_UTIL > 0 And totalmem > TH_MEM_UTIL Then
					
						title = SERVER & " " & thisprocessname & " Memory High"
						detailmsg = thisprocessname & " Memory Usage " & totalmem &"% > Threshold " & TH_MEM_UTIL & "%"  & vbCrlf & _
									detail
					 MyCreateEvent Severity, title , detailmsg , strResname, AKPID
					
					End If 
									
				End If
		
					If DO_DATA = "y" Then
					 MyCreateData thisprocessname & " Memory Usage", SERVER & " Process Memory usage - " & thisprocessname , totalmem, detail ,strResname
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
 MyCreateEvent Severity, title , detailmsg , strResname , AKPID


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

