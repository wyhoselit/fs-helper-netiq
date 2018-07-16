<PROLOGUE>
<![CDATA[

]]>
</PROLOGUE>


<KSID>
  <Type>Regular</Type>
  <Name>Async_NTEventLog</Name>
  <Desc>Monitors the Windows Event Log for entries as they occur. Setting File Format: Logs|Types|Events|Category|Computer|Sources|User|Description|Keywords|CaseSensitive(y/n)</Desc>
  <Version>
    <AppManID>9.18.716.105</AppManID>
    <KSVerID>1.1</KSVerID>
  </Version>
  <NeedPWD>0</NeedPWD>
  <AdminOnly>0</AdminOnly>
  <UnixOnly>0</UnixOnly>
  <DataSrcID>0</DataSrcID>
  <Platform>-1</Platform>
  <OptionExplicit>1</OptionExplicit>
</KSID>

<ObjType fullpath="0" dropfolderlist="0" styleversion="3">
  <Type name="NT_MachineFolder"></Type>
  <Type name="NT_WindowsOS"></Type>
</ObjType>

<Schedule>
  <Default type="async" runmode="sched"></Default>
  <Allowed></Allowed>
</Schedule>

<DataSrc></DataSrc>

<Parameter>
  <Desc>Monitors the specified Windows event logs for matching entries as they occur.  You can specify filter criteria to match only on particular log entries and set event severity levels for each event type. The parameters, "Filter success audit events?" and "Filter failure audit events?", are event types relevant only to agent computers running Windows Server 2003 or prior operating systems. Filtering on the "Keywords" field is only applicable to agent computers running Windows Server 2008 and later.</Desc>
  <Param name="FDR_GENERAL">
    <Desc>General Settings</Desc>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="FDR_NOTIFICATIONS">
    <Desc>Job Failure Notification</Desc>
    <ReqInput>0</ReqInput>
    <Parent>FDR_GENERAL</Parent>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_SEVERR">
    <Desc>Event severity when job fails</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>5</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FDR_NOTIFICATIONS</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="FDR_MONITOR">
    <Desc>Event Log Monitoring</Desc>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="Event_Filter_File">
    <Desc>Full path to file with Filter Setting(C:\EventFilter.txt) format: Logs|Types|Events|Category|Computer|Sources|User|Description|Keywords|CaseSensitive(y/n)</Desc>
    <Delim></Delim>
    <Type>String</Type>
    <Size>9000</Size>
    <Range></Range>
    <Unit></Unit>
    <Value></Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_FILE_SELECT()</I_Type>
    <Parent>FDR_MONITOR</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="RPM_Delim">
    <Desc>Filter Seperate With</Desc>
    <Delim></Delim>
    <Type>String</Type>
    <Size>1</Size>
    <Range></Range>
    <Unit></Unit>
    <Value>|</Value>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent>FDR_MONITOR</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="Logs">
    <Desc>Event logs to filter (comma-separated) ex: Application,Security</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>1024</Size>
    <Range></Range>
    <Unit></Unit>
    <Value></Value>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent>FDR_MONITOR</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="IgnoreMaintModeMatches">
    <Desc>Ignore event log matches occurring during agent maintenance mode?</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Unit></Unit>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_MONITOR</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="FDR_EVENTFILTERS">
    <Desc>Filters</Desc>
    <Delim></Delim>
    <Range></Range>
    <Unit></Unit>
    <Value></Value>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent>FDR_MONITOR</Parent>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="CaseSensitive">
    <Desc>Use case-sensitivity for specified filter strings?</Desc>
    <Delim></Delim>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Unit></Unit>
    <Value>n</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_EVENTFILTERS</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="FDR_EVENTTYPES">
    <Desc>Event Types</Desc>
    <Delim></Delim>
    <Range></Range>
    <Unit></Unit>
    <Value></Value>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent>FDR_EVENTFILTERS</Parent>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="TypeCritical">
    <Desc>Filter critical events?</Desc>
    <Delim></Delim>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Unit></Unit>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_EVENTTYPES</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="TypeError">
    <Desc>Filter error events?</Desc>
    <Delim></Delim>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Unit></Unit>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_EVENTTYPES</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="TypeWarning">
    <Desc>Filter warning events?</Desc>
    <Delim></Delim>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Unit></Unit>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_EVENTTYPES</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="TypeInformation">
    <Desc>Filter information events?</Desc>
    <Delim></Delim>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Unit></Unit>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_EVENTTYPES</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="TypeSuccessAudit">
    <Desc>Filter success audit events?</Desc>
    <Delim></Delim>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Unit></Unit>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_EVENTTYPES</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="TypeFailureAudit">
    <Desc>Filter failure audit events?</Desc>
    <Delim></Delim>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Unit></Unit>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_EVENTTYPES</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="Sources">
    <Desc>Event source filter</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>512</Size>
    <Range></Range>
    <Unit></Unit>
    <Value></Value>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent>FDR_EVENTFILTERS</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="Category">
    <Desc>Event category filter</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>512</Size>
    <Range></Range>
    <Unit></Unit>
    <Value></Value>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent>FDR_EVENTFILTERS</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="Events">
    <Desc>Event ID filter</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>512</Size>
    <Range></Range>
    <Unit></Unit>
    <Value></Value>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent>FDR_EVENTFILTERS</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="User">
    <Desc>Event user filter</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>512</Size>
    <Range></Range>
    <Unit></Unit>
    <Value></Value>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent>FDR_EVENTFILTERS</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="Computer">
    <Desc>Event computer filter</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>512</Size>
    <Range></Range>
    <Unit></Unit>
    <Value></Value>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent>FDR_EVENTFILTERS</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="Keywords">
    <Desc>Event keywords filter</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>1024</Size>
    <Range></Range>
    <Unit></Unit>
    <Value></Value>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent>FDR_EVENTFILTERS</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="Description">
    <Desc>Event description filter</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>4096</Size>
    <Range></Range>
    <Unit></Unit>
    <Value></Value>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent>FDR_EVENTFILTERS</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="FDR_EVENTS">
    <Desc>Event Notification</Desc>
    <Delim></Delim>
    <Range></Range>
    <Unit></Unit>
    <Value></Value>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent></Parent>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="DO_EVENT">
    <Desc>Raise event if log entries matching criteria are found?</Desc>
    <Delim></Delim>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Unit></Unit>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_EVENTS</Parent>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="cintTraceLevel">
    <Desc>Tracing Level: Set to 1 for global ks tracing to the mctrace.log, 2 for Event and mctrace.log</Desc>
    <Delim></Delim>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>2</Max>
    <Value>0</Value>
    <Unit></Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FDR_EVENTS</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="SEVERITY_CRITICAL">
    <Desc>Severity for critical events</Desc>
    <Delim></Delim>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>5</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>DO_EVENT</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="SEVERITY_ERROR">
    <Desc>Severity for error events</Desc>
    <Delim></Delim>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>10</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>DO_EVENT</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="SEVERITY_WARNING">
    <Desc>Severity for warning events</Desc>
    <Delim></Delim>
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
    <OldParameter></OldParameter>
  </Param>
  <Param name="SEVERITY_INFORMATION">
    <Desc>Severity for information events</Desc>
    <Delim></Delim>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>25</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>DO_EVENT</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="SEVERITY_AUDIT_SUCCESS">
    <Desc>Severity for success audit events</Desc>
    <Delim></Delim>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>10</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>DO_EVENT</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="SEVERITY_AUDIT_FAILURE">
    <Desc>Severity for failure audit events</Desc>
    <Delim></Delim>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>5</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>DO_EVENT</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="FDR_DATA">
    <Desc>Data Collection</Desc>
    <Delim></Delim>
    <Range></Range>
    <Unit></Unit>
    <Value></Value>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent></Parent>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="DO_DATA">
    <Desc>Collect data for log entries that match criteria?</Desc>
    <Delim></Delim>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Unit></Unit>
    <Value>n</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_DATA</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="AKPID">
    <Desc>Action taken</Desc>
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
'### Please do not remove the following comments.
'### Version string added by setQMLVersion.exe during build process.
'### Copyright (c) 2017 NetIQ Corporation. All rights reserved.
'### VERSION: 9.18.716.105
'### Edit by slowhand


