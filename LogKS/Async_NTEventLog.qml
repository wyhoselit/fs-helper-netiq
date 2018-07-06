<PROLOGUE>
<![CDATA[

]]>
</PROLOGUE>


<KSID>
  <Type>Regular</Type>
  <Name>Async_NTEventLog</Name>
  <Desc>Monitors the Windows Event Log for entries as they occur.</Desc>
  <Version>
    <AppManID>8.1.82.0</AppManID>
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
  <Param name="Logs">
    <Desc>Event logs to filter (comma-separated)</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>1024</Size>
    <Value>Application</Value>
    <ReqInput>0</ReqInput>
    <Parent>FDR_MONITOR</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="FDR_EVENTFILTERS">
    <Desc>Filters</Desc>
    <ReqInput>0</ReqInput>
    <Parent>FDR_MONITOR</Parent>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="CaseSensitive">
    <Desc>Use case-sensitivity for specified filter strings?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>n</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_EVENTFILTERS</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="FDR_EVENTTYPES">
    <Desc>Event Types</Desc>
    <ReqInput>0</ReqInput>
    <Parent>FDR_EVENTFILTERS</Parent>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="TypeCritical">
    <Desc>Filter critical events?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_EVENTTYPES</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="TypeError">
    <Desc>Filter error events?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_EVENTTYPES</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="TypeWarning">
    <Desc>Filter warning events?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_EVENTTYPES</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="TypeInformation">
    <Desc>Filter information events?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_EVENTTYPES</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="TypeSuccessAudit">
    <Desc>Filter success audit events?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_EVENTTYPES</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="TypeFailureAudit">
    <Desc>Filter failure audit events?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_EVENTTYPES</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="Sources">
    <Desc>Event source filter</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>512</Size>
    <ReqInput>0</ReqInput>
    <Parent>FDR_EVENTFILTERS</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="Category">
    <Desc>Event category filter</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>512</Size>
    <ReqInput>0</ReqInput>
    <Parent>FDR_EVENTFILTERS</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="Events">
    <Desc>Event ID filter</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>512</Size>
    <ReqInput>0</ReqInput>
    <Parent>FDR_EVENTFILTERS</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="User">
    <Desc>Event user filter</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>512</Size>
    <ReqInput>0</ReqInput>
    <Parent>FDR_EVENTFILTERS</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="Computer">
    <Desc>Event computer filter</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>512</Size>
    <ReqInput>0</ReqInput>
    <Parent>FDR_EVENTFILTERS</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="Keywords">
    <Desc>Event keywords filter</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>1024</Size>
    <ReqInput>0</ReqInput>
    <Parent>FDR_EVENTFILTERS</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="Description">
    <Desc>Event description filter</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>4096</Size>
    <ReqInput>0</ReqInput>
    <Parent>FDR_EVENTFILTERS</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="Event_Filter_File">
    <Desc>Full path to file with Filter Setting</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>9000</Size>
    <Range></Range>
    <Unit></Unit>
    <Value></Value>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent>FDR_EVENTS</Parent>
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
    <Value>5</Value>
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
    <Value>5</Value>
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
  <Param name="DO_MMDATA">
    <Desc>Collect data during maintenance mode?</Desc>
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
'### Copyright (c) 2016 NetIQ Corporation. All rights reserved.
'### VERSION: 8.1.82.0



' Script constants
Const cintTraceLevel = 0         ' Set to 1 for global ks tracing to the mctrace.log
const cstrMOVerInterfaceChange = "8.1.50.0"
Const AM_INSTALL_PATH_32 = "HKEY_LOCAL_MACHINE\SOFTWARE\NetIQ\AppManager\4.0\InstallPath"
Const AM_INSTALL_PATH_64 = "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\NetIQ\AppManager\4.0\InstallPath"


' Script global variables
Private gstrResourceName
Private glngJobID
Private gstrMaintenanceIniFile
Private gobjNtEvents
Private gstrAsyncMOVersion
Private gbLegacyAsyncVer


