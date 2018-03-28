<KSID>
  <Type>Regular</Type>
  <Name>PIC_CheckMailr</Name>
  <Desc>Generate an event while specific POP3 account received a Email Notification(ver: 9.2.0.8r).</Desc>
  <Version>
    <AppManID>9.2.0.8</AppManID>
    <KSVerID>1.5</KSVerID>
  </Version>
  <NeedPWD>0</NeedPWD>
  <AdminOnly>0</AdminOnly>
  <UnixOnly>0</UnixOnly>
  <DataSrcID>0</DataSrcID>
  <Platform>-1</Platform>
  <OptionExplicit>0</OptionExplicit>
  <OriginKSName></OriginKSName>
</KSID>

<ObjType fullpath="0" dropfolderlist="0" styleversion="3">
  <Type name="NT_MachineFolder"></Type>
  <Type name="NT_WindowsOS"></Type>
</ObjType>

<Schedule>
  <Default type="interval" runmode="sched">
    <Interval>
      <Hour>0</Hour>
      <Minute>1</Minute>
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
  <Desc>Generate an event while specific POP3 account received an Email Notification.(ver: 9.2.0.8r).</Desc>
  <Param name="POP3_SETTING">
    <Desc>POP3 Configuration</Desc>
    <Type>String</Type>
    <Size>100</Size>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_SERVER">
    <Desc>POP3 Server</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>100</Size>
    <Range>._abcdefghijklmnopqrstuvwxyz-ABCDEFGHIJKLMNOPQRSTUVWXYZ1234567890</Range>
    <Value>mail.netiq.com.tw</Value>
    <ReqInput>1</ReqInput>
    <Parent>POP3_SETTING</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_PORT">
    <Desc>POP3 Server Port</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>5</Size>
    <Value>110</Value>
    <ReqInput>1</ReqInput>
    <Parent>POP3_SETTING</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_USER">
    <Desc>Logon user name</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>256</Size>
    <Value>netiqalert@netiq.com.tw</Value>
    <ReqInput>1</ReqInput>
    <Parent>POP3_SETTING</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_PASSWORD">
    <Desc>Password</Desc>
    <Delim>^</Delim>
    <ReqInput>0</ReqInput>
    <I_Type>I_EDIT(1)</I_Type>
    <Parent>POP3_SETTING</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="Parse_SETTING">
    <Desc>Filter Configuration</Desc>
    <Type>String</Type>
    <Size>100</Size>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_MAXMSGNO">
    <Desc>max number of messages to get</Desc>
    <Type>Integer</Type>
    <Min>-1</Min>
    <Max>256</Max>
    <Value>10</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>Parse_SETTING</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_MAXMSGSTRING">
    <Desc>max number of strings to get for one email message</Desc>
    <Type>Integer</Type>
    <Value>1024</Value>
    <ReqInput>0</ReqInput>
    <Parent>Parse_SETTING</Parent>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_FROM">
    <Desc>From filter (regular expression)</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>512</Size>
    <ReqInput>0</ReqInput>
    <Parent>Parse_SETTING</Parent>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_SUBJECT">
    <Desc>subject filter (regular expression)</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>5000</Size>
    <ReqInput>0</ReqInput>
    <Parent>Parse_SETTING</Parent>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_BODY">
    <Desc>Body filter (regular expression)</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>5000</Size>
    <ReqInput>0</ReqInput>
    <Parent>Parse_SETTING</Parent>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_DelMsg">
    <Desc>Delete exist mail after readed?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_DATA">
    <Desc>Collect data? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>ynYN</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_EnSave">
    <Desc>Save mail to log?(y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>ynYN</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN()</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_FilePath">
    <Desc>Mail log path?(ex: c:\tmp)</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>512</Size>
    <Value>c:\tmp</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN()</I_Type>
    <Parent>PRM_EnSave</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_SEV">
    <Desc>Event Severity</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>15</Value>
    <Unit>SevLevel</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_SEVERR">
    <Desc>Error Severity</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>25</Value>
    <Unit>SevLevel</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="AKPID">
    <Desc>Action taken</Desc>
    <Value>AKP_NULL</Value>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
</Parameter>

<ActionDef></ActionDef>

<AdvanceConfig>
  <EventOp>
    <OccurCnt nCount="1" nInterval="1">0</OccurCnt>
  </EventOp>
  <DataOp>
    <CollectIter>1</CollectIter>
    <CollectUponEvt pauseonevtstop="0">0</CollectUponEvt>
    <CollectDetail>1</CollectDetail>
    <NoArchiveDetail>0</NoArchiveDetail>
    <ReportArchive>0</ReportArchive>
  </DataOp>
</AdvanceConfig>

<ScriptDef>
  <Script language="VBScript">
<![CDATA[' ### Import Pop3 message to am
' ### Developer Com: Frank.Chou
' ### MA: Neo
' ### Last modified date: 2017/10/26
' ### Version: 9.2.0.8r
' ### Developer KS: Neo.Hung (Foreshow Corp.)
' ### Modified: 1. add delete mail function
' ### 			2. modify mail empty issue. (no event)
' ### 			3. Use FsmcSetup.msi component(Foreshow Corp.)
' ### 			4. enable date create(file base mode ANSI)
' ### 			5. 


'Create the Pop3 object
Dim oPop3
Dim bCreateProxyEvent
Dim iterCount

Dim subjectExp
Dim bodyExp

Dim delMsgs	'PRM_DelMsg

'Create event
Sub MyCreateEvent(i_nSeverity, i_strShortMsg , i_strDetailMsg,i_strObj , i_nEventID)
	
	If bCreateProxyEvent = false Then
		NQEXT.MSActions i_nSeverity, i_strShortMsg, AKPID, i_strObj, i_strDetailMsg
	Else
		' create proxy event To support proxy maintenance
		NQEXT.CreateEvent i_nSeverity, i_strShortMsg, AKPID, i_strObj, 0, i_strDetailMsg, "", i_nEventID, 0, False
	End If
End Sub

'N: file for data save¡]ANSI¡^
Sub WriteFile(Byval strFileName,Byval strMessage)
	On Error Resume Next
	Dim objFSO, objTextFile
	Set objFSO = CreateObject("Scripting.FileSystemObject")
	Set objTextFile = objFSO.OpenTextFile(strFileName, 2, True) 'ForWriting = 2
	objTextFile.WriteLine(strMessage)
	objTextFile.Close	
	If Err.number <> 0 Then 
		NQExt.CreateEvent errSev, "Write data file failure.", AKPID, "NT_MachineFolder = " & NT_MachineFolder, 0.0, "Error: " & vbCrlf &  Err.Description, "", 0, 0, 1 		
		Err.Clear
	End If	
	
	Set objFSO = nothing
End Sub

'N: Get AM install path
Function GetInstallPath()
	Dim amInstPath
	
    amInstPath = ""
    On Error Resume Next 

    ' Load WSH for registry read
    Set objWSH = CreateObject("WScript.Shell")
    If Err.Number <> 0 Or objWSH Is Nothing Then
    	GetInstallPath = ""
        Set objWSH = Nothing    	
    	Exit Function
    End If
            	
    ' Get the installation path of AppManager [32-bit Windows]
    amInstPath = objWSH.RegRead("HKEY_LOCAL_MACHINE\SOFTWARE\NetIQ\AppManager\4.0\InstallPath")
    If Err.number <> 0 Or amInstPath = "" Then
    	Err.Clear
    	' Try location on 64-bit Windows
        amInstPath = objWSH.RegRead("HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\NetIQ\AppManager\4.0\InstallPath")

        If Err.number <> 0 Or amInstPath = "" Then
        	GetInstallPath = ""
	        Set objWSH = Nothing
	        Err.Clear
            Exit Function
        End If
    End If      

    GetInstallPath = amInstPath 
    Set objWSH = Nothing
End Function

Sub CheckagentVersion ()

	Dim version

	NQExt.MCVersion "netiqmc.exe", version
	
	' sheduled and ad-hoc maintenance
	If version < MIN_MC_VERSION Then
		bCreateProxyEvent = false
	Else
		bCreateProxyEvent = true	
	End If
	
End Sub

Sub Main()

 	On Error Resume Next

 	Dim detailMsg
 	
 	'N: For data collect
 	Dim MailStat 	'found mail
 	Dim tMailSum	'Total message summary
 	Dim tMailCount	'Total mail count
 	
 	Dim filepath	'data file
 	
 	MailStat = False
 	
	'N: Check mail delete after readed.
	If PRM_DelMsg = "y" Then
		delMsgs = "0"
	Else
	  	delMsgs = "1"
	End If

	iterCount = NQExt.IterationCount()
 	
	If iterCount = 1 Then
	    Set subjectExp = New  RegExp
	    subjectExp.Pattern = PRM_SUBJECT
	    subjectExp.IgnoreCase = True
	    subjectExp.Global = True
	    
	    Set bodyExp = New  RegExp
	    bodyExp.Pattern = PRM_BODY
	    bodyExp.IgnoreCase = True
	    bodyExp.Global = True
	     
	    CheckAgentVersion
	End If    

	Set oPop3 = CreateObject("Foreshow.MailClient")
	
	If Err.Number <> 0 Then
		detailMsg =	"The Foreshow POP3 Libraries is not " & vbCrlf _
                	& "installed or not registered." & vbCrlf & vbCrlf _
                    & "CreateObject returned " & Err.Number & vbCrlf _
                    & Err.Description
        
        'NQExt.MCAbort objlist, detailMsg, PRM_SEVERR, True, False 'stop the Job
        MyCreateEvent  PRM_SEVERR, "Mail check error. (" & cstr(Err.Number) & ")" , detailMsg, "NT_MachineFolder = " & NT_MachineFolder, 0
        
		Err.clear
    Else
		oPop3.regexFrom = PRM_FROM
		oPop3.regexSubject = PRM_SUBJECT
		oPop3.regexBody = PRM_BODY
		oPop3.maxMsgNo = PRM_MAXMSGNO
		oPop3.maxMsgString = PRM_MAXMSGSTRING
    	
    	'Methods: connect(userid, password, server, port, authmode, delMessage); string	
    	If oPop3.connect(PRM_USER, PRM_PASSWORD, PRM_SERVER, PRM_PORT, "1", delMsgs) Then
			If oPop3.arrayLen > 0 Then
				MailStat = True
				tMailCount = oPop3.arrayLen
								
				Dim msgArray,subjectArray
				msgArray = split (oPop3.outputStream , "|FSMC|")
				subjectArray = split (oPop3.subjectStream , "|FSMC|")
				
				For i = 0 To oPop3.arrayLen - 1
					MyCreateEvent  PRM_SEV, subjectArray(i), msgArray(i), "NT_MachineFolder = " & NT_MachineFolder, 0	
					tMailSum =	tMailSum & "(#" & cstr(i+1) & ") " & msgArray(i) & _ 
								"##############################################################" & vbCrlf & vbCrlf
				Next
	    	End If
		Else
			If (oPop3.err = "MailBox is Empty") Then
				MailStat = True
				tMailCount = 0
				tMailSum = ""								    
			Else
				MyCreateEvent  PRM_SEVERR, "Check mail error", "Error messages: " & oPop3.err ,"NT_MachineFolder = " & NT_MachineFolder, 0
			End If		
		End If	    	
    End If
	
	' Collect data
	If (PRM_DATA = "y") And (MailStat = True) Then
		'Get AMInstPath
		filepath = GetInstallPath()
		
		If filepath <> "" Then
			filepath = filepath & "\bin\" & "CheckMail_" & CStr(NQEXT.GetJobID()) & ".tmp"
			WriteFile filepath, "Number of mail found: " & tMailCount & vbCrlf & vbCrlf & tMailSum 
						
			NQEXT.CreateData	1, "Check mail for: " & PRM_USER, "", "", tMailCount, filepath, 1, "", -1, -1.0, -1.0, 1	
		Else
			NQEXT.CreateData 	1, "Check mail for: " & PRM_USER, "", "", tMailCount, _ 
								"Number of mail found: " & tMailCount & vbCrlf & vbCrlf & tMailSum, 0, "", -1, -1.0, -1.0, 0
		End If
	End If

	
	Set oPop3  = Nothing 
	
	'N: test event
	'MyCreateEvent  21, "test", "test: " & tMailSum, "NT_MachineFolder = " & NT_MachineFolder, 0
	  
End Sub


]]>
</Script>
</ScriptDef>