' Script constants
'Const cintTraceLevel = 1         ' Set to 1 for global ks tracing to the mctrace.log
const cstrMOVerInterfaceChange = "8.1.50.0"
Const NQ_INSTALL_PATH_32 = "HKEY_LOCAL_MACHINE\SOFTWARE\NetIQ\InstallPath"
Const NQ_INSTALL_PATH_64 = "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\NetIQ\InstallPath"


' Script global variables
Private gstrResourceName
Private glngJobID
Private gstrMaintenanceIniFile
Private gobjNtEvents
Private gstrAsyncMOVersion
Private gbLegacyAsyncVer


' File I/O Constants
Const ForReading = 1
Const ForWriting = 2
Const ForAppending = 8

Private settingList
Private eventMsgShort


Private strEventMsg
Private strDetailMsg
Private strErrorMessage
      


' Turn on QTrace debugging on KS level
Sub NQTrace(strMessage)
  If cintTraceLevel > 0 Then
      'If Len(strMessage) < 150 Then
      '        NQExt.QTrace "PICRD_Async_NTEventLog - " & strMessage & "                                          "
      'Else
              NQExt.QTrace "PICRD_Async_NTEventLog - " & strMessage 
              '& "                 "
      'End If
      
     If cintTraceLevel > 1 Then 
		eventMsgShort = "FSRD: "& strMessage
		NQExt.CreateEvent 40, eventMsgShort, AKPID, gstrResourceName, 0.0, eventMsgShort & vbCrlf & "--------" & vbCrlf & settingList, "", 0, 0
	 End If
	
	
  End If
End Sub



' ENG204036/ENG229120: Async_EventLog KS doesn't respect maintenance mode from ini file
Function nqGetPrivateProfileString(Section, Item, Inifile, DefaultValue)

      Dim FileLine
      Dim File
      Dim FileSystemObject
      Dim startPoint

      NQTrace "nqGetPrivateProfileString: Enter"
      
      nqGetPrivateProfileString = ""
      Set FileSystemObject = CreateObject("Scripting.FileSystemObject")
      If (Err.Number <> 0) Then
              nqGetPrivateProfileString = DefaultValue
              Exit Function
      End If
      If FileSystemObject.FileExists( Inifile ) Then
              Set File = FileSystemObject.OpenTextFile( Inifile, 1, False)
              Do While File.AtEndOfStream = False
                      FileLine = File.ReadLine
                      NQTrace "nqGetPrivateProfileString: Line from maintenancemode.ini = " & Chr(34) & FileLine & Chr(34)
                      
                      If FileLine = "[" & Section & "]" Then
                              FileLine = File.ReadLine
                              Do While Left( FileLine, 1) <> "["
                                      If InStr( FileLine, Item) > 0 Then
                                              startPoint = InStr( FileLine, "=" )
                                              If startPoint > 0 Then
                                                      nqGetPrivateProfileString = trim(mid(FileLine, startPoint+1))
                                                      Exit Do
                                              End If
                                      End If
                                      
                                      If File.AtEndOfStream Then 
                                              Exit Do
                                      End If
                                      FileLine = File.ReadLine
                              Loop
                              Exit Do
                      End If
              Loop
              File.Close
              Set File = Nothing
      End If
      Set FileSystemObject = Nothing
      If nqGetPrivateProfileString = "" Then
              NQTrace "nqGetPrivateProfileString: Maintenance end time not found in .ini file, so using default"
              nqGetPrivateProfileString = DefaultValue
      End If

      NQTrace "nqGetPrivateProfileString: Exit"
