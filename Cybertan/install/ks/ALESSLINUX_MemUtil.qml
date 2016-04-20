<PROLOGUE>
<![CDATA[

]]>
</PROLOGUE>


<KSID>
  <Type>Regular</Type>
  <Name>Tru64_CpuUtil</Name>
  <Desc>Monitors the use of physical memory, virtual memory, Paging Space.</Desc>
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
  <Desc>Monitors the use of physical memory, virtual memory, and swap space.  (Swap space is analogous to the Windows OS paging file.)  This Knowledge Script raises an event if any usage level crosses the threshold you specify, or if there are any script errors. </Desc>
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
  <Param name="TH_PHYSICAL_KB">
    <Desc>Minimum physical memory free (KB) threshold</Desc>
    <Delim></Delim>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>1000000</Max>
    <Value>0</Value>
    <Unit>KB</Unit>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent></Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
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
  <Param name="TH_VIRTUAL_KB">
    <Desc>Minimum total virtual memory free (KB) threshold</Desc>
    <Delim></Delim>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>1000000</Max>
    <Value>0</Value>
    <Unit>KB</Unit>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent></Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="TH_PAGE">
    <Desc>Maximum total swap used (%) threshold. 0 for ignore</Desc>
    <Delim></Delim>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>100</Max>
    <Value>40</Value>
    <Unit></Unit>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent></Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="TH_PAGE_KB">
    <Desc>Minimum total swap free (KB) threshold</Desc>
    <Delim></Delim>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>1000000</Max>
    <Value>0</Value>
    <Unit>KB</Unit>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent></Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="SEV_PHYSICAL">
    <Desc>Event severity level for physical memory</Desc>
    <Delim></Delim>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>5</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent></Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="SEV_VIRTUAL">
    <Desc>Event severity level for total virtual memory</Desc>
    <Delim></Delim>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>10</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent></Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="SEV_PAGE">
    <Desc>Event severity level for PAGE</Desc>
    <Delim></Delim>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>10</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent></Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="AKPID">
    <Desc>Action Taken</Desc>
    <Delim></Delim>
    <Range></Range>
    <Unit></Unit>
    <Value>AKP_NULL</Value>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent></Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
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
	Set fstelnet= createobject("Foreshow.FsTelnetCom")
		fstelnet.hostname = SERVER
		fstelnet.username = USERNAME
		fstelnet.password = PASSWORD
		fstelnet.cmdtimeout = 50000
		fstelnet.shellprompt  = SHELLPROMPT

errmsg = fstelnet.telnetsessionconnect() 

If errmsg = "" Then

	strLine = fstelnet.sessionsend("/usr/netiq/aless/memutil.pl")	
	If(InStr(strLine,"+++")) Then	

		value = split(strLine,"+++")
		
		virtual_per = 0+value(1)
		virtual_free = 0+value(2)

		physical_per =  0 + value(3)  
		physical_free = 0 + value(4) 
		
		page_per = 0+ value(5)
		page_free = 0+ value(6)
				
		detail = value(7)
		
		
			If DO_EVENT ="y" And TH_PHYSICAL > 0 And physical_per > TH_PHYSICAL Then
			
				title = SERVER & " Physical Memory Usage High"
				detailmsg = "Physical Memory Usage " &  Format$(physical_per, "0.00") &"% > Threshold " & TH_PHYSICAL & "%" & vbCrlf & _
							detail
			 MyCreateEvent SEV_PHYSICAL, title , detailmsg , strResname, AKPID
			
			End If 
		
			If DO_EVENT ="y" And physical_free < TH_PHYSICAL_KB Then
			
				title = SERVER & " Physical Memory Amount Free is low"
				detailmsg = "Physical Memory Free " & physical_free &"KB < Threshold " & TH_PHYSICAL_KB & "KB" & vbCrlf & _
							detail
			 MyCreateEvent SEV_PHYSICAL, title , detailmsg , strResname, AKPID
			
			End If 
		
			If DO_EVENT ="y" And TH_VIRTUAL > 0 And virtual_per > TH_VIRTUAL  Then
			
				title = SERVER & " Virtual Memory Usage High"
				detailmsg = "Virtual Memory Usage " &  Format$(virtual_per,"0.00") &"% > Threshold " & TH_VIRTUAL & "%" & vbCrlf & _
							detail
			 MyCreateEvent SEV_VIRTUAL, title , detailmsg , strResname, AKPID
			
			End If 
			If DO_EVENT ="y" And virtual_free < TH_VIRTUAL_KB Then
			
				title = SERVER & " Virtual Memory Amount Free is low"
				detailmsg = "Virtual Memory Free " & virtual_free &"KB < Threshold " & TH_VIRTUAL_KB & "KB" & vbCrlf & _
							detail
			 MyCreateEvent SEV_VIRTUAL, title , detailmsg , strResname, AKPID
			
			End If 	

			If DO_EVENT ="y" And TH_PAGE > 0 And page_per > TH_PAGE  Then
			
				title = SERVER & " Paging Space Usage High"
				detailmsg = "Paging Space Usage High " &  Format$(page_per,"0.00") &"% > Threshold " & TH_PAGE & "%" & vbCrlf & _
							detail
			 MyCreateEvent SEV_PAGE, title , detailmsg , strResname, AKPID
			
			End If 
			If DO_EVENT ="y" And page_free < TH_PAGE_KB Then
			
				title = SERVER & " Paging Space Amount Free is low"
				detailmsg = "Paging Space Amount Free " & page_free &"KB < Threshold " & TH_PAGE_KB & "KB" & vbCrlf & _
							detail
			 MyCreateEvent SEV_PAGE, title , detailmsg , strResname, AKPID
			
			End If 	

			
			If DO_DATA = "y" Then
			 
			 MyCreateData " Physical Memory Usage", SERVER & " Physical Memory Usage % " , physical_per , detail,strResname
			 MyCreateData " Physical Memory Amount Free", SERVER & " Physical Memory Amount Free " , physical_free , detail,strResname
		
			 MyCreateData " Virtual Memory Usage", SERVER & " Virtual Memory Usage % " , virtual_per , detail,strResname
			 MyCreateData " Virtual Memory Amount Free", SERVER & " Virtual Memory Amount Free " , virtual_free , detail,strResname

			 MyCreateData " Paging Space Usage", SERVER & " Paging Space Usage % " , page_per , detail,strResname
			 MyCreateData " Paging Space Amount Free", SERVER & " Paging Space Amount Free " , page_free , detail,strResname

		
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

    streamID = "LINUX::" & SERVER & "::" & i_info
    dynaLegend = legend
                            
 NQEXT.CreateData streamID, legend, dynaLegend, strObj, value, detail, 0

End Sub


]]>
</Script>
</ScriptDef>

