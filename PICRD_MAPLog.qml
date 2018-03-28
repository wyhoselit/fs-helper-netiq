<KSID>
  <Type>Regular</Type>
  <Name>PIC_MAPLog</Name>
  <Desc>To read ASCII text files for MAP log, and create event. (ver: 9.2.2.0r)</Desc>
  <Version>
    <AppManID>9.2.2.0</AppManID>
    <KSVerID>1.2</KSVerID>
  </Version>
  <NeedPWD>0</NeedPWD>
  <AdminOnly>0</AdminOnly>
  <UnixOnly>0</UnixOnly>
  <DataSrcID>0</DataSrcID>
  <Platform>-1</Platform>
  <OptionExplicit>1</OptionExplicit>
  <OriginKSName></OriginKSName>
</KSID>

<ObjType fullpath="0" dropfolderlist="0" styleversion="3">
  <Type name="NT_MachineFolder"></Type>
  <Type name="NT_WindowsOS"></Type>
</ObjType>

<Schedule>
  <Default type="runonce" runmode="sched"></Default>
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
  <Desc>To read ASCII text files for MAP log, and create event. (ver: 9.2.1.7r)</Desc>
  <Param name="PRM_FilePath">
    <Desc>MAP file path:</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>2048</Size>
    <Value>D:\FTP\MAP</Value>
    <ReqInput>1</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_FileName">
    <Desc>File name(s), can use * and ? wildcards</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>512</Size>
    <Range>()[]*?_+.abcdefghijklmnopqrstuvwxyz-ABCDEFGHIJKLMNOPQRSTUVWXYZ1234567890</Range>
    <Value>*MAP_*.txt</Value>
    <ReqInput>1</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_Charset">
    <Desc>MAP file charset(Unicode, utf-8, ANSI)</Desc>
    <Type>String</Type>
    <Size>10</Size>
    <Value>BIG5</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_COMBOBOX("Unicode","UTF-8","BIG5")</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DO_DATA">
    <Desc>Collect data? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DO_EVENT">
    <Desc>Raise event? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="Severity">
    <Desc>Event severity level</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>15</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>DO_EVENT</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DO_noEVENET">
    <Desc>Raise event if no file found? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>n</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="noSeverity">
    <Desc>Event severity level for no file found</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>25</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>DO_noEVENET</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="FDR_Log">
    <Desc>Log Option</Desc>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="en_bak">
    <Desc>Enable log backup? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_Log</Parent>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="bak_folder">
    <Desc>Backup log file location? (c:\tmp)</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>2048</Size>
    <Value>D:\FTP\MAP\Backup</Value>
    <ReqInput>1</ReqInput>
    <Parent>en_bak</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="en_del">
    <Desc>Delete old log file? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_Log</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="errSev">
    <Desc>Event error severity level</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>40</Value>
    <Unit>Severity</Unit>
    <ReqInput>1</ReqInput>
    <I_Type>I_SPIN</I_Type>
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
<![CDATA['### Please do not remove the following comments.
'### Copyright (c) 1995 - 2017 Foreshow Corp. All rights reserved.
'###
'### Filename:  PIC_MAPtoCMS.qml -> PIC_MAPLog.qml 
'### Branch:    main
'### $Revision: #6 $
'### Develop by Neo.Hung(Foreshow Corp.)
'### LastDate: 2017-11-13
'### ReVer: v1.6r(Modify)
'### KS version: 9.2.2.0r
'### Description:	1. Check file and transfer to event. (2017/10/30)
'###				2. Do data and event. (2017/10/30)
'###				3. Change code for vbs(utf8 issue) (2017/11/07)
'###				4. Add backup log function. (2017/11/07)


' Constants
Const UNITNUMBER = "^^#"
Const clngTwoMinutes = 120000	'for run process
Const AM_INSTALL_PATH = "HKEY_LOCAL_MACHINE\SOFTWARE\NetIQ\InstallPath"
Const AM_BIN		  = "AppManager\bin"
Const NETIQ_DEBUG	  = "temp\NetIQ_Debug"
Const BACK_SLASH	  = "\"

'####################################################
'N: Standard Create event
Sub MyCreateEvent  (Severity, ShortMsg, ObjName, DetailMsg)
		NQExt.CreateEvent Severity, ShortMsg, AKPID, ObjName, 0.0, DetailMsg, "", 0, 0, 1
End Sub
'####################################################

'####################################################
'N: file for data save¡]ANSI¡^
Sub WriteFile(Byval strFileName,Byval strMessage)
	On Error Resume Next
	Dim objFSO, objTextFile
	Set objFSO = CreateObject("Scripting.FileSystemObject")
	Set objTextFile = objFSO.OpenTextFile(strFileName, 2, True) 'ForWriting = 2
	objTextFile.WriteLine(strMessage)
	objTextFile.Close	
	If Err.number <> 0 Then 
		MyCreateEvent errSev, "Write data file failure.", "NT_MachineFolder = " & NT_MachineFolder, "Error: " & vbCrlf &  Err.Description 		
		Err.Clear
	End If
	Set objFSO = Nothing
	Set objTextFile = Nothing
End Sub
'####################################################


'####################################################
'N: file read for UTF8 type
Function uReadFile(Byval strFileName,ByRef retData)
	On Error Resume Next
	Dim sFile
	
	sFile =  PRM_FilePath & "\" & strFileName
	Dim objStream
	Set objStream = CreateObject("ADODB.Stream")
	objStream.CharSet = PRM_Charset
	objStream.Open
	objStream.LoadFromFile(sFile)
	retData = objStream.ReadText()
	Set objStream = Nothing
	
	If Err.number <> 0 Or retData = "" Then 
		MyCreateEvent errSev, "Read MAP file failure: " & sFile, "NT_MachineFolder = " & NT_MachineFolder, "Error: " & vbCrlf &  Err.Description 		
		uReadFile = False
	Else
		uReadFile = True
	End If
End Function
'####################################################

'####################################################
'#### Create folder
Function aCreateFolder(ByVal fldr, ByRef nFldr)	

	On Error Resume Next
	Dim dfso
	Dim Gnow 
	
	Set dfso = CreateObject("Scripting.FileSystemObject")
	Gnow = Now()
	nFldr = fldr & "\MAPLog_" & DatePart("yyyy",Gnow) & Right("0" & DatePart("m",Gnow),2) & Right("0" & DatePart("d",Gnow),2)
			
	If (dfso.FolderExists(nFldr)) Then	
		aCreateFolder = True				
	Else
		dfso.CreateFolder(nFldr)	
		If Err.Number <> 0 Then
			MyCreateEvent errSev, "Create backup folder error. ", "NT_MachineFolder = " & NT_MachineFolder, "Backup folder: " & nFldr & vbCrlf & "Error: " & vbCrlf &  Err.Description 		
			aCreateFolder = False
		Else
			aCreateFolder = True
		End If
	End If
	Set dfso = Nothing
	
End Function
'####################################################

'######################################################################################
'#### Run Command ####
Function RunCommand(strCommandString, ByRef strErrorMessage)
      Dim strCommand
      Dim lngReturn, lngExitCode
      Dim exitCode
      
      ' ENG201392 - Action_DosCommand: Action Failure: Converting XML to plain text failed.
      strCommand = "cmd /c " & strCommandString 

      lngReturn  = NQWinExt.nqCreateProcess("", CStr(strCommand), 0, CStr(""), clngTwoMinutes, exitCode)
      lngExitCode = CLng(exitCode)
      
      If lngReturn  = 0 Then
              'If lngExitCode = 0 Then
                      RunCommand = True
              'Else
              '        strErrorMessage = "Command Failed: An unexpected exit code of " & CStr(lngExitCode) & " was returned"
              '        RunCommand = False
              'End If
      Else
              strErrorMessage = "An attempt to execute the command failed with an error code of " & CStr(lngReturn)
              RunCommand = False
      End If
     
End Function
'######################################################################################


Sub main()
	On Error Resume Next
	
	Dim		ShortMsg, DetailMsg
	Dim 	objWshShell, AMInstallPath, tempFile			
    Dim     HostName, sJobID   
    Dim		qcmd, strErrorMessage
    Dim 	hasData
    
	'For read tmp file
	Dim 	fso, file, fileList, intCount, uData
	Dim 	CMSformat
	Dim		dfilepath
	
	Dim		resmsg
	resmsg = "NT_MachineFolder = " & NT_MachineFolder	
	hasData = False
	
'######################################################################################
	'N: Get tmp file path
	'create WshShell Object
	Set objWshShell = CreateObject("WScript.Shell")
	If Err.number <> 0 Or objWshShell Is Nothing Then
		' event
		ShortMsg = "Error while creating Windows Script Host Shell object"
		DetailMsg = ShortMsg & vbCrlf & "Error: " &  Err.Description
		MyCreateEvent errSev, ShortMsg, resmsg, DetailMsg
		Set objWshShell = Nothing
		Exit Sub
	End If
	
	AMInstallPath = objWshShell.RegRead (AM_INSTALL_PATH)
	If Err.number <> 0 Or AMInstallPath = "" Then
		' event
		ShortMsg = "Error while getting AppManager install path" 
		DetailMsg = ShortMsg & vbCrlf & vbCrlf &  "Error: " & _
					"RegRead method failed" & vbcrlf & Err.Description
		MyCreateEvent  errSev, ShortMsg, resmsg, DetailMsg
		Set objWshShell = Nothing
		Exit Sub	
	End If
	'######################################################################################
	sJobID		= NQEXT.GetJobID ()		'get job id  
	HostName	= NQEXT.GetMachName()	'get host name
	
	'ex: C:\Program Files (x86)\NetIQ\temp\NetIQ_Debug\VM89N010\PIC_MAP_219_1.tmp
	tempFile =  AMInstallPath & BACK_SLASH & NETIQ_DEBUG & BACK_SLASH & HostName & BACK_SLASH & "PIC_MAP_" & sJobID & "_" & CStr(NQEXT.IterationCount()) & ".tmp"	
	
	'ex: cmd /c dir/b/on "C:\tmp\*MAP_*.txt" > "C:\Program Files (x86)\NetIQ\temp\NetIQ_Debug\VM89N010\PIC_MAP_221_1.tmp"
	qcmd =	"dir/b/on " & """" & PRM_FilePath & "\" & PRM_FileName & """" & " > " & """" & tempFile & """"
	Set objWshShell = Nothing

	'#######################################################################################
	'N: Run Command
	'#######################################################################################

	If RunCommand(qcmd, strErrorMessage) Then
    	'splite file list
		Set fso  = CreateObject("Scripting.FileSystemObject")
		Set file = fso.GetFile(tempFile)
		If file.size > 0 Then
			Set file = fso.OpenTextFile(tempFile, 1)
			fileList = Split(file.ReadAll,vbCrlf)	'Get file list
			file.Close  
			'Deletes the tmp output file  
			fso.DeleteFile(tempFile) 	
			hasData = True		
		Else
			'Deletes the tmp output file  
			fso.DeleteFile(tempFile) 
			hasData = False		   
		End If
    Else
    	MyCreateEvent  errSev, "Create MAP file list failure", resmsg, "Error Message: " & vbCrlf & strErrorMessage   
		Exit Sub    	               
    End If
   	'#######################################################################################
	detailmsg = ""
	'#######################################################################################	
	'To read file and create event
	'#######################################################################################
	If 	hasData = True Then
		For intCount = LBound(fileList) To UBound(fileList) - 1
	   		'MyCreateEvent  errSev, "fileList(" & cstr(intCount) & ")", resmsg, "file name: " & fileList(intCount)
	   		
	   		'N: read a MAP log
	   		If uReadFile(fileList(intCount), uData) Then
	   			If uData <> "" And instr(uData,"|") Then
	   				'For data
	   				uData = Mid(uData,1,Len(uData)-1)
	   				detailmsg = detailmsg & "MAP file: " & fileList(intCount) & vbCrlf & uData 
	   				
	   				CMSformat = Split(uData,"|")
	   				'CMSformat(0) = CMSEID	'neo: modify to EID. 20171214
	   				'CMSformat(1) = CMSHID	'neo: modify to HID. 20171214
	   				'CMSformat(2) = Datetime
	   				'CMSformat(3) = Message
	   				MyCreateEvent  Severity,	"CMSEID: "		& CMSformat(0) & _ 
	   											" CMSHID: "		& CMSformat(1) & _ 
	   											" Datetime: "	& CMSformat(2) & _ 
	   											" Message: "	& CMSformat(3), resmsg, uData
	   			End If
	   		End If 
	   		detailmsg = detailmsg + vbCrlf
	   		
	   		'MAP log backup
	   		If (en_bak = "y") Then
	   			If Len(bak_folder) > 0 Then
	   				'check folder exist.
	   				Dim nnFDR
	   				If (aCreateFolder(bak_folder, nnFDR)) Then
						fso.CopyFile PRM_FilePath & "\" & fileList(intCount), nnFDR & "\" & fileList(intCount) & ".bk", True
					End If
	   			Else
	   				MyCreateEvent  errSev, "Not specific backup folder.", resmsg, "Not specific backup folder, please check job setting."	
	   			End If
	   		End If
	   		
	   		'delete source log
	   		If (en_del = "y") Then
	   			fso.DeleteFile(PRM_FilePath & "\" & fileList(intCount))
	   		End If
		Next
	End If
	'#######################################################################################

	'#######################################################################################	
	'### Do data
 	If DO_DATA = "y" Then	
 		If hasData = True Then
	 		dfilepath = AMInstallPath & BACK_SLASH & NETIQ_DEBUG & BACK_SLASH & HostName & BACK_SLASH & "MAP_Data_" & sJobID & ".out" 			
	    	WriteFile dfilepath, detailmsg
	   		NQEXT.CreateData 1, "PIC_MAP_Log" & UNITNUMBER, "", "", UBound(fileList), dfilepath, 1, "", -1, -1.0, -1.0, 1    	
    	Else
    		NQEXT.CreateData 1, "PIC_MAP_Log" & UNITNUMBER, "", "", 0, "", 0, "", -1, -1.0, -1.0, 0
    	End If
    	'MyCreateEvent  17, "dfilepath", resmsg, "dfilepath: " & dfilepath & vbCrlf & detailmsg
	End If
	'#######################################################################################
				
	
	Set objWshShell = Nothing
	Set fso = Nothing
	Set file = Nothing	
End Sub
]]>
</Script>
</ScriptDef>