End Function



Function CompVal(Str1, Str2)
      Dim item1, item2 
      Dim nCount1, nCount2
      Dim i
      
      nCount1 = NQExt.ItemCount(Str1, ".")
      nCount2 = NQExt.ItemCount(Str2, ".")
      
      CompVal = 0

      i = 1
      While (i <= nCount1 Or i <= nCount2)
              If (i > nCount1) Then
                      item1 = "0"
              Else
                      item1 = NQExt.Item(Str1,i,".")
              End If
              If (i > nCount2) Then
                      item2 = "0"
              Else
                      item2 = NQExt.Item(Str2,i,".")
              End If
              If CLng(item1) > CLng(item2) Then
                      CompVal = 1
                      item1 = ""
                      item2 = ""      
                      Exit Function
              Elseif clng(item1) < clng(item2) Then                   
                      CompVal = 2
                      item1 = ""
                      item2 = ""      
                      Exit Function
              End If
              i = i+1
      Wend

End Function


Function PadString (s, n)
      PadString = s & Space(n - Len(s))
End Function


Function MapSeverity (sEventType)

      If sEventType = "CRITICAL" Then
              MapSeverity = SEVERITY_CRITICAL
      End If

      If sEventType = "ERROR" Then
              MapSeverity = SEVERITY_ERROR
      End If

      If sEventType = "WARNING" Then
              MapSeverity = SEVERITY_WARNING
      End If

      If sEventType = "INFORMATION" Then
              MapSeverity = SEVERITY_INFORMATION
      End If

      If sEventType = "AUDIT_SUCCESS" Then
              MapSeverity = SEVERITY_AUDIT_SUCCESS
      End If

      If sEventType = "AUDIT_FAILURE" Then
              MapSeverity = SEVERITY_AUDIT_FAILURE
      End If

End Function



Function GetNQInstallPath()

      Dim objWSH
      Dim eventMsgShort, eventMsgDetail
      Dim amInstPath

      NQTrace "GetNQInstallPath: Enter"

      amInstPath = ""
      GetNQInstallPath = amInstPath

      ' Load WSH for registry read
      On Error Resume Next 'OK
      Set objWSH = CreateObject("WScript.Shell")
      If Err.Number <> 0 Or objWSH Is Nothing Then
              eventMsgShort = "Error while creating Windows Script Host Shell object"
              eventMsgDetail = eventMsgShort & vbCrlf & "Error: " &  Err.Description
              NQExt.CreateEvent PRM_SEVERR, eventMsgShort, AKPID, gstrResourceName, 0.0, eventMsgDetail, "", 0, 0 
              Set objWSH = Nothing
              On Error GoTo 0
              Exit Function
      End If

      ' Get the NetIQ install location of AppManager on 32-bit Windows
      amInstPath = objWSH.RegRead(NQ_INSTALL_PATH_32)
      If Err.number <> 0 Or amInstPath = "" Then
              ' Try location on 64-bit Windows
              NQTrace "GetNQInstallPath: Unable to get InstallPath reg value in 32-bit reg location/trying location for a 64-bit computer - Err.Desc = " & Err.Description
              amInstPath = objWSH.RegRead(NQ_INSTALL_PATH_64)
              If Err.number <> 0 Or amInstPath = "" Then
                      NQTrace "GetNQInstallPath: Unable to get NetIQ InstallPath reg value on 64-bit Windows - Err.Desc = " & Err.Description
                      eventMsgShort = "Error - unable to retrieve AppManager installation path"
                      eventMsgDetail = eventMsgShort & vbCrlf & vbCrlf &  "Error: RegRead method failed to retrieve InstallPath value." & vbcrlf & Err.Description
                      NQExt.CreateEvent PRM_SEVERR, eventMsgShort, AKPID, gstrResourceName, 0.0, eventMsgDetail, "", 0, 0
                      Set objWSH = Nothing
                      On Error GoTo 0
                      Exit Function
              End If
      End If

      On Error GoTo 0

      GetNQInstallPath = amInstPath
      Set objWSH = Nothing
      NQTrace "GetNQInstallPath: Exit and returning path " & Chr(34) & amInstPath & Chr(34)

End Function


