<PROLOGUE>
<![CDATA[

]]>
</PROLOGUE>


<KSID>
  <Type>Regular</Type>
  <Name>ALESSLINUX_MemUtil</Name>
  <Desc>Monitors Mail queues, Queue total bytes, queue max byte</Desc>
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
  <Type name="BSD_MACHINEFOLDER"></Type>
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
  <Desc>Monitors pending mail queue in number of queue, total bytes, maximum bytes.</Desc>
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
  <Param name="AKPID">
    <Desc>Action Taken</Desc>
    <Value>AKP_NULL</Value>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="FOLDER_QUEUE">
    <Desc>Mail QUEUE Setting</Desc>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="FOLDER_QMByte">
    <Desc>Queue Maximum Bytes</Desc>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="FOLDER_QTByte">
    <Desc>Queue Total Bytes</Desc>
    <ReqInput>0</ReqInput>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DO_QUEUE">
    <Desc>Number of Queue limit</Desc>
    <Delim></Delim>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>1569325055</Max>
    <Value>50</Value>
    <Unit>#</Unit>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent>FOLDER_QUEUE</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="SEV_QUEUE">
    <Desc>Severity for Queue Limit</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>10</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FOLDER_QUEUE</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DATA_QUEUE">
    <Desc>Collect Number of Queue</Desc>
    <Delim></Delim>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Unit></Unit>
    <Value>n</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FOLDER_QUEUE</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="DO_QMByte">
    <Desc>Queue max bytes Threshold</Desc>
    <Delim></Delim>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>1569325055</Max>
    <Value>150000</Value>
    <Unit>Bytes</Unit>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent>FOLDER_QMByte</Parent>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="SEV_QMByte">
    <Desc>Severity for QUEUE Max. Byte</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>5</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FOLDER_QMByte</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DATA_QMByte">
    <Desc>Collect Max Queue Byte</Desc>
    <Delim></Delim>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Unit></Unit>
    <Value>n</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FOLDER_QMByte</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="DO_QTByte">
    <Desc>Threshold for QUEUE Total Bytes</Desc>
    <Delim></Delim>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>1569325055</Max>
    <Value>0</Value>
    <Unit>Bytes</Unit>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent>FOLDER_QTByte</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="SEV_QTByte">
    <Desc>Severity for QUEUE Total Bytes</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>15</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FOLDER_QTByte</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DATA_QTByte">
    <Desc>Collect QUEUE Total Bytes</Desc>
    <Delim></Delim>
    <Type>String</Type>
    <Size>1</Size>
    <Range>ny</Range>
    <Unit></Unit>
    <Value>n</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FOLDER_QTByte</Parent>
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

		TRACE = TRACE & vbCrlf & "BSD_MachineFOLDER=" & BSD_MachineFOLDER
            'may be several server
            	NUMBER_SERVER = split (BSD_MachineFOLDER, ",")
            	For i=0 To UBound(NUMBER_SERVER)
            		thisServer = split(NUMBER_SERVER(i),":")
            		SERVER = trim(thisServer(1))
            		
            		strResname = "BSD_MachineFOLDER = #" & Cint(thisServer(UBound(thisServer))) & ":" & NUMBER_SERVER(i)
            		
            		GetServerInfo SERVER,strResname
            	Next

 		TRACE ="<BSD Trace>" & vbCrlf&  TRACE & vbCrlf & "</BSD Trace>"		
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
	ssh.os = "bsd"
	If(len(ssh.err) =0  And ssh.connected) Then

			strLine = "" & ssh.mailq
			If(InStr(strLine,"+++")) Then	

				value = split(strLine,"+++")
		
				queue = 0+value(0)
				queue_totalbyte = 0+value(1)

				queue_maxbyte =  0 + value(2)  
				detail =  value(3) 
		
			
				If DO_QUEUE > 0 And queue > DO_QUEUE Then
				
					title = SERVER & " Mail Queue High"
					detailmsg = "Number of Mail Queue: #" & queue &" > Threshold " & DO_QUEUE & "" & vbCrlf & _
								detail
				 MyCreateEvent SEV_QUEUE, title , detailmsg , strResname, AKPID
				
				End If
				
				If DATA_QUEUE = "y" Then
				 MyCreateData " Mail Queue ", SERVER & " # of Mail Queue " , queue , detail, strResname
				End If
				
				If DO_QMByte > 0 And queue_maxbyte > DO_QMByte Then
				
					title = SERVER & " Mail Queue Max. Bytes High"
					detailmsg = "Max. Bytes Mail Queue : " & queue_maxbyte &" Bytes > Threshold " & DO_QMByte & " Bytes" & vbCrlf & _
								detail
				 MyCreateEvent SEV_QMByte, title , detailmsg , strResname, AKPID
				
				End If
				
				If DATA_QUEUE = "y" Then
				 MyCreateData " Mail Queue Max. Bytes", SERVER & " Max. Bytes Mail Queue " , queue_maxbyte , detail, strResname
				End If
				
				If DO_QTByte > 0 And queue_totalbyte > DO_QTByte Then
				
					title = SERVER & " Mail Queue Total Bytes High"
					detailmsg = "Total Bytes Mail Queue : " & queue_totalbyte &" Bytes > Threshold " & DO_QTByte & " Bytes" & vbCrlf & _
								detail
				 MyCreateEvent SEV_QTByte, title , detailmsg , strResname, AKPID
				
				End If
				
				If DATA_QUEUE = "y" Then
				 MyCreateData " Mail Queue Max. Bytes", SERVER & " Total Bytes Mail Queue " , queue_totalbyte , detail, strResname
				End If


		Else

			title = SERVER & "No Mail Queue Information Return " 
			detailmsg = SERVER &  " Error:" & vbCrlf & _
						ssh.err
			 MyCreateEvent Severity, title , detailmsg , strResname, AKPID

	
		End If
	
	Else
	
		title = SERVER & " Connection fail " 
		detailmsg = SERVER &  " Error:" & vbCrlf & _
					ssh.err
	 MyCreateEvent Severity, title , detailmsg , strResname, AKPID
	
	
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

    streamID = "BSD::" & SERVER & "::" & i_info
    dynaLegend = legend
                            
 NQEXT.CreateData streamID, legend, dynaLegend, strObj, value, detail, 0

End Sub


]]>
</Script>
</ScriptDef>