' Turn on QTrace debugging on KS level
Sub NQTrace(strMessage)
  If cintTraceLevel > 0 Then
      If Len(strMessage) < 150 Then
              NQExt.QTrace "Async_NTEventLog - " & strMessage & "                                          "
      Else
              NQExt.QTrace "Async_NTEventLog - " & strMessage & "                 "
      End If
  End If
End Sub



' ENG204036/ENG229120: Async_EventLog KS doesn't respect maintenance mode from ini file
Function nqGetPrivateProfileString(Section, Item, Inifile, DefaultValue)
      Dim FileLine
      Dim File
      Dim FileSystemObject
      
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
              nqGetPrivateProfileString = DefaultValue
      End If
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
      amInstPath = objWSH.RegRead(AM_INSTALL_PATH_32)
      If Err.number <> 0 Or amInstPath = "" Then
              ' Try location on 64-bit Windows
              NQTrace "GetNQInstallPath: Unable to get InstallPath reg value in 32-bit reg location/trying location for a 64-bit computer - Err.Desc = " & Err.Description
              amInstPath = objWSH.RegRead(AM_INSTALL_PATH_64)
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



Function StartAsyncMonitor()
	'Event_Filter_File
	
	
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
      Dim startCount
      Dim MaintenanceOverTime
      Dim MaintenanceOverTimeSplit
      Dim CreationTimeStringSplit
      Dim SecDiff
      Dim MaintenanceDate
      Dim MaintenanceTime
      Dim FormattedMaintenanceOverTime
      Dim EventDate
      Dim EventTime
      Dim FormattedEventCreationTime
      Dim strEventMsg
      Dim strDetailMsg
      Dim strErrorMessage
      Dim lngRetCode

      NQTrace "StartAsyncMonitor: Enter"
      StartAsyncMonitor = True
      lngRetCode = 0


      ' Load the NTEvents interface from the Async MO
      On Error Resume Next
      NQTrace "StartAsyncMonitor: Loading legacy async MO qasynca4.dll"
      Set gobjNtEvents = CreateObject("NetIQAgent.NtEvents")
      If (Err.Number <> 0) Then
              NQExt.AbortScript "", "ERROR - Unable to load the Asynchronous managed object (qAsynca4.dll) installed by AppManager for Microsoft Windows."
              Exit Function
      End If
      On Error GoTo 0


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

      NQTrace "StartAsyncMonitor: Setting filters for events in legacy async MO"
      If strTypesToMonitor <> "" Then
              lError = gobjNtEvents.SetFilter("TYPES", strTypesToMonitor, sError)
      End If

      If Events <> "" Then
              lError = gobjNtEvents.SetFilter("EVENTIDS", Events, sError)
      End If
      If Category <> "" Then
              lError = gobjNtEvents.SetFilter("CATEGORIES", Category, sError)
      End If
      If Computer <> "" Then
              lError = gobjNtEvents.SetFilter("COMPUTERS", Computer, sError)
      End If
      If Sources <> "" Then
              lError = gobjNtEvents.SetFilter("SOURCES", Sources, sError)
      End If
      If User <> "" Then
              lError = gobjNtEvents.SetFilter("USERS", User, sError)
      End If

      If Description <> "" Then
              lError = gobjNtEvents.SetFilter("MESSAGE", Description, sError)
      End If

      If CaseSensitive = "n" Then
              lError = gobjNtEvents.SetFilter("CASE SENSITIVE", "FALSE", sError)
      Else
              lError = gobjNtEvents.SetFilter("CASE SENSITIVE", "TRUE", sError)
      End If

      ' New filter type in WinOS 8.1
      If gbLegacyAsyncVer = False Then
              If Keywords <> "" Then
                      lError = gobjNtEvents.SetFilter("KEYWORDS", Keywords, sError)
              End If
      End If

      ' Always call SetFilter for the LOGS parameter - if empty, it will
      ' allow monitoring all logs, but the logs monitored will only be those
      ' that can be queried via the registry as the number of custom event logs is immense, 
      ' causing performance issues
      lError = gobjNtEvents.SetFilter("LOGS", Logs, sError)
      strEventMsg = "Error occurred setting one or more event filters."
		If (CStr(sError) <> "") Then
              NQExt.CreateEvent PRM_SEVERR, strEventMsg, AKPID, gstrResourceName, 0.0, CStr(sError), "NetIQ AppManager : ASYNC", 0, 0 
		End If


      ' ENG204036 - Async_EventLog KS doesn't respect maintenance mode (MaintenanceModeInfo.ini is file which
      '   is created by agent with MaintEndTime after maintenanace mode is over (ENG188707)
      gstrMaintenanceIniFile = GetNQInstallPath() & "\Temp" & "\MaintenanceModeInfo.ini"   

      NQTrace "StartAsyncMonitor: Calling GetEvent() in Async managed object"
      hEvent = gobjNtEvents.GetEvent()
      NQTrace "StartAsyncMonitor: GetEvent() has returned from Async managed object with wait event"

      While True
              ' ENG204036/229120 - Async_EventLog KS does not respect maintenance mode
              ' WaitForObjectEx function is a callback function which is defined in qAxscpeng script engine wrapper
              ' which comes out when maintenance mode is revoked and return 2.
              NQTrace "StartAsyncMonitor: Calling agent callback WaitForObjectEx()"
              lngRetCode = NQEXT.WaitForObjectEx(hEvent, 0)

              NQTrace "StartAsyncMonitor: Agent callback returned lngRetCode [error if not 1 or 2] = " & CStr(lngRetCode)
              If lngRetCode <> 1 Then
                      If lngRetCode = 0 Then
                              ' Timeout on wait event in agent
                              NQTrace "StartAsyncMonitor: Exiting and restarting iteration after receiving 0 (WAIT_TIMEOUT) return code from agent"
                              Exit Function
                      ElseIf lngRetCode = -1 Then
                              ' Job stop detected - return False so another loop does not begin
                              NQTrace "StartAsyncMonitor: Exiting iteration after receiving -1 return code [job stopping]"
                              StartAsyncMonitor = False
                              Exit Function
                      ElseIf lngRetCode <> 2 Then   
                              NQTrace "StartAsyncMonitor: Exiting iteration after receiving WaitForObject error: " & CStr(lngRetCode)
                              Exit Function
                      End If
              End If


              ' ENG204036/229120 - Async_EventLog KS doesn't respect maintenance mode
              ' If return is 2 means just now it cameback from maintenance mode
              If lngRetCode = 2 Then
                      WasMaintMode = 1
              Else
                      lCount = gobjNtEvents.Count
                      NQTrace "StartAsyncMonitor: Iterating through " & CStr(lCount) & " events returned."

                      ' ENG204036/229120 - Async_EventLog KS doesn't respect maintenance mode
                      ' if earlier it was in maintenance mode then take the event log data which is 
                      ' getting generated after maintenance mode and process it
                      If DO_MMDATA = "n" And WasMaintMode = 1 Then
                              startCount = lCount
                      Else
                              startCount = 1          
                      End If

                      If startCount > 0 Then
                              Dim j
                              For j = startCount To lCount
                                      Set objNtEvent = gobjNtEvents.Item(j)
                                      'ENG204036 - Async_EventLog KS doesn't respect maintenance mode
                                      'Fetch MaintEndTime time from MaintenanceModeInfo.ini file which is getting created 
                                      'inside AppManager Temp folder, when maintenance mode is revoked
                                      MaintenanceOverTime = nqGetPrivateProfileString("MaintenanceTime", "MaintEndTime", gstrMaintenanceIniFile, "None")
                                      'If it is None then assume there was no maintenance mode in past
                                      If ( MaintenanceOverTime <> "None" ) Then
                                          ' ENG234468- AM Agent allows Events for System Down while in Maintenance Mode, post reboot
                                          ' Commented below line because milli second difference can be done using KS code 
                                          ' itself no need to call NQEXT.nqDiffDateFromString extension function and putting load on CPU by extra process.

                                          ' ENG316749: Events are not getting found and retrieved due to difference in date formats between locales for US and UK
                                          MaintenanceOverTimeSplit  = Split(MaintenanceOverTime, ":")
                                          CreationTimeStringSplit  = Split(objNtEvent.CreationTimeString, ":") 

                                          MaintenanceDate = dateserial(MaintenanceOverTimeSplit(0), MaintenanceOverTimeSplit(1), MaintenanceOverTimeSplit(2))
                                          MaintenanceTime = timeserial(MaintenanceOverTimeSplit(3), MaintenanceOverTimeSplit(4), MaintenanceOverTimeSplit(5))
                                          FormattedMaintenanceOverTime = MaintenanceDate + MaintenanceTime 
                   
                                          EventDate = dateserial(CreationTimeStringSplit(0), CreationTimeStringSplit(1), CreationTimeStringSplit(2))
                                          EventTime= timeserial(CreationTimeStringSplit(3), CreationTimeStringSplit(4), CreationTimeStringSplit(5))
                                          FormattedEventCreationTime = EventDate + EventTime

                                          SecDiff = DateDiff("s", FormattedMaintenanceOverTime, FormattedEventCreationTime)

                                          ' Get the millisecond difference and add to tempval
                                          SecDiff = SecDiff +  ( (CInt( CreationTimeStringSplit(6) ) / 1000) - (CInt( MaintenanceOverTimeSplit(6) ) / 1000) )
                                          
                                      Else
                                          SecDiff = 1
                                      End If
                                      
                                      ' ENG204036 - Async_EventLog KS doesn't respect maintenance mode
                                      ' If SecDiff is greater or equal than zero means event log has been created after maintenanace mode time
                                      ' Then Display those event log information otherwise ignore it                           
                                      If (SecDiff >= 0) Then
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
                                      End If

                                      Set objNtEvent = Nothing
                              Next
                      End If

                      WasMaintMode = 0
              End If

              NQTrace "StartAsyncMonitor: Calling ResetEvent() to reset the wait event"
              gobjNtEvents.ResetEvent sError
              NQTrace "StartAsyncMonitor: ResetEvent() returned sError = " & sError
      Wend

      Set gobjNtEvents = Nothing
      NQTrace "StartAsyncMonitor: Exit"

End Function




Function StartAsyncMonitorFile(configString)
	'Event_Filter_File
	
	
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
      Dim startCount
      Dim MaintenanceOverTime
      Dim MaintenanceOverTimeSplit
      Dim CreationTimeStringSplit
      Dim SecDiff
      Dim MaintenanceDate
      Dim MaintenanceTime
      Dim FormattedMaintenanceOverTime
      Dim EventDate
      Dim EventTime
      Dim FormattedEventCreationTime
      Dim strEventMsg
      Dim strDetailMsg
      Dim strErrorMessage
      Dim lngRetCode

      NQTrace "StartAsyncMonitor: Enter"
      StartAsyncMonitor = True
      lngRetCode = 0


      ' Load the NTEvents interface from the Async MO
      On Error Resume Next
      NQTrace "StartAsyncMonitor: Loading legacy async MO qasynca4.dll"
      Set gobjNtEvents = CreateObject("NetIQAgent.NtEvents")
      If (Err.Number <> 0) Then
              NQExt.AbortScript "", "ERROR - Unable to load the Asynchronous managed object (qAsynca4.dll) installed by AppManager for Microsoft Windows."
              Exit Function
      End If
      On Error GoTo 0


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

      NQTrace "StartAsyncMonitor: Setting filters for events in legacy async MO"
      If strTypesToMonitor <> "" Then
              lError = gobjNtEvents.SetFilter("TYPES", strTypesToMonitor, sError)
      End If

      If Events <> "" Then
              lError = gobjNtEvents.SetFilter("EVENTIDS", Events, sError)
      End If
      If Category <> "" Then
              lError = gobjNtEvents.SetFilter("CATEGORIES", Category, sError)
      End If
      If Computer <> "" Then
              lError = gobjNtEvents.SetFilter("COMPUTERS", Computer, sError)
      End If
      If Sources <> "" Then
              lError = gobjNtEvents.SetFilter("SOURCES", Sources, sError)
      End If
      If User <> "" Then
              lError = gobjNtEvents.SetFilter("USERS", User, sError)
      End If

      If Description <> "" Then
              lError = gobjNtEvents.SetFilter("MESSAGE", Description, sError)
      End If

      If CaseSensitive = "n" Then
              lError = gobjNtEvents.SetFilter("CASE SENSITIVE", "FALSE", sError)
      Else
              lError = gobjNtEvents.SetFilter("CASE SENSITIVE", "TRUE", sError)
      End If

      ' New filter type in WinOS 8.1
      If gbLegacyAsyncVer = False Then
              If Keywords <> "" Then
                      lError = gobjNtEvents.SetFilter("KEYWORDS", Keywords, sError)
              End If
      End If

      ' Always call SetFilter for the LOGS parameter - if empty, it will
      ' allow monitoring all logs, but the logs monitored will only be those
      ' that can be queried via the registry as the number of custom event logs is immense, 
      ' causing performance issues
      lError = gobjNtEvents.SetFilter("LOGS", Logs, sError)
      strEventMsg = "Error occurred setting one or more event filters."
		If (CStr(sError) <> "") Then
              NQExt.CreateEvent PRM_SEVERR, strEventMsg, AKPID, gstrResourceName, 0.0, CStr(sError), "NetIQ AppManager : ASYNC", 0, 0 
		End If


      ' ENG204036 - Async_EventLog KS doesn't respect maintenance mode (MaintenanceModeInfo.ini is file which
      '   is created by agent with MaintEndTime after maintenanace mode is over (ENG188707)
      gstrMaintenanceIniFile = GetNQInstallPath() & "\Temp" & "\MaintenanceModeInfo.ini"   

      NQTrace "StartAsyncMonitor: Calling GetEvent() in Async managed object"
      hEvent = gobjNtEvents.GetEvent()
      NQTrace "StartAsyncMonitor: GetEvent() has returned from Async managed object with wait event"

      While True
              ' ENG204036/229120 - Async_EventLog KS does not respect maintenance mode
              ' WaitForObjectEx function is a callback function which is defined in qAxscpeng script engine wrapper
              ' which comes out when maintenance mode is revoked and return 2.
              NQTrace "StartAsyncMonitor: Calling agent callback WaitForObjectEx()"
              lngRetCode = NQEXT.WaitForObjectEx(hEvent, 0)

              NQTrace "StartAsyncMonitor: Agent callback returned lngRetCode [error if not 1 or 2] = " & CStr(lngRetCode)
              If lngRetCode <> 1 Then
                      If lngRetCode = 0 Then
                              ' Timeout on wait event in agent
                              NQTrace "StartAsyncMonitor: Exiting and restarting iteration after receiving 0 (WAIT_TIMEOUT) return code from agent"
                              Exit Function
                      ElseIf lngRetCode = -1 Then
                              ' Job stop detected - return False so another loop does not begin
                              NQTrace "StartAsyncMonitor: Exiting iteration after receiving -1 return code [job stopping]"
                              StartAsyncMonitor = False
                              Exit Function
                      ElseIf lngRetCode <> 2 Then   
                              NQTrace "StartAsyncMonitor: Exiting iteration after receiving WaitForObject error: " & CStr(lngRetCode)
                              Exit Function
                      End If
              End If


              ' ENG204036/229120 - Async_EventLog KS doesn't respect maintenance mode
              ' If return is 2 means just now it cameback from maintenance mode
              If lngRetCode = 2 Then
                      WasMaintMode = 1
              Else
                      lCount = gobjNtEvents.Count
                      NQTrace "StartAsyncMonitor: Iterating through " & CStr(lCount) & " events returned."

                      ' ENG204036/229120 - Async_EventLog KS doesn't respect maintenance mode
                      ' if earlier it was in maintenance mode then take the event log data which is 
                      ' getting generated after maintenance mode and process it
                      If DO_MMDATA = "n" And WasMaintMode = 1 Then
                              startCount = lCount
                      Else
                              startCount = 1          
                      End If

                      If startCount > 0 Then
                              Dim j
                              For j = startCount To lCount
                                      Set objNtEvent = gobjNtEvents.Item(j)
                                      'ENG204036 - Async_EventLog KS doesn't respect maintenance mode
                                      'Fetch MaintEndTime time from MaintenanceModeInfo.ini file which is getting created 
                                      'inside AppManager Temp folder, when maintenance mode is revoked
                                      MaintenanceOverTime = nqGetPrivateProfileString("MaintenanceTime", "MaintEndTime", gstrMaintenanceIniFile, "None")
                                      'If it is None then assume there was no maintenance mode in past
                                      If ( MaintenanceOverTime <> "None" ) Then
                                          ' ENG234468- AM Agent allows Events for System Down while in Maintenance Mode, post reboot
                                          ' Commented below line because milli second difference can be done using KS code 
                                          ' itself no need to call NQEXT.nqDiffDateFromString extension function and putting load on CPU by extra process.

                                          ' ENG316749: Events are not getting found and retrieved due to difference in date formats between locales for US and UK
                                          MaintenanceOverTimeSplit  = Split(MaintenanceOverTime, ":")
                                          CreationTimeStringSplit  = Split(objNtEvent.CreationTimeString, ":") 

                                          MaintenanceDate = dateserial(MaintenanceOverTimeSplit(0), MaintenanceOverTimeSplit(1), MaintenanceOverTimeSplit(2))
                                          MaintenanceTime = timeserial(MaintenanceOverTimeSplit(3), MaintenanceOverTimeSplit(4), MaintenanceOverTimeSplit(5))
                                          FormattedMaintenanceOverTime = MaintenanceDate + MaintenanceTime 
                   
                                          EventDate = dateserial(CreationTimeStringSplit(0), CreationTimeStringSplit(1), CreationTimeStringSplit(2))
                                          EventTime= timeserial(CreationTimeStringSplit(3), CreationTimeStringSplit(4), CreationTimeStringSplit(5))
                                          FormattedEventCreationTime = EventDate + EventTime

                                          SecDiff = DateDiff("s", FormattedMaintenanceOverTime, FormattedEventCreationTime)

                                          ' Get the millisecond difference and add to tempval
                                          SecDiff = SecDiff +  ( (CInt( CreationTimeStringSplit(6) ) / 1000) - (CInt( MaintenanceOverTimeSplit(6) ) / 1000) )
                                          
                                      Else
                                          SecDiff = 1
                                      End If
                                      
                                      ' ENG204036 - Async_EventLog KS doesn't respect maintenance mode
                                      ' If SecDiff is greater or equal than zero means event log has been created after maintenanace mode time
                                      ' Then Display those event log information otherwise ignore it                           
                                      If (SecDiff >= 0) Then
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
                                      End If

                                      Set objNtEvent = Nothing
                              Next
                      End If

                      WasMaintMode = 0
              End If

              NQTrace "StartAsyncMonitor: Calling ResetEvent() to reset the wait event"
              gobjNtEvents.ResetEvent sError
              NQTrace "StartAsyncMonitor: ResetEvent() returned sError = " & sError
      Wend

      Set gobjNtEvents = Nothing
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