'###############################################
'# NAME: AddFormSetting
'#
'# DESCRIPTION:
'#
'# RETURN VALUE:
'###############################################
Function AddFormSetting()
	Dim sFormSetting
	Dim strTypesToMonitor

     
	sFormSetting = ""
	If Len(Logs) > 0 Then 
		sFormSetting = Logs
	Else
		Exit Function	' no Logs.	
	End If
	
      ' Set the filters to be used based on the job configuration
      strTypesToMonitor = ""
      If TypeCritical <> "n" Then
              strTypesToMonitor = strTypesToMonitor & "CRITICAL,"
      End If
      If TypeError <> "n" Then
              strTypesToMonitor = strTypesToMonitor & "ERROR,"
      End If
      If TypeInformation <> "n" Then
              strTypesToMonitor = strTypesToMonitor & "INFORMATION,"
      End If
      If TypeWarning <> "n" Then
              strTypesToMonitor = strTypesToMonitor & "WARNING,"
      End If
      If TypeSuccessAudit <> "n" Then
              strTypesToMonitor = strTypesToMonitor & "AUDIT_SUCCESS,"
      End If
      If TypeFailureAudit <> "n" Then
              strTypesToMonitor = strTypesToMonitor & "AUDIT_FAILURE,"
      End If

      If strTypesToMonitor <> "" Then
	      sFormSetting = sFormSetting & RPM_Delim & strTypesToMonitor
	  Else
	      sFormSetting = sFormSetting & RPM_Delim
      End If

      If Events <> "" Then
	      sFormSetting = sFormSetting & RPM_Delim & Events
	  Else
	      sFormSetting = sFormSetting & RPM_Delim
      End If
      If Category <> "" Then
	      sFormSetting = sFormSetting & RPM_Delim & Category
	  Else
	      sFormSetting = sFormSetting & RPM_Delim
      End If
      If Computer <> "" Then
	      sFormSetting = sFormSetting & RPM_Delim & Computer
	  Else
	      sFormSetting = sFormSetting & RPM_Delim
      End If
      If Sources <> "" Then
	      sFormSetting = sFormSetting & RPM_Delim & Sources
	  Else
	      sFormSetting = sFormSetting & RPM_Delim
      End If
      If User <> "" Then	
      		sFormSetting = sFormSetting & RPM_Delim & User
	  Else
	      sFormSetting = sFormSetting & RPM_Delim
      End If

      If Description <> "" Then
	      sFormSetting = sFormSetting & RPM_Delim & Description
	  Else
	      sFormSetting = sFormSetting & RPM_Delim
      End If
		
	      
      ' New filter type in WinOS 8.1
     ' If gbLegacyAsyncVer = False Then
              If Keywords <> "" Then
			      sFormSetting = sFormSetting & RPM_Delim & Keywords
			  Else
			      sFormSetting = sFormSetting & RPM_Delim
              End If
      'End If
          
	  sFormSetting = sFormSetting & RPM_Delim & CaseSensitive
	If sFormSetting <> "" Then
    	AddSettingToList(sFormSetting)
    	NQTrace "AddFormSetting: Add sFormSetting "
	End If
              
End Function



'###############################################
'# NAME: SettingFromFile
'#
'# DESCRIPTION:
'#
'# RETURN VALUE:
'###############################################
Sub SettingFromFile()
  NQTrace "SettingFromFile: read setting file: " & Event_Filter_File
  'wscript.echo "SettingFromFile"
    'On Error Resume Next
    
    	If (Len(Event_Filter_File) = 0 ) Then Exit Sub
    	
      Dim oFS, oText, sLine, bContinue,RET_ERROR,gRetVal,gErrorMsg,eventMsgShort,gstrResourceName
      bContinue = True
      Set oFS = CreateObject("Scripting.FileSystemObject")
      If (Err.Number <> 0) Then
          bContinue = False
          gRetVal = RET_ERROR
          gErrorMsg = "Error: CreateObject Scripting.FileSystemObject. ErrNo="& Err.Number & vbCrLf & Err.Description
          NQTrace "SettingFromFile: oFS " & gErrorMsg
       	  'eventMsgShort = "SettingFromFile: Error in oFS"
          'NQExt.CreateEvent PRM_SEVERR, eventMsgShort, AKPID, gstrResourceName, 0.0, gErrorMsg, "", 0, 0
                  
                      
          'wscript.echo "SettingFromFile : " & gErrorMsg
      End If
      If (bContinue = True) Then
          bContinue = oFS.FileExists(Event_Filter_File)
          If (Err.Number <> 0 Or bContinue = False) Then
              bContinue = False
              gRetVal = RET_ERROR
              gErrorMsg = "The file that you specified ( " & Event_Filter_File & " ) does not exist or does not have proper access permissions."
              NQTrace "SettingFromFile: FileExists:" & gErrorMsg
	              'wscript.echo "SettingFromFile : " & gErrorMsg
	       	  'eventMsgShort = "SettingFromFile: Error in FileExists"
	          'NQExt.CreateEvent PRM_SEVERR, eventMsgShort, AKPID, gstrResourceName, 0.0, gErrorMsg, "", 0, 0
          End If
          'wscript.echo "SettingFromFile : FileExists "
      End If
      If (bContinue = True) Then
        'wscript.echo "SettingFromFile : OpenTextFile"
          Set oText = oFS.OpenTextFile(Event_Filter_File, ForReading)
          If ((Err.Number <> 0) Or (oText Is Nothing)) Then
              bContinue = False
              gRetVal = RET_ERROR
              gErrorMsg = "Error: Could not open file (" & Event_Filter_File & "). ErrNo=" & Err.Number & vbCrLf & Err.Description
              NQTrace "SettingFromFile : OpenTextFile: " & gErrorMsg
              'wscript.echo "SettingFromFile : OpenTextFile" & gErrorMsg
       	  'eventMsgShort = "SettingFromFile: Error in OpenTextFile"
          'NQExt.CreateEvent PRM_SEVERR, eventMsgShort, AKPID, gstrResourceName, 0.0, gErrorMsg, "", 0, 0
          End If
      End If

      If (bContinue = True) Then
          While oText.AtEndOfStream = False
              sLine = oText.ReadLine
              If sLine <> "" Then
                AddSettingToList sLine
                'wscript.echo "SettingFromFile : settingList" & settingList
              End If
          Wend
          oText.Close
          Set oText = Nothing
      End If
      Set oFS = Nothing
      Err.Clear
      'wscript.echo "SettingFromFile : end " & settingList
End Sub 'SettingFromFile

'###############################################
'# NAME: AddSettingToList
'#
'# DESCRIPTION:
'#
'# RETURN VALUE:
'###############################################
Sub AddSettingToList(currentSetting)
    'On Error Resume Next
    'wscript.echo "AddSettingToList: Start"
      
    currentSetting = trim(currentSetting)
    'eventMsgShort = "AddSettingToList: add- " & currentSetting
    'NQExt.CreateEvent 40, eventMsgShort, AKPID, gstrResourceName, 0.0, eventMsgShort, "", 0, 0
	 
	 
    'wscript.echo "AddSettingToList: " & currentSetting
    If Instr( 1, currentSetting, "#") = 1 or len(currentSetting) = 0 then
      'wscript.echo "AddSettingToList: ignore => " & currentSetting
      Exit sub
    End If
    'wscript.echo "AddSettingToList: Match line"
    settingList = settingList & currentSetting & vbCrLf
    NQTrace "AddSettingToList: currentSetting " & currentSetting
    
    'wscript.echo "AddSettingToList: settingList " & settingList
    
    'eventMsgShort = "AddSettingToList: " & currentSetting
    'NQExt.CreateEvent 40, eventMsgShort, AKPID, gstrResourceName, 0.0, eventMsgShort, "", 0, 0
	              
	              
  Err.Clear
