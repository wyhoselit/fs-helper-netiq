<PROLOGUE>
<![CDATA[

]]>
</PROLOGUE>


<KSID>
  <Type>Regular</Type>
  <Name>PICRD_General_EventLog</Name>
  <Desc>Scans the Windows Event Logs for entries matching the criteria you specify.</Desc>
  <Version>
    <AppManID>8.1.139.0</AppManID>
    <KSVerID>1.2</KSVerID>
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
  <Type name="CIMT_Server"></Type>
  <Type name="DELL_Server"></Type>
  <Type name="IIST_Server"></Type>
  <Type name="MSCST_Server"></Type>
  <Type name="NT_WindowsOS"></Type>
  <Type name="ORCLT_Server"></Type>
  <Type name="WTS_Server"></Type>
</ObjType>

<Schedule>
  <Default type="interval" runmode="sched">
    <Interval>
      <Hour>0</Hour>
      <Minute>0</Minute>
      <Second>600</Second>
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
  <Desc>Scans the Windows Event Logs for entries matching the criteria you specify and raises an event if such entries are found.  The parameters, "Monitor success audits?" and "Monitor failure audits?", specifying event types, are relevant only to agent computers running Windows Server 2003 or prior operating systems. Filtering on the "Keywords" field is only applicable to agent computers running Windows Server 2008 and later.</Desc>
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
    <Desc>Event logs to monitor (comma-separated)</Desc>
    <Delim>,</Delim>
    <Value>Application</Value>
    <ReqInput>0</ReqInput>
    <Parent>FDR_MONITOR</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="RecentHours">
    <Desc>Number of previous hours to scan logs</Desc>
    <Type>Integer</Type>
    <Min>-1</Min>
    <Max>9999999</Max>
    <Value>0</Value>
    <Unit>Hours</Unit>
    <ReqInput>0</ReqInput>
    <Parent>FDR_MONITOR</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="GroupFactor">
    <Desc>Maximum number of entries per event report</Desc>
    <Delim></Delim>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>100</Max>
    <Value>1</Value>
    <Unit>#</Unit>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent>FDR_MONITOR</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="SkipMaintModeAdditions">
    <Desc>Ignore event log matches occurring during agent maintenance mode?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>n</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_MONITOR</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="FDR_EVENTFILTERS">
    <Desc>Event Log Filters</Desc>
    <ReqInput>0</ReqInput>
    <Parent>FDR_MONITOR</Parent>
    <Folder>2</Folder>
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
    <Desc>Monitor critical events?</Desc>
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
    <Desc>Monitor error events?</Desc>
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
    <Desc>Monitor warning events?</Desc>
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
    <Desc>Monitor information events?</Desc>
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
    <Desc>Monitor success audits?</Desc>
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
    <Desc>Monitor failure audits?</Desc>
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
  <Param name="TypeUnclassified">
    <Desc>Monitor unclassified events?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>n</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(0)</I_Type>
    <Parent>FDR_EVENTTYPES</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="Source">
    <Desc>Event source filter</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>500</Size>
    <ReqInput>0</ReqInput>
    <Parent>FDR_EVENTFILTERS</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="Category">
    <Desc>Event category filter</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>500</Size>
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
    <Size>500</Size>
    <ReqInput>0</ReqInput>
    <Parent>FDR_EVENTFILTERS</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="Computer">
    <Desc>Event computer filter</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>500</Size>
    <ReqInput>0</ReqInput>
    <Parent>FDR_EVENTFILTERS</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="Keywords">
    <Desc>Event keywords filter</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>4096</Size>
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
  <Param name="FDR_EVENTS">
    <Desc>Event Notification</Desc>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_XML">
    <Desc>Use XML format for event message?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>n</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_EVENTS</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_EVENT_MATCHES">
    <Desc>Raise event if log entries matching criteria are found?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_EVENTS</Parent>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_SEVTHRESHOLD">
    <Desc>Event severity when log entries match criteria</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>15</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>PRM_EVENT_MATCHES</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_EVENT_LOG_INACCESSIBLE">
    <Desc>Raise event if log cannot be accessed?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_EVENTS</Parent>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_SEV_LOG_INACCESSIBLE">
    <Desc>Event severity when a log is inaccessible</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>10</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>PRM_EVENT_LOG_INACCESSIBLE</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="FDR_DATA">
    <Desc>Data Collection</Desc>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_DATA">
    <Desc>Collect data for log entries that match criteria?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>n</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_DATA</Parent>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_SEPARATE">
    <Desc>Separate data by log file?</Desc>
    <Delim></Delim>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Unit></Unit>
    <Value>n</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN()</I_Type>
    <Parent>PRM_DATA</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="AKPID">
    <Desc>Action Taken</Desc>
    <Value>AKP_NULL</Value>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_Debug">
    <Desc>Create Debug message</Desc>
    <Delim></Delim>
    <Range></Range>
    <Unit></Unit>
    <Value>n</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX(yes,y,n)</I_Type>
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
'### VERSION: 8.1.139.0