End Sub 'AddSettingToList




Function GetgobjNtEvents(ByRef gobjNtEvents, ByRef thisKey, configString)

      ' Defined for legacy Async MO functionality
      Dim sError
      Dim lError
      Dim lCount
      Dim hEvent
      
      GetgobjNtEvents = True
      
	If(Len(configString) = 0 ) Then 
		GetgobjNtEvents = False
		Exit Function
	End If

	NQTrace "GetgobjNtEvents: " & configString
	' NQExt.CreateEvent 40, eventMsgShort, AKPID, gstrResourceName, 0.0, eventMsgShort & vbCrlf & "--------" & vbCrlf & settingList, "", 0, 0
	              
	              
	Dim configArray
  	Dim numConfig
	Dim thisLogs,thisType, thisEvents,thisCategory,thisComputer,thisSources,thisUser,thisDescription,thisKeywords,thisCaseSensitive
   
    
	configArray = Split(configString, RPM_Delim)
    numConfig = UBound(configArray)

	
	thisLogs = ""
	If numConfig >= 0 Then
	  thisLogs = configArray(0)
	  If(len(thisLogs) <=0) Then
	 	 GetgobjNtEvents = False
	 	 
	 	 	eventMsgShort = "GetgobjNtEvents: no Log Setting, Config Error:  " & configString
	 		NQExt.CreateEvent PRM_SEVERR, eventMsgShort, AKPID, gstrResourceName, 0.0, eventMsgShort & vbCrlf & "--------" & vbCrlf & settingList, "", 0, 0
	  
		Exit Function
	  End If
	  NQTrace "GetgobjNtEvents: thisLogs=" & thisLogs
	End if
	thisType = ""
	If numConfig >= 1 Then
	  thisType = configArray(1)
	  NQTrace "GetgobjNtEvents: thisType=" & thisType
	End if
	thisEvents =""
	If numConfig >= 2 Then
	  thisEvents = configArray(2)
	  NQTrace "GetgobjNtEvents: thisEvents=" & thisEvents
	End if
	thisCategory =""
	If numConfig >= 3 Then
	  thisCategory = configArray(3)
	  NQTrace "GetgobjNtEvents: thisCategory=" & thisCategory
	End if
	thisComputer=""
	If numConfig >= 4 Then
	  thisComputer = configArray(4)
	  NQTrace "GetgobjNtEvents: thisComputer=" & thisComputer
	End if
	thisSources =""
	If numConfig >= 5 Then
	  thisSources = configArray(5)
	  NQTrace "GetgobjNtEvents: thisSources=" & thisSources
	End if
	thisUser =""
	If numConfig >= 6 Then
	  thisUser = configArray(6)
	  NQTrace "GetgobjNtEvents: thisUser=" & thisUser
	End if
	thisDescription =""
	If numConfig >= 7 Then
	  thisDescription = configArray(7)
	  NQTrace "GetgobjNtEvents: thisDescription=" & thisDescription
	End if
	thisKeywords =""
	If numConfig >= 8 Then
	  thisKeywords = configArray(8)
	  NQTrace "GetgobjNtEvents: thisKeywords=" & thisKeywords
	End if
	thisCaseSensitive = CaseSensitive
	If numConfig >= 9 Then
	  thisCaseSensitive = configArray(9)
	  NQTrace"GetgobjNtEvents: thisCaseSensitive=" & thisCaseSensitive
	End if
	
	NQTrace "GetgobjNtEvents: " & configString & ": Setting filters For events In legacy async MO"
	If thisType <> "" Then
	      lError = gobjNtEvents.SetFilter("TYPES", thisType, sError)
	End If
	
	If thisEvents <> "" Then
	      lError = gobjNtEvents.SetFilter("EVENTIDS", thisEvents, sError)
	End If
	If thisCategory <> "" Then
	      lError = gobjNtEvents.SetFilter("CATEGORIES", thisCategory, sError)
	End If
	If thisComputer <> "" Then
	      lError = gobjNtEvents.SetFilter("COMPUTERS", thisComputer, sError)
	End If
	If thisSources <> "" Then
	      lError = gobjNtEvents.SetFilter("SOURCES", thisSources, sError)
	End If
	If thisUser <> "" Then
	      lError = gobjNtEvents.SetFilter("USERS", thisUser, sError)
	End If
	
	If thisDescription <> "" Then
	      lError = gobjNtEvents.SetFilter("MESSAGE", thisDescription, sError)
	End If
	
	If thisCaseSensitive = "n" Then
	      lError = gobjNtEvents.SetFilter("CASE SENSITIVE", "FALSE", sError)
	Else
	      lError = gobjNtEvents.SetFilter("CASE SENSITIVE", "TRUE", sError)
	End If
	
	' New filter type in WinOS 8.1
	If gbLegacyAsyncVer = False Then
	      If thisKeywords <> "" Then
	              lError = gobjNtEvents.SetFilter("KEYWORDS", thisKeywords, sError)
	      End If
	End If
		
	' Always call SetFilter for the LOGS parameter - if empty, it will
	' allow monitoring all logs, but the logs monitored will only be those
	' that can be queried via the registry as the number of custom event logs is immense, 
	' causing performance issues
	lError = gobjNtEvents.SetFilter("LOGS", thisLogs, sError)
	strEventMsg = "Error occurred setting one or more event filters for " & configString
	If (CStr(sError) <> "") Then
		
	    NQExt.CreateEvent PRM_SEVERR, strEventMsg, AKPID, gstrResourceName, 0.0, CStr(sError), "NetIQ AppManager : ASYNC", 0, 0 
		GetgobjNtEvents = False
	End If
	
	thisKey = gobjNtEvents.GetEvent()
	
	NQTrace "GetgobjNtEvents: thisKey= "& thisKey & ":" & configString 

	 'eventMsgShort = "GetgobjNtEvents: " & configString & " Setting gobjNtEvents"
	 'NQExt.CreateEvent 40, eventMsgShort, AKPID, gstrResourceName, 0.0, eventMsgShort & vbCrlf & "--------" & vbCrlf & settingList, "", 0, 0
	              
	       
End Function




Function StartAsyncMonitor()

      ' Defined for legacy Async MO functionality
      Dim sError
      Dim lError
      Dim lCount
      Dim hEvent

      ' Defined for function scope regardless of MO used
      Dim objNtEvent
      Dim EvtMatchSource
      Dim legend
      Dim strTypesToMonitor
      Dim WasMaintMode 
      Dim LastMaintenanceEndTime
      Dim LastMaintenanceEndTimeFields
      Dim CreationTimeStringSplit
      Dim SecDiff
      Dim MaintenanceDate
      Dim MaintenanceTime
      Dim FormattedLastMaintenanceTime
      Dim EventDate
      Dim EventTime
      Dim FormattedEventCreationTime
      Dim strEventMsg
      Dim strDetailMsg
      Dim strErrorMessage
      Dim lngRetCode
      Dim j
      Dim varEmptyVariant

      NQTrace "StartAsyncMonitor: Enter"
      StartAsyncMonitor = True
      lngRetCode = 0
      WasMaintMode = 0
      varEmptyVariant = Empty


      ' Load the NTEvents interface from the Async MO
      'On Error Resume Next
      NQTrace "StartAsyncMonitor: Loading legacy async MO qasynca4.dll"
      Set gobjNtEvents = CreateObject("NetIQAgent.NtEvents")
      If (Err.Number <> 0) Then
              NQExt.AbortScript "", "ERROR - Unable to load the Asynchronous managed object (qAsynca4.dll) installed by AppManager for Microsoft Windows."
              Exit Function
      End If
      On Error GoTo 0

	
	
	'Add Form Setting
	AddFormSetting
	'GetAllSetting
	SettingFromFile
	Dim numSetting, allConfig,thisConfig
	
	allConfig = Split(settingList, vbCrlf)
	
	numSetting = UBound(allConfig)
	If numSetting < 1 Then
	
		eventMsgShort =   "Main: No Setting found:" & numSetting  
		NQExt.CreateEvent PRM_SEVERR, eventMsgShort, AKPID, gstrResourceName, 0.0, eventMsgShort & vbCrlf & settingList, "", 0, 0
		StartAsyncMonitor = False
        Exit Function
	End If

      Dim gobjNtEventsList, thisKey, i, configList
      Set gobjNtEventsList = CreateObject("System.Collections.SortedList") 
   	  Set configList = CreateObject("System.Collections.SortedList") 
   
      ' ENG204036 - Async_EventLog KS doesn't respect maintenance mode (MaintenanceModeInfo.ini is file which
      '   is created by agent with MaintEndTime after maintenanace mode is over (ENG188707)
      gstrMaintenanceIniFile = GetNQInstallPath() & "\Temp" & "\MaintenanceModeInfo.ini"   


	For Each thisConfig In allConfig
		Set gobjNtEvents = CreateObject("NetIQAgent.NtEvents")
		If (Err.Number <> 0) Then
					
			NQTrace "StartAsyncMonitor:"& thisConfig &" ErrNo="& Err.Number & vbCrlf & Err.Description
			eventMsgShort = "StartAsyncMonitor: Err " & thisConfig & "hEvent = " & hEvent
			NQExt.CreateEvent PRM_SEVERR , eventMsgShort, AKPID, gstrResourceName, 0.0, eventMsgShort & "No="& Err.Number & vbCrlf & Err.Description & "--------" & vbCrlf & settingList, "", 0, 0
			StartAsyncMonitorFile = False
			Exit Function
		End If 'If (Err.Number <> 0) Then
		
		If( GetgobjNtEvents(gobjNtEvents, thisKey, thisConfig) ) Then 
			
			gobjNtEventsList.Add thisKey, gobjNtEvents
			configList.Add thisKey, thisConfig
			Set gobjNtEvents = Nothing
			
		End If
	Next
	Set gobjNtEvents = Nothing

'   NQTrace "StartAsyncMonitor: Calling GetEvent() in Async managed object"
'	  hEvent = gobjNtEvents.GetEvent()
      
 '     gobjNtEventsList.Add hEvent, gobjNtEvents
'      configList.Add hEvent, "Default Form"
'      Set gobjNtEvents = Nothing
      
'      Set gobjNtEvents = CreateObject("NetIQAgent.NtEvents")
'      If( GetgobjNtEvents(gobjNtEvents,thisKey, "Application") ) Then
      
'		gobjNtEventsList.Add thisKey, gobjNtEvents
'		configList.Add thisKey, "File Test"
'		Set gobjNtEvents = Nothing
'      End If
      
'      NQTrace "StartAsyncMonitor: GetEvent() has returned hEvent: " & hEvent & " from Async managed Object with wait event"

      While True
      
		For i = 0 To gobjNtEventsList.Count - 1
			hEvent = gobjNtEventsList.GetKey(i) 
			
			thisConfig = configList.Item(hEvent) 
			
              ' ENG204036/229120 - Async_EventLog KS does not respect maintenance mode
              ' WaitForObjectEx function is a callback function which is defined in qAxscpeng script engine wrapper
              ' which comes out when maintenance mode is revoked and return 2.
              NQTrace "StartAsyncMonitor: "& thisConfig &": Calling agent callback WaitForObjectEx(" & hEvent & ",0 )"
              lngRetCode = NQEXT.WaitForObjectEx(hEvent, 0)

              If lngRetCode = 1 Then
                      NQTrace "StartAsyncMonitor: "& thisConfig &": Agent callback returned exit code 1 - normal timeout occurred on wait event"
              ElseIf lngRetCode = 2 Then
                      NQTrace "StartAsyncMonitor: "& thisConfig &": Agent callback returned exit code 2 - agent is coming out of maintenance mode"
                      WasMaintMode = 1
              Else
                      NQTrace "StartAsyncMonitor: "& thisConfig &": Agent callback returned lngRetCode = " & CStr(lngRetCode)
                      If lngRetCode = 0 Then
                              ' Timeout on wait event in agent
                              NQTrace "StartAsyncMonitor: "& thisConfig &": Exiting and restarting iteration after receiving 0 (WAIT_TIMEOUT) return code from agent"
                              Exit Function
                      ElseIf lngRetCode = -1 Then
                              ' Job stop detected - return False so another loop does not begin
                              NQTrace "StartAsyncMonitor: "& thisConfig &": Exiting iteration after receiving -1 return code [job stopping]"
                              StartAsyncMonitor = False
                              Exit Function
                      ElseIf lngRetCode <> 2 Then   
                              NQTrace "StartAsyncMonitor: "& thisConfig &": Exiting iteration after receiving WaitForObject error: " & CStr(lngRetCode)
                              Exit Function
                      End If
              End If

              ' Get count of new events found since last check from KS
              lCount = gobjNtEventsList.GetByIndex(i).Count
              NQTrace "StartAsyncMonitor: "& thisConfig &": ----- There are " & CStr(lCount) & " new event matches. [WasMaintMode = " & CStr(WasMaintMode) & "] -----"

              ' ENG204036/229120 - Async_EventLog KS doesn't respect maintenance mode
              ' if earlier it was in maintenance mode then take the event log data which is 
              ' getting generated after maintenance mode and process it
              ''If ((WasMaintMode = 1) And (IgnoreMaintModeMatches = "y")) Then
              ''        NQTrace "StartAsyncMonitor: Agent just came out of maintenance, and user not looking at events during that time period, so skipping any new events found"
              ''        lCount = 0
              ''End If

              If (lCount >= 1) Then

                      ' At least one new event match
                      ' Get end of last maintenance period time so it can be compared to the time of events below
                      LastMaintenanceEndTime = nqGetPrivateProfileString("MaintenanceTime", "MaintEndTime", gstrMaintenanceIniFile, "None")
                      LastMaintenanceEndTime = CStr(LastMaintenanceEndTime)
                      NQTrace "StartAsyncMonitor: "& thisConfig &": LastMaintenanceEndTime = " & CStr(LastMaintenanceEndTime)

                      If (LastMaintenanceEndTime = "None") Then
                              NQTrace "StartAsyncMonitor: Maintenance mode end time was not detected, so no need to take into consideration"
                      Else
                              LastMaintenanceEndTimeFields  = Split(LastMaintenanceEndTime, ":")
                              MaintenanceDate = DateSerial(LastMaintenanceEndTimeFields(0), LastMaintenanceEndTimeFields(1), LastMaintenanceEndTimeFields(2))
                              MaintenanceTime = timeserial(LastMaintenanceEndTimeFields(3), LastMaintenanceEndTimeFields(4), LastMaintenanceEndTimeFields(5))
                              FormattedLastMaintenanceTime = MaintenanceDate + MaintenanceTime
                              NQTrace "StartAsyncMonitor: "& thisConfig &": FormattedLastMaintenanceEndTime = " & CStr(FormattedLastMaintenanceTime)
                      End If

                      For j = 1 To lCount

                              NQTrace "StartAsyncMonitor: "& thisConfig &":  "& thisConfig &": " & CStr(j)
                              Set objNtEvent = gobjNtEventsList.GetByIndex(i).Item(j)

                              ' If it is None then assume there was no maintenance mode in past
                              If ( (LastMaintenanceEndTime <> "None") And (IgnoreMaintModeMatches = "y") ) Then
                                  NQTrace "StartAsyncMonitor: "& thisConfig &": MaintenanceModeInfo.ini exists and user wishes to discard matching events created during maintenance"

                                  ' Parse this event's creation time into individual parts and get difference,
                                  ' in seconds, between event creation time and end of last maintenance time
                                  CreationTimeStringSplit  = Split(objNtEvent.CreationTimeString, ":") 
                                  EventDate = dateserial(CreationTimeStringSplit(0), CreationTimeStringSplit(1), CreationTimeStringSplit(2))
                                  EventTime= timeserial(CreationTimeStringSplit(3), CreationTimeStringSplit(4), CreationTimeStringSplit(5))
                                  FormattedEventCreationTime = EventDate + EventTime
                                  SecDiff = DateDiff("s", FormattedLastMaintenanceTime, FormattedEventCreationTime)

                                  ' Get the millisecond difference and add to tempval
                                  SecDiff = SecDiff +  ( (CInt( CreationTimeStringSplit(6) ) / 1000) - (CInt( LastMaintenanceEndTimeFields(6) ) / 1000) )
                                  
                              Else
                                  NQTrace "StartAsyncMonitor: "& thisConfig &": Maintenance mode has not recently ended, or the user wants to include all matching events, regardless of maintenance mode going on"
                                  SecDiff = 1
                              End If
                              
                              ' ENG204036 - Async_EventLog KS doesn't respect maintenance mode
                              ' If SecDiff is greater or equal than zero means event log has been created after maintenanace mode time
                              ' Then Display those event log information otherwise ignore it                           
                              If (SecDiff >= 0) Then
                                      NQTrace "StartAsyncMonitor: "& thisConfig &": This matching event [event id: " & CStr(objNtEvent.EventCode) & "] will have events/data created - occurred after maintenance if that was taken into account"
                                      If gbLegacyAsyncVer = False Then
                                              ' Use Keywords field in detail
                                              strDetailMsg = PadString("Log: ", 15)  & objNtEvent.Logfile & vbCrLf & _
                                                  PadString("Category: ", 15)  & objNtEvent.Category & vbCrLf & _
                                                  PadString("Computer: ", 15)  & objNtEvent.ComputerName & vbCrLf & _
                                                  PadString("User: ", 15)  & objNtEvent.UserName & vbCrLf & _
                                                  PadString("Event: ", 15)  & objNtEvent.EventCode & vbCrLf & _
                                                  PadString("Type: ", 15)  & objNtEvent.Type & vbCrLf & _
                                                  PadString("Source: ",15)  & objNtEvent.SourceName & vbCrLf & _
                                                  PadString("Keywords: ", 15)  & objNtEvent.Keywords & vbCrLf & _
                                                  PadString("CreationTime: ",15)  & FormatDateTime(objNtEvent.CreationTime,0) & vbCrLf & _
                                                  "Description: " & vbCrLf & vbCrLf & objNtEvent.Message
                                      Else
                                              ' Old Async MO - do not use Keywords field
                                              strDetailMsg = PadString("Log: ", 15)  & objNtEvent.Logfile & vbCrLf & _
                                                  PadString("Category: ", 15)  & objNtEvent.Category & vbCrLf & _
                                                  PadString("Computer: ", 15)  & objNtEvent.ComputerName & vbCrLf & _
                                                  PadString("User: ", 15)  & objNtEvent.UserName & vbCrLf & _
                                                  PadString("Event: ", 15)  & objNtEvent.EventCode & vbCrLf & _
                                                  PadString("Type: ", 15)  & objNtEvent.Type & vbCrLf & _
                                                  PadString("Source: ",15)  & objNtEvent.SourceName & vbCrLf & _
                                                  PadString("CreationTime: ",15)  & FormatDateTime(objNtEvent.CreationTime,0) & vbCrLf & _
                                                  "Description: " & vbCrLf & vbCrLf & objNtEvent.Message
                                      End If
									  strDetailMsg = strDetailMsg & vbCrlf & "config: " & thisConfig
									  
                                      EvtMatchSource = objNtEvent.SourceName & objNtEvent.EventCode
                                      legend = "Source Name: " & objNtEvent.SourceName & " - " & objNtEvent.EventCode
                                      If DO_DATA = "y"  Then
                                              NQEXT.DynaCollectData EvtMatchSource, legend, "", NT_MachineFolder, 1, strDetailMsg, 0
                                      End If

                                      strEventMsg = objNtEvent.SourceName & " - " & objNtEvent.EventCode
                                      If DO_EVENT = "y"  Then
                                              NQEXT.CreateEvent MapSeverity(objNtEvent.Type), strEventMsg, AKPID, _
                                                      gstrResourceName, 0.0, strDetailMsg, "NetIQ AppManager : ASYNC", 1002, 0
                                      End If

                              Else
                                      NQTrace "StartAsyncMonitor: "& thisConfig &": Skipping this event [event id: " & CStr(objNtEvent.EventCode) & "] from raising an event or datastream for it"
                              End If

                              Set objNtEvent = Nothing
                      Next
              Else
                      NQTrace "StartAsyncMonitor: "& thisConfig &": No new events to review"
              End If

              WasMaintMode = 0

              sError = varEmptyVariant
              NQTrace "StartAsyncMonitor: "& thisConfig &": Calling ResetEvent() to reset the wait event and clear event cache in MO"
              lError = gobjNtEventsList.GetByIndex(i).ResetEvent(sError)
              NQTrace "StartAsyncMonitor: "& thisConfig &": ResetEvent() returned sError = " & CStr(sError)
      
      	Next  'For i = 0 To gobjNtEventsList.Count - 1
      Wend ' While True

      'Set gobjNtEventsList.GetByIndex(i) = Nothing
      Set gobjNtEventsList = Nothing
      NQTrace "StartAsyncMonitor: Exit"

End Function




Sub Main()

      Dim bRestartIteration

      glngJobID = NQExt.GetJobID()

      NQTrace "Main: Enter for job ID = " & CStr(glngJobID)
      gstrResourceName = "NT_MachineFolder = " & NT_MachineFolder

      gstrAsyncMOVersion = ""
      NQExt.MCVersion "qasynca4.dll", gstrAsyncMOVersion
      NQTrace "Main: qAsynca4.dll version is " & gstrAsyncMOVersion
      If (CompVal(gstrAsyncMOVersion, cstrMOVerInterfaceChange) = 2) Then
              ' Async MO has not been updated with changes to monitor Critical events, custom event logs
              gbLegacyAsyncVer = True
      Else
              gbLegacyAsyncVer = False
      End If


      ' Start Async monitoring - if a wait event handle becomes invalid due to the Async MO thread encountering an error,'
      ' we will restart the iteration by instantiating everything again
      bRestartIteration = True
      While bRestartIteration = True
              NQTrace "Main: Calling StartAsyncMonitor()"
              Set gobjNtEvents = Nothing

              bRestartIteration = StartAsyncMonitor()
              If bRestartIteration = True Then
                    NQTrace "Main: StartAsyncMonitor() returned TRUE - async monitoring will be restarted"
              Else
                    NQTrace "Main: StartAsyncMonitor() returned TRUE - the job will exit"
              End If

      Wend

      Set gobjNtEvents = Nothing

      NQTrace "Main: Exit"

End Sub
]]>
</Script>
</ScriptDef>