' Script constants
Const cstrAMWindows = "AMWindowsOS.WindowsOS"
Const cstrAMWinJobProperties = "8.0.89.0"
Const UNITNUMBER = "^^#" 
Const RECNUM_LR_NAME = "LastRecordNum"
Const RECNUM_STORETIME_LR_NAME = "TimeLastRecordStored"
Const QUERYTIME_LR_NAME = "LastQueryTime"
Const cstrQuo = """"
Const cstrGUID = "{3674de80-ff51-419f-80f2-c97680b461bb}"
Const clngUseLastQueryTime = 2
Const MAX_MINS_TO_CONVERT_TO_SEC = 30000
Const NQ_INSTALL_PATH_32 = "HKEY_LOCAL_MACHINE\SOFTWARE\NetIQ\InstallPath"
Const NQ_INSTALL_PATH_64 = "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\NetIQ\InstallPath"
Const cintTraceLevel = 0       ' Set to 1 for global ks tracing to the mctrace.log



' Script globals
Private objNT
Private objSystem
Private objAMWindows
Private verAMWindows
Private gstrMaintenanceModeFile
Private gstrMaintenanceEndTime
Private gbUseDotNetMO
Private EventLevelsToMonitor ' Long
Private glngJobID
Private glngJobIteration
Private glngBatchNum
Private resname
Private NumLogs
Private logList
Private gLastIterationTime
Private gbUseMaintEndTime

' Turn on QTrace debugging on KS level
Sub NQTrace(strMessage)
      If cintTraceLevel > 0 Then
              If Len(strMessage) < 150 Then
                      NQExt.QTrace "General_EventLog - " & strMessage & "                                          "
              Else
                      NQExt.QTrace "General_EventLog - " & strMessage & "                 "
              End If
      End If
End Sub


' CompVal: this function does a string compare and is used to compare
' two version strings, indicating which one is greater
Function CompVal(Str1, Str2)
  Dim item1
  Dim item2
  Dim nCount1
  Dim nCount2
  Dim i

  nCount1 = NQExt.ItemCount(Str1, ".")
  nCount2 = NQExt.ItemCount(Str2, ".")

  CompVal = 0
  i = 1
  While (i <= nCount1 Or i <= nCount2)
      If (i > nCount1) Then
          item1 = "0"
      Else
          item1 = NQExt.Item(Str1, i, ".")
      End If

      If (i > nCount2) Then
          item2 = "0"
      Else
          item2 = NQExt.Item(Str2, i, ".")
      End If
      If CLng(item1) > Clng(item2) Then
          CompVal = 1
          Exit Function
      Elseif CLng(item1) < CLng(item2) Then
          CompVal = 2
          Exit Function
      End If
      i = i + 1
  Wend

End Function



Function MaintenanceEndedRecently()

      Dim strFileLine
      Dim objFile
      Dim objFileSystem
      Dim lngStart
      Dim strSection
      Dim strItem
      Dim strMaintEndTime
      Dim lngLastTimeLastRecNumStored
      Dim MaintenanceEndTime
      Dim lngEndOfMaintInMins
      Dim lngEndOfMaintInSecs
      Dim lngTimeSinceLastIterInMins
      Dim strLastTimeLastRecNumStored

      NQTrace "MaintenanceEndedRecently: Enter"
      
      MaintenanceEndedRecently = False
      strSection = "MaintenanceTime"
      strItem = "MaintEndTime"
      strMaintEndTime = ""
      strLastTimeLastRecNumStored = ""
      lngEndOfMaintInMins = 0
      lngEndOfMaintInSecs = 0
      lngTimeSinceLastIterInMins = 0
      lngLastTimeLastRecNumStored = 0

      On Error Resume Next

      ' Load FileSystemObject interface
      Set objFileSystem = CreateObject("Scripting.FileSystemObject")
      If (Err.Number <> 0) Then
              NQTrace "MaintenanceEndedRecently: Error - unable to load Scripting.FileSystemObject - detail = " & CStr(Err.Description)
              On Error GoTo 0
              Exit Function
      End If

      ' If MaintenanceModeInfo.ini exists, open it and get the MaintEndTime value
      If objFileSystem.FileExists(gstrMaintenanceModeFile) Then

              NQTrace "MaintenanceEndedRecently: Opening maintenance mode ini file => " & Chr(34) & gstrMaintenanceModeFile & Chr(34)
              Set objFile = objFileSystem.OpenTextFile(gstrMaintenanceModeFile, 1, False)
              Do While objFile.AtEndOfStream = False
                      strFileLine = objFile.ReadLine
                      NQTrace "MaintenanceEndedRecently: Line read from maint mode file => " & Chr(34) & strFileLine & Chr(34)
                      If strFileLine = "[" & strSection & "]" Then
                              strFileLine = objFile.ReadLine
                              NQTrace "MaintenanceEndedRecently: MaintenanceTime section found - next line read => " & Chr(34) & strFileLine & Chr(34)
                              Do While Left(strFileLine, 1) <> "["
                                      If InStr(strFileLine, strItem) > 0 Then
                                              lngStart = InStr(strFileLine, "=")
                                              If lngStart > 0 Then
                                                      strMaintEndTime = Trim(Mid(strFileLine, lngStart + 1))
                                                      NQTrace "MaintenanceEndedRecently: Maintenance end time found =>" & Chr(34) & strMaintEndTime & Chr(34)
                                                      Exit Do
                                              End If
                                      End If
                                      
                                      If objFile.AtEndOfStream Then 
                                              Exit Do
                                      End If
                                      strFileLine = objFile.ReadLine
                              Loop
                              Exit Do
                      End If
              Loop

              objFile.Close
              Set objFile = Nothing
      Else
              NQTrace "MaintenanceEndedRecently: Warning - maintenance mode ini file does not exist on this agent - " & CStr(gstrMaintenanceModeFile)
      End If

      ' Compare maintenance end time with current query time, update if necessary
      If strMaintEndTime <> "" Then
              ' Format maintenance end time into "YY/MM/DD HH:MM:SS"
              MaintenanceEndTime = NQExt.Item(strMaintEndTime, 1, ":") & "/" & NQExt.Item(strMaintEndTime, 2, ":") & "/" & _
                                   NQExt.Item(strMaintEndTime, 3, ":") & " " & NQExt.Item(strMaintEndTime, 4, ":") & ":" & _
                                   NQExt.Item(strMaintEndTime, 5, ":") & ":" & NQExt.Item(strMaintEndTime, 6, ":")
                                         
              NQTrace "MaintenanceEndedRecently: MaintenanceEndTime = " & Chr(34) & CStr(MaintenanceEndTime) & Chr(34)
              lngEndOfMaintInMins = DateDiff("n", MaintenanceEndTime, Now)

              ' Purposefully always trace this next line instead of using NQTrace() - 
              ' can be used to debug maint mode detection issues
              NQExt.QTrace "General_EventLog - MaintenanceEndedRecently: Maintenance mode last ended " & CStr(lngEndOfMaintInMins) & " minutes ago."

              ' On each job iteration where we execute here, we need to compare the time that the last maint mode
              ' period ended to the time this job last ran an iteration; if the maint end time is newer, we need 
              ' to use the maint end time for the event log query
              If glngJobIteration > 1 Then
                      lngTimeSinceLastIterInMins = DateDiff("n", gLastIterationTime, Now)
              End If

              strLastTimeLastRecNumStored = FetchLRData("", CStr(RECNUM_STORETIME_LR_NAME))

              If (Err.Number <> 0) Then
                      NQExt.QTrace "General_EventLog - MaintenanceEndedRecently: Warning - before comparing maint mode end time to time of last job iteration, runtime error set - detail = " & CStr(Err.Description)
              End If

              ' Purposefully always trace this next line instead of using NQTrace() - 
              ' can be used to debug maint mode detection issues
              NQExt.QTrace "General_EventLog - MaintenanceEndedRecently: Number of minutes since last job iteration = " & CStr(lngTimeSinceLastIterInMins)

              ' Just ensure we don't have negative values here from errors before proceeding with conversions
              If ( (lngEndOfMaintInMins >= 0) And (lngTimeSinceLastIterInMins >= 0) ) Then
                      If glngJobIteration = 1 Then
                              If RecentHours = 0 Then
                                      NQTrace "MaintenanceEndedRecently: This is not the *first* job iteration 1, so comparing the time we last stored the last read record number in LR versus end of last maint time"
                                      If strLastTimeLastRecNumStored <> "" Then
                                              ' Job has run at least once before, so this is probably iteration 1 after
                                              ' a job restart or agent computer reboot - ensure maintenance has ended since
                                              ' the last record number would have been saved to the local repository
                                              If CLng(lngEndOfMaintInMins) < CLng(MAX_MINS_TO_CONVERT_TO_SEC) Then
                                                      lngEndOfMaintInSecs = DateDiff("s", MaintenanceEndTime, Now)
                                                      NQTrace "MaintenanceEndedRecently: Maintenance ended " & CStr(lngEndOfMaintInSecs) & " seconds ago"

                                                      lngLastTimeLastRecNumStored = DateDiff("s", CDate(strLastTimeLastRecNumStored), Now)
                                                      NQTrace "MaintenanceEndedRecently: This job last ran " & CStr(lngLastTimeLastRecNumStored) & " seconds ago when it last stored the last record number(s) read"

                                                      If (lngEndOfMaintInSecs < lngLastTimeLastRecNumStored) Then
                                                              NQTrace "MaintenanceEndedRecently: Maintenance ended since the job last saved the last record number, so using the maintenance end period to start looking at events"
                                                              gstrMaintenanceEndTime = CStr(lngEndOfMaintInSecs)   ' Value of seconds since maintenance ended is what MO will expect
                                                              If (Err.Number <> 0) Then
                                                                      NQExt.QTrace "General_EventLog - MaintenanceEndedRecently: Error trying to set the number of milliseconds since maintenance mode ended on this agent - detail = " & CStr(Err.Description)
                                                              Else
                                                                      MaintenanceEndedRecently = True
                                                              End If
                                                      End If

                                              End If

                                      End If

                              ElseIf ((RecentHours = -1) Or ((RecentHours * 60) > lngEndOfMaintInMins)) Then
                                      NQTrace "MaintenanceEndedRecently: Job iteration 1, minutes since maintenance ended = " & CStr(lngEndOfMaintInMins)
                                      ' This is the first job iteration and maintenance ended since the amount of time the user 
                                      ' wants to look for older events, so let's use the maintenance end time
                                      lngEndOfMaintInSecs = DateDiff("s", MaintenanceEndTime, Now)
                                      NQTrace "MaintenanceEndedRecently: Maintenance mode ended " & CStr(lngEndOfMaintInSecs) & " seconds ago, which is since the last job iteration ran, so using maintenance end time to start fetching new event log matches"
                                      gstrMaintenanceEndTime = CStr(lngEndOfMaintInSecs)   ' Value of seconds since maintenance ended is what MO will expect
                                      If (Err.Number <> 0) Then
                                              NQExt.QTrace "General_EventLog - MaintenanceEndedRecently: Error trying to set the number of milliseconds since maintenance mode ended on this agent - detail = " & CStr(Err.Description)
                                      Else
                                              MaintenanceEndedRecently = True
                                      End If

                              End If

                      Else
                              If (lngEndOfMaintInMins < lngTimeSinceLastIterInMins) Then
                                      NQTrace "MaintenanceEndedRecently: Minutes since maintenance ended = " & CStr(lngEndOfMaintInMins) & ", which is since last iteration ran"
                                      lngEndOfMaintInSecs = DateDiff("s", MaintenanceEndTime, Now)
                                      NQTrace "MaintenanceEndedRecently: Maintenance mode ended " & CStr(lngEndOfMaintInSecs) & " seconds ago, which is since the last job iteration ran, so using maintenance end time to start fetching new event log matches"
                                      gstrMaintenanceEndTime = CStr(lngEndOfMaintInSecs)   ' Value of seconds since maintenance ended is what MO will expect
                                      If (Err.Number <> 0) Then
                                              NQExt.QTrace "General_EventLog - MaintenanceEndedRecently: Error trying to set the number of milliseconds since maintenance mode ended on this agent - detail = " & CStr(Err.Description)
                                      Else
                                              MaintenanceEndedRecently = True
                                      End If
                              End If
                      End If
              End If

      End If

      On Error GoTo 0

      Set objFileSystem = Nothing
      NQTrace "MaintenanceEndedRecently: Exit"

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




' Return XML header for events and data detail
Function GetXMLDetailHeader()

      Dim strXMLHeader
      strXMLHeader = "<?xml version='1.0'?>" & "<APPMANAGER>" & "<DATADETAIL>" & _
                     "<TABLE NAME=" & cstrQuo & "EventLog" & cstrQuo & " UUID=" & cstrQuo & cstrGUID & cstrQuo & " DESCRIPTION=" & cstrQuo & "Matching Entries" & cstrQuo & "> " & _
                     "<CDEF> " & _
                     "<TYPE NAME=" & cstrQuo & "Level" & cstrQuo & " Type=" & cstrQuo & "String" & cstrQuo & "/> " & _
                     "<LOG NAME=" & cstrQuo & "Log" & cstrQuo & " Type=" & cstrQuo & "String" & cstrQuo & "/> " & _
                     "<TIME NAME=" & cstrQuo & "Logged" & cstrQuo & " Type=" & cstrQuo & "String" & cstrQuo & "/> " & _
                     "<SOURCE NAME=" & cstrQuo & "Source" & cstrQuo & " Type=" & cstrQuo & "String" & cstrQuo & "/> " & _
                     "<CAT NAME=" & cstrQuo & "Task Category" & cstrQuo & " Type=" & cstrQuo & "String" & cstrQuo & "/> " & _
                     "<ID NAME=" & cstrQuo & "Event ID" & cstrQuo & " Type=" & cstrQuo & "String" & cstrQuo & "/> " & _
                     "<USER NAME=" & cstrQuo & "User" & cstrQuo & " Type=" & cstrQuo & "String" & cstrQuo & "/> " & _
                     "<COMPUTER NAME=" & cstrQuo & "Computer" & cstrQuo & " Type=" & cstrQuo & "String" & cstrQuo & "/> " & _
                     "<KEYWORDS NAME=" & cstrQuo & "Keywords" & cstrQuo & " Type=" & cstrQuo & "String" & cstrQuo & "/> " & _
                     "<DESCRIPTION NAME=" & cstrQuo & "Event Description" & cstrQuo & " Type=" & cstrQuo & "String" & cstrQuo & "/> " & _
                     "</CDEF> "

      GetXMLDetailHeader = strXMLHeader
End Function



' Return XML header for events and data detail
Function GetXMLDetailFooter()

      Dim strXMLFooter
      strXMLFooter = "</TABLE> </DATADETAIL> </APPMANAGER> "
      GetXMLDetailFooter = strXMLFooter
End Function


' Retrieve a value from the local repository - pass in the unique key name
Function GetLRValue(ByVal strKey)
      Dim bOK
      Dim varRet

      bOK = False
      bOK = NQExt.DictionaryRetrieveValue(strKey, varRet)       ' Takes [BSTR, VARIANT]
      
      If bOK Then
              GetLRValue = CStr(varRet)
              NQTrace "GetLRValue:  Returning value = " & CStr(varRet)
      Else
              GetLRValue = CStr("")
      End If

End Function

' SetLocalSetting: Read a value from the local repository - pass in the unique key name and value as a string to save
Sub SetLRValue(ByVal strKey, ByVal strValue)
      Dim lngRet
          
      lngRet = NQExt.DictionaryInsertValue(strKey, strValue)    ' Takes [BSTR, BSTR]

      If lngRet <> 0 Then     
              NQTrace "SetLRValue: Failed to insert value for " & strKey & ", Error: " & CStr(lngRet)
      End If     
End Sub 
                             

' 
' Return last record number or last query time associated with the monitored log source
' 
Function FetchLRData(ByVal LogSource, ByVal StorageType)

      Dim strKeyName
      Dim strRecNum
      Dim strRecNumTimeStored
      Dim strQueryTime
      Dim strReturnValue

      strReturnValue = CStr("0")

      If RecentHours <> 0 And glngJobIteration = 1 Then
              ' If user changes RecentHours to look for events in the past, and this is the first job iteration
              ' we want to ignore what is in LR and start at 0 to honor such a setting; after the first job iteration
              ' for RecentHours <> 0, we use the last record at all times for any RecentHours setting
              NQTrace "FetchLRData: Setting strRecNum/strQueryTime to 0 since first iteration and user requests looking at existing log entries"
      Else
              ' 2nd or later iteration, or user has requested not to look at old entries by setting RecentHours == 0
              If StorageType = CStr(QUERYTIME_LR_NAME) Then
                      strKeyName = CStr(glngJobID) & "_" & CStr(LogSource) & "_" & QUERYTIME_LR_NAME
                      strQueryTime = GetLRValue(strKeyName)
                      If strQueryTime = "" then
                              NQTrace "FetchLRData: Warning - last query time not found in LR - may be expected"
                      Else
                              strReturnValue = CStr(strQueryTime)
                      End If

              ElseIf StorageType = CStr(RECNUM_STORETIME_LR_NAME) Then
                      ' Request is for the time the last record number read was stored
                      strKeyName = CStr(glngJobID) & "_" & RECNUM_STORETIME_LR_NAME
                      strRecNumTimeStored = GetLRValue(strKeyName)
                      If strRecNumTimeStored = "" then
                              NQTrace "FetchLRData: Warning - the time the last record number was stored was not found in LR - may be expected"
                      Else
                              strReturnValue = CStr(strRecNumTimeStored)
                      End If

              Else
                      ' Assume the request is for last record number read
                      strKeyName = CStr(glngJobID) & "_" & CStr(LogSource) & "_" & RECNUM_LR_NAME
                      strRecNum = GetLRValue(strKeyName)
                      If strRecNum = "" then
                              NQTrace "FetchLRData: Warning - last record number not found in LR - may be expected"
                      Else
                              strReturnValue = CStr(strRecNum)
                      End If
              End If
              
      End If

      
      NQTrace "FetchLRData: Returning string value for " & CStr(StorageType) & " = " & Chr(34) & strReturnValue & Chr(34) & " for log " & LogSource
      FetchLRData = strReturnValue
      
End Function 


'
' Update last record number or last query time for the given log
' 
Sub UpdateLRWithData(ByVal LogSource, ByVal StorageType, ByVal Num) 

      Dim strKeyName
      Dim strLastRecord
      Dim strLastRecordTimeStored
      Dim strLastQueryTime

      If StorageType = CStr(QUERYTIME_LR_NAME) Then
              ' Last query time repository value
              strLastQueryTime = CStr(Num)
              strKeyName = CStr(glngJobID) & "_" & CStr(LogSource) & "_" & QUERYTIME_LR_NAME
              SetLRValue strKeyName, strLastQueryTime
      ElseIf StorageType = CStr(RECNUM_STORETIME_LR_NAME) Then
              ' Time the last record read was written to local repository
              strLastRecordTimeStored = CStr(Num)
              strKeyName = CStr(glngJobID) & "_" & RECNUM_STORETIME_LR_NAME
              SetLRValue strKeyName, strLastRecordTimeStored
      Else
              ' Assume we are storing last record number read
              strLastRecord = CStr(Num)
              strKeyName = CStr(glngJobID) & "_" & CStr(LogSource) & "_" & RECNUM_LR_NAME
              SetLRValue strKeyName, strLastRecord
      End If


End Sub 


 
Sub Main() 
      Dim nEntriesFound, nTotalEntriesForLog, lngRecNum, strQueryTime
      Dim LogID
      Dim AgtMsg, AgtError 
      Dim varAgtMsg
      Dim varAgtError
      Dim AgtEmpty
      Dim bMoreData, bError
      Dim Log
      Dim strProgID
      Dim Flags
      Dim lngStreamID
      Dim strShortMsg, strLongMsg
      Dim lngSearchOptions
      Dim strLegend
      Dim nTotalEntriesAll
      Dim DetailResultsAll
      Dim strResultDetailForLog
      Dim RetCode, ErrorMessage

      glngJobIteration = NQExt.IterationCount()
      glngJobID = NQExt.GetJobID()

      NQTrace "Main: Enter for job iteration " & CStr(glngJobIteration) & " of job ID " & CStr(glngJobID)


      ' Load WinOS .NET managed object
      On Error Resume Next
      gbUseDotNetMO = False
      Set objAMWindows = CreateObject(cstrAMWindows)
      If (Err.Number <> 0) Then
              NQTrace "Main: Error occurred creating handle to AMWindowsOS.WindowsOS .NET assembly => " & Err.Description
              Err.Clear
      Else
              NQTrace "Main: AMWindowsOS.WindowsOS .NET assembly loaded successfully"
              gbUseDotNetMO = True

              ' Get version and set job properties
              NQExt.MCVersion "AMWindowsOS.dll", verAMWindows
              NQTrace "Main: AMWindowsOS.dll on agent is version " & CStr(verAMWindows)

              ' Set job properties in AMWindowsOS.dll, if interface available
              If (CompVal(verAMWindows, cstrAMWinJobProperties) = 1) Then

                      ' Set Job ID for logging purposes
                      Dim strPropJobID
                      strPropJobID = "JobID"
                      RetCode = objAMWindows.SetJobProperties(strPropJobID, CStr(glngJobID), ErrorMessage)
                      If RetCode <> 0 Then
                              NQTrace "Main: Error occurred while setting the job ID in AMWindows.dll on the agent - detail = " & CStr(ErrorMessage)
                              strShortMsg = "Error occurred setting job properties (JobID) on the agent computer."
                              strLongMsg = "An error occurred while settings job properties (JobID) on the agent computer. " & vbCrLf & vbCrLf & _
                                           "Detail: " & vbCrLf & CStr(ErrorMessage)
                              NQExt.CreateEvent PRM_SEVERR, strShortMsg, AKPID, "", 0, strLongMsg, "", 0, 0
                              Exit Sub
                      End If

              End If
      End If

      On Error GoTo 0

      ' Load legacy WinOS managed object
      strProgID = NQExt.GetProgID("NetiQAgent.NT", AppManID)
      Set objNT = CreateObject(strProgID) 
      Set objSystem = objNT.System 

      If (Err.Number <> 0) Then
              NQTrace "Main: Error occurred loading managed object interfaces => " & Err.Description
      End If

 
      If glngJobIteration = 1 Then 

              If SkipMaintModeAdditions = "y" Then
                      gstrMaintenanceModeFile = GetNQInstallPath() & "\Temp\MaintenanceModeInfo.ini" 
              Else
                      gstrMaintenanceModeFile = ""
              End If
 
              ' See Winnt.h for the bit field definition 
              EventLevelsToMonitor = 0 
              If TypeError = "y" Then 
                      EventLevelsToMonitor = EventLevelsToMonitor + 1 
              End If 
              If TypeWarning = "y" Then 
                      EventLevelsToMonitor = EventLevelsToMonitor + 2 
              End If 
              If TypeInformation = "y" Then 
                      EventLevelsToMonitor = EventLevelsToMonitor + 4 
              End If 
              If TypeSuccessAudit = "y" Then 
                      EventLevelsToMonitor = EventLevelsToMonitor + 8 
              End If 
              If TypeFailureAudit = "y" Then 
                      EventLevelsToMonitor = EventLevelsToMonitor + 16 
              End If 

              ' Only on Windows Vista/Server 2008 and later OSes
              If TypeCritical = "y" Then 
                      EventLevelsToMonitor = EventLevelsToMonitor + 64
              End If 

              ' Set resource name
              If NT_MachineFolder <> "" Then 
                      resname = "NT_MachineFolder = " & NT_MachineFolder 
              ElseIf IIST_Server <> "" Then  
                      resname = "IIST_Server = " & IIST_Server 
              ElseIf CIMT_Server <> "" Then 
                      resname = "CIMT_Server = " & CIMT_Server 
              ElseIf MSCST_Server <> "" Then 
                      resname = "MSCST_Server = " & MSCST_Server 
              ElseIf WTS_Server <> "" Then 
                      resname = "WTS_Server = " & WTS_Server 
              ElseIf DELL_Server <> "" Then 
                      resname = "DELL_Server = " & DELL_Server 
              ElseIf ORCLT_Server <> "" Then 
                      resname = "ORCLT_Server = " & ORCLT_Server 
              Else 
                      resname = "" 
              End If 

              ' Get all Windows event logs on host if none specified in filter
              If (Logs = "") Then
                      If gbUseDotNetMO = True Then
                              RetCode = objAMWindows.GetEventLogsOnHost(ErrorMessage, logList)
                              If RetCode <> 0 Then
                                      NQTrace "Main: Error occurred while fetching all event logs on the host - detail = " & CStr(ErrorMessage)
                                      strShortMsg = "Error occurred retrieving all Windows event logs on the agent computer."
                                      strLongMsg = "An error occurred while retrieving all Windows event logs on the agent computer. " & vbCrLf & vbCrLf & _
                                                   "Detail: " & vbCrLf & CStr(ErrorMessage)
                                      NQExt.CreateEvent PRM_SEVERR, strShortMsg, AKPID, resname, 0, strLongMsg, "", 0, 0
                                      Exit Sub
                              End If
                      Else
                              ' We do not support monitoring all logs with the legacy event log code
                              NQTrace "Main: User specified no logs to monitor, yet the .NET MO is not registered, so this is unsupported"
                              strShortMsg = "Monitoring all Windows event logs not supported with backlevel managed object"
                              strLongMsg = "Monitoring all Windows event logs requires WinOS 8.0 or later to be installed on the agent" & vbCrLf & _
                                           "and version 3.5 or later of the Microsoft .NET Framework."
                              NQExt.CreateEvent PRM_SEVERR, strShortMsg, AKPID, resname, 0, strLongMsg, "", 0, 0
                              Exit Sub

                      End If

              Else
                      logList = Logs
              End If 

              NQTrace "Main: Logs to monitor are = " & Chr(34) & CStr(logList) & Chr(34)
              NumLogs = NQExt.ItemCount(logList, ",") 
 
      End If 


      ' If user wants to ignore maintenance mode additions, find the last maint mode end time
      ' We do this if the first job iteration and user selected to look at older events or
      ' if after first job iteration
      gbUseMaintEndTime = False
      gstrMaintenanceEndTime = ""
      If ( (SkipMaintModeAdditions = "y") And (Len(gstrMaintenanceModeFile) > 0) ) Then
              NQTrace "Main: Calling MaintenanceEndedRecently() to see if maint mode ended since last iteration"
              If (MaintenanceEndedRecently() = True) Then
                  gbUseMaintEndTime = True
                  NQTrace "Main: Maintenance mode for this agent ended since the last job iteration, so we'll use the maintenance end time to start looking at new log entries"
              End If
      End If

      ' Save the current time - on subsequent iterations, if maintenance mode end time is newer than
      ' gLastIterationTime (skipping first iteration), we'll use maintenance end time as the starting
      ' point for the next event log query
      gLastIterationTime = Now
      NQTrace "Main: Saving gLastIterationTime of " & CStr(gLastIterationTime) & " for next iteration"

      ' Initialize values used for single datastream storage
      nTotalEntriesAll = 0
      DetailResultsAll = ""
 
      For LogID = 0 To (NumLogs - 1)
      
              Log = NQExt.Item(logList, LogID + 1, ",") 
              Log = Trim(Log)
              NQTrace "Main: Now looking at log = " & Chr(34) & Log & Chr(34)

              glngBatchNum = 0
              lngSearchOptions = 0
              bMoreData = True
              nTotalEntriesForLog = 0 
              nEntriesFound = 0
              strResultDetailForLog = ""
              Flags = 0

              ' Get last event record number read for this log from local repository
              lngRecNum = FetchLRData(Log, CStr(RECNUM_LR_NAME))

              If gbUseDotNetMO = True Then
                      strQueryTime = FetchLRData(Log, CStr(QUERYTIME_LR_NAME)) 
                      NQTrace "Main: For log " & Log & ", the last query time was " & strQueryTime & "."
                      If gbUseMaintEndTime = True Then
                          Flags = clngUseLastQueryTime
                          strQueryTime = gstrMaintenanceEndTime
                          ' Set lngRecNum to 0 if passing in flag to use last query time value, so 
                          ' that the MO fetches the most recent record upon exit
                          lngRecNum = 0
                          NQTrace "Main: Maintenance mode ended since last job iteration, so passing in flags == 2 and query time of " & Chr(34) &strQueryTime & Chr(34)
                      Else
                          Flags = 0
                      End If

              End If
              NQTrace "Main: For log " & Log & ", we will start at record number = " & CStr(lngRecNum)

              
              Do While bMoreData = True
                  
                      varAgtMsg = AgtEmpty
                      varAgtError = AgtEmpty
                      AgtMsg = ""
                      AgtError = ""
                      bError = False

                      If (gbUseDotNetMO = True) Then

                              strQueryTime = CStr(strQueryTime)
                              lngRecNum = CStr(lngRecNum)

                              ' Flags gets 4 or 8 added to it depending on results type needed
                              If PRM_XML = "y" Then
                                      Flags = Flags + 8   ' XML event detail
                              Else
                                      Flags = Flags + 4   ' Plain text event detail
                              End If


                              NQTrace "Main: Calling AMWindowsOS.EventLog() with Log = " & Log & ", last record number = " & CStr(lngRecNum) & ", RecentHours = " & CStr(RecentHours) & ", EventLevelsToMonitor = " & CStr(EventLevelsToMonitor) & ", strQueryTime = " & CStr(strQueryTime) & ", Flags = " & CStr(Flags)
                              nEntriesFound = objAMWindows.EventLog(Log, RecentHours, lngSearchOptions, EventLevelsToMonitor, Source, Category, Events, _ 
                                                                    User, Computer, Keywords, Description, GroupFactor, lngRecNum, strQueryTime, _
                                                                    varAgtMsg, varAgtError, Flags) 
If PRM_Debug = "y" Then
	strLongMsg = "Main: Calling AMWindowsOS.EventLog() with Log = " & Log & ", last record number = " & CStr(lngRecNum) & ", RecentHours = " & CStr(RecentHours) & ", EventLevelsToMonitor = " & CStr(EventLevelsToMonitor) & ", strQueryTime = " & CStr(strQueryTime) & ", Flags = " & CStr(Flags)
                             
	NQExt.CreateEvent 40, "Main: Calling AMWindowsOS.EventLog() with Log = " & Log , AKPID, resname, 0, strLongMsg, "", 0, 0
End If        
                              lngRecNum = CStr(lngRecNum)
                              NQTrace "Main: AMWindowsOS.EventLog() returned last record number read = " & CStr(lngRecNum) & " and last query time = " & CStr(strQueryTime)

                      Else
                              lngRecNum = CLng(lngRecNum)
                              Flags = 3   ' AgtMsg and ErrMsg filled out in return
                              NQTrace "Main: Calling NTAgent.EventLog() with Log = " & Log & ", RecentHours = " & CStr(RecentHours) & ", EventLevelsToMonitor = " & CStr(EventLevelsToMonitor) & ", RecNum = " & CStr(lngRecNum)
                              nEntriesFound = objSystem.EventLog(Log, RecentHours, EventLevelsToMonitor, Source, Category, Events, _ 
                                                                 User, Computer, Description, GroupFactor, lngRecNum, _
                                                                 varAgtMsg, varAgtError, Flags)
If PRM_Debug = "y" Then
strLongMsg = "Main: Calling NTAgent.EventLog() with Log = " & Log & ", RecentHours = " & CStr(RecentHours) & ", EventLevelsToMonitor = " & CStr(EventLevelsToMonitor) & ", RecNum = " & CStr(lngRecNum)
                              
NQExt.CreateEvent 40, "Main: Calling NTAgent.EventLog() with Log = " & Log , AKPID, resname, 0, strLongMsg, "", 0, 0
End If                                                                
                              lngRecNum = CLng(lngRecNum)
                              NQTrace "Main: NTAgent.EventLog() returned last record number read = " & CStr(lngRecNum)
                      End If
If PRM_Debug = "y" Then                        
	strLongMsg = "GroupFactor: " & CStr(GroupFactor) & vbCrlf _
				 & "Flags: " & CStr(Flags) & vbCrlf _
				 & "RecentHours: " & CStr(RecentHours) & vbCrlf _
				 & "EventLevelsToMonitor: " & CStr(EventLevelsToMonitor) & vbCrlf _
				 & "lngRecNum: " & CStr(lngRecNum) & vbCrlf _
				 & "Log: " & CStr(Log) & vbCrlf _
				 & "Source: " & CStr(Source) & vbCrlf _
				 & "Category: " & CStr(Category) & vbCrlf _
				 & "Category: " & CStr(Category) & vbCrlf _
				 & "Events: " & CStr(Events) & vbCrlf _
				 & "User: " & CStr(User) & vbCrlf _
				 & "Computer: " & CStr(Computer) & vbCrlf _
				 & "Description: " & CStr(Description) & vbCrlf _
				 & "AgtMsg :" & CStr(varAgtMsg) & vbCrlf _
				 & "varAgtError: " & CStr(varAgtError) & vbCrlf 
				 
	NQExt.CreateEvent 40, "Return value for " & Log , AKPID, resname, 0,strLongMsg , "", 0, 0
End If
                               
                     
                   
                      AgtMsg = CStr(varAgtMsg)
                      NQTrace "Main: AgtMsg length returned from MO = " & CStr(Len(AgtMsg))
                      AgtError = CStr(varAgtError)
                      NQTrace "Main: AgtError returned from MO = " & Chr(34) & CStr(AgtError) & Chr(34) & " and number of matched events found = " & nEntriesFound

                      If nEntriesFound = -1 Then 
                              If PRM_EVENT_LOG_INACCESSIBLE = "y" Then
                                      NQTrace "Main: Error returned by this call to EventLog, skipping to next event log"
                                      strShortMsg = "Error accessing the " & Chr(34) & Log & Chr(34) & " Windows event log"
                                      strLongMsg = "An error occurred when accessing event log " & Chr(34) & Log & Chr(34) & "." & vbCrlf & vbCrlf & CStr(AgtError) 
                                      NQExt.CreateEvent PRM_SEV_LOG_INACCESSIBLE, strShortMsg, AKPID, resname, 0, strLongMsg, "", 0, 0
                                      bError = True
                                      Exit Do
                              Else
                                      NQTrace "Main: Log " & Log & " is not accessible at this time - no event being raised"
                              End If
                      End If 
               
                      If nEntriesFound = -2 Then 
                              NQTrace "Main: EventLog() returned -2, so reached group factor of " & CLng(GroupFactor) & " events and have more events to read"
                              bMoreData = TRUE 
                              nEntriesFound = CLng(GroupFactor) 
                      Else 
                              bMoreData = FALSE 
                      End If 
                       
                      If PRM_EVENT_MATCHES = "y" Then 
                              If nEntriesFound > 0 Then 

NQExt.CreateEvent 40, "bMoreData for " & Log , AKPID, resname, 0,"bMoreData: " & CStr(bMoreData) , "", 0, 0

NQExt.CreateEvent 40, "nEntriesFound for " & Log , AKPID, resname, 0,"nEntriesFound: " & CStr(nEntriesFound) , "", 0, 0


                                      If (bMoreData = True) Then
                                              ' Unique short message so that consecutive reports won't be collapsed 
                                              glngBatchNum = glngBatchNum + 1 
                                              strShortMsg = CStr(nEntriesFound) & " Windows Events from log " & Chr(34) & Log & Chr(34) & " - batch " & CStr(glngBatchNum)
                                              If PRM_XML = "y" Then
                                                      strLongMsg = CStr(GetXMLDetailHeader()) + AgtMsg + CStr(GetXMLDetailFooter())
                                              Else
                                                      strLongMsg = AgtMsg
                                              End If
                                              NQTrace "Main: Raising event with detail msg = " & CStr(strLongMsg)
                                              NQExt.CreateEvent PRM_SEVTHRESHOLD, strShortMsg, AKPID, resname, 0, strLongMsg, "", 0, 0

                                      ElseIf (nEntriesFound = 1) Then
                                              Dim EventID
                                              If PRM_XML = "y" Then
                                                      NQTrace "Main: AgtMsg = " & CStr(AgtMsg)
                                                      Dim nIDStart
                                                      Dim nIDEnd
                                                      nIDStart = InStr(AgtMsg, "<ID>")
                                                      nIDEnd = InStr(AgtMsg, "</ID>")
                                                      If ((Len(AgtMsg) > 0) And (nIDEnd > 0)) Then
                                                              Dim TmpEventID
                                                              TmpEventID = Left(AgtMsg, nIDEnd - 1)
                                                              NQTrace "Main: TmpEventID = " & Chr(34) & CStr(TmpEventID) & Chr(34)
                                                              EventID = Right(TmpEventID, Len(TmpEventID) - (nIDStart + 3))
                                                              NQTrace "Main: Parsed event ID = " & Chr(34) & CStr(EventID) & Chr(34)
                                                              strShortMsg = "Windows Event ID = " &  CStr(EventID) & " from log " & Chr(34) & Log & Chr(34)
                                                      Else
                                                              strShortMsg = "Matching Windows event found in log " & Chr(34) & Log & Chr(34)
                                                      End If

                                                      strLongMsg = CStr(GetXMLDetailHeader()) + AgtMsg + CStr(GetXMLDetailFooter())
                                              Else
                                                      If gbUseDotNetMO = True Then
                                                              ' Added new Keywords column to results with new managed object
                                                              EventID = NQExt.Item(AgtMsg, 10, Chr(9)) 
                                                      Else
                                                              EventID = NQExt.Item(AgtMsg, 9, Chr(9)) 
                                                      End If
                                                      strShortMsg = "Windows Event ID = " &  CStr(EventID) & " from log " & Chr(34) & Log & Chr(34)
                                                      strLongMsg = AgtMsg
                                              End If

                                              If glngBatchNum > 0 Then
                                                      glngBatchNum = glngBatchNum + 1 
                                                      strShortMsg = strShortMsg & " - batch " & CStr(glngBatchNum)
                                              End If

                                              NQTrace "Main: Raising event with detail msg = " & CStr(strLongMsg)
                                              NQExt.CreateEvent PRM_SEVTHRESHOLD, strShortMsg, AKPID, resname, 0, strLongMsg, "", 0, 0
                                      Else
                                              If glngBatchNum > 0 Then
                                                      glngBatchNum = glngBatchNum + 1 
                                                      strShortMsg = CStr(nEntriesFound) & " Windows Events from log " & Chr(34) & Log & Chr(34) & " - batch " & CStr(glngBatchNum)
                                              Else
                                                      strShortMsg = CStr(nEntriesFound) & " Windows Events from log " & Chr(34) & Log & Chr(34)
                                              End If

                                              If PRM_XML = "y" Then
                                                      strLongMsg = CStr(GetXMLDetailHeader()) + AgtMsg + CStr(GetXMLDetailFooter())
                                              Else
                                                      strLongMsg = AgtMsg
                                              End If
                                              NQTrace "Main: Raising event with detail msg = " & CStr(strLongMsg)
                                              NQExt.CreateEvent PRM_SEVTHRESHOLD, strShortMsg, AKPID, resname, 0, strLongMsg, "", 0, 0
                                      End If
                                
                              End If 
                              
                      End If 

                      If nEntriesFound > 0 Then
                              ' No errors, so add this iteration's match count to total for this log
                              nTotalEntriesForLog = nTotalEntriesForLog + nEntriesFound 
                              strResultDetailForLog = strResultDetailForLog + AgtMsg
                      End If

                      ' Reset Flags
                      Flags = 0
                      
              Loop ' end do while bMoreData
              
              
              ' Graphing the total number of entries, but only the first GroupFactor in details 
              If bError = False Then
                      If PRM_DATA = "y" Then 
                              If PRM_SEPARATE = "y" Then
                                       lngStreamID = Log
                                       strLegend = "New Event Log Entries from " & Log & UNITNUMBER

                                       Dim strDetailLong
                                       If PRM_XML = "y" Then
                                               strDetailLong = CStr(GetXMLDetailHeader()) + AgtMsg + CStr(GetXMLDetailFooter())
                                       Else
                                               strDetailLong = AgtMsg
                                       End If
                                       NQTrace "Main: Creating datastream with detail = " & CStr(strDetailLong)
                                       NQExt.CreateData CStr(lngStreamID), strLegend, "", resname, nTotalEntriesForLog, strDetailLong, 0, "", -1, -1, -1, 0
                              Else
                                       ' Keep track of total matches for all logs monitored, and append new detail results
                                       nTotalEntriesAll = nTotalEntriesAll + nTotalEntriesForLog
                                       DetailResultsAll = DetailResultsAll + strResultDetailForLog
                              End If

                      End If 
                      
                      '   Remember the last record number read or last query time made for next job iteration
                      If gbUseDotNetMO = True Then
                              NQTrace "Main: For log " & CStr(Log) & ", saving last record number = " & Chr(34) & CStr(lngRecNum) & Chr(34) & " and last query time = " & Chr(34) & CStr(strQueryTime) & Chr(34)
                              UpdateLRWithData Log, CStr(RECNUM_LR_NAME), CStr(lngRecNum)
                              UpdateLRWithData Log, CStr(QUERYTIME_LR_NAME), CStr(strQueryTime)

                      Else
                              NQTrace "Main: For log " & CStr(Log) & ", saving last record number = " & Chr(34) & CStr(lngRecNum) & Chr(34)
                              UpdateLRWithData Log, CStr(RECNUM_LR_NAME), CStr(lngRecNum)
                      End If
              End If

              NQTrace "Main: Done with this event log, proceeding to next one if necessary"
      Next                

      ' Save time now so we know when the last record number was stored for each log (approximate)   
      UpdateLRWithData "", CStr(RECNUM_STORETIME_LR_NAME), CStr(Now)

      ' Handle user selection to have one datastream for matches found in all monitored logs          
      If PRM_DATA = "y" Then 
              If PRM_SEPARATE = "n" Then
                       lngStreamID = "All"
                       strLegend= "New Event Log Entries" & UNITNUMBER

                       If PRM_XML = "y" Then
                               DetailResultsAll = CStr(GetXMLDetailHeader()) + DetailResultsAll + CStr(GetXMLDetailFooter())
                       End If
                       NQExt.CreateData CStr(lngStreamID), strLegend, "", resname, nTotalEntriesAll, DetailResultsAll, 0, "", -1, -1, -1, 0
              End If
      End If 

      Set objSystem = Nothing
      Set objNT = Nothing
      Set objAMWindows = Nothing

      NQTrace "Main: Exit"
End Sub 
 
 
 
 
]]>
</Script>
</ScriptDef>

