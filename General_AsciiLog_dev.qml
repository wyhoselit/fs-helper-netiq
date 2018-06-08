<KSID>
  <Type>Regular</Type>
  <Name>General_AsciiLog</Name>
  <Desc>Monitors ASCII text files for specific strings and messages logged since the last monitoring interval.</Desc>
  <Version>
    <AppManID>8.1.139.0</AppManID>
    <KSVerID>1.1</KSVerID>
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
  <Default type="interval" runmode="sched">
    <Interval>
      <Hour>0</Hour>
      <Minute>0</Minute>
      <Second>3600</Second>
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
  <Desc>Monitors ASCII text files for specific strings and messages logged since the last monitoring interval. Raises an event if the number of lines matching search criteria exceeds the threshold.</Desc>
  <Param name="FDR_EventNotification">
    <Desc>Event Notification</Desc>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_SeverityFail">
    <Desc>Event severity when job fails</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>5</Value>
    <Unit>Severity</Unit>
    <ReqInput>1</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FDR_EventNotification</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter>Severity</OldParameter>
  </Param>
  <Param name="PRM_EventMatchesFound">
    <Desc>Raise event if matches are found?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>ynYN</Range>
    <Value>y</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_EventNotification</Parent>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter>DO_EVENT</OldParameter>
  </Param>
  <Param name="PRM_SeverityMatchesFound">
    <Desc>Event severity when matches are found</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>15</Value>
    <Unit>Severity</Unit>
    <ReqInput>1</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>PRM_EventMatchesFound</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter>Severity</OldParameter>
  </Param>
  <Param name="PRM_EventNoFilesFound">
    <Desc>Raise event if no files are found?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>ynYN</Range>
    <Value>n</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_EventNotification</Parent>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter>DO_EVENT</OldParameter>
  </Param>
  <Param name="PRM_SeverityNoFilesFound">
    <Desc>Event severity when no files found</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>10</Value>
    <Unit>Severity</Unit>
    <ReqInput>1</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>PRM_EventNoFilesFound</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter>Severity</OldParameter>
  </Param>
  <Param name="PRM_EventNoMatches">
    <Desc>Raise event if no matches are found?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>ynYN</Range>
    <Value>n</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_EventNotification</Parent>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_SeverityNoMatches">
    <Desc>Event severity when no matches found</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>20</Value>
    <Unit>Severity</Unit>
    <ReqInput>1</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>PRM_EventNoMatches</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter>Severity</OldParameter>
  </Param>
  <Param name="FDR_DataCollection">
    <Desc>Data Collection</Desc>
    <ReqInput>0</ReqInput>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_Data">
    <Desc>Collect data for matches to search criteria?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>ynYN</Range>
    <Value>n</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_DataCollection</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter>DO_DATA</OldParameter>
  </Param>
  <Param name="FDR_Monitoring">
    <Desc>Monitoring</Desc>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_Directory">
    <Desc>Directory to monitor</Desc>
    <Delim>~</Delim>
    <ReqInput>1</ReqInput>
    <I_Type>I_FOLDER_SELECT</I_Type>
    <Parent>FDR_Monitoring</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_EnumDirectory">
    <Desc>Include sub-directories?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>ynYN</Range>
    <Value>n</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_Monitoring</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_FileName">
    <Desc>File name (can use wildcards *, ? and %)</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>1500</Size>
    <Value>logfile*.log</Value>
    <ReqInput>1</ReqInput>
    <Parent>FDR_Monitoring</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter>FileName</OldParameter>
  </Param>
  <Param name="PRM_DateSelection">
    <Desc>Date selection format</Desc>
    <Value><![CDATA[<none>]]></Value>
    <ReqInput>1</ReqInput>
    <I_Type><![CDATA[I_COMBOBOX("<none>","MMDDYY","MMDDYYYY","YYMMDD","YYYYMMDD","DDMMYY","DDMMYYYY")]]></I_Type>
    <Parent>FDR_Monitoring</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_SearchPattern">
    <Desc>Search patterns (separate by comma)</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>32000</Size>
    <ReqInput>1</ReqInput>
    <Parent>FDR_Monitoring</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter>Find</OldParameter>
  </Param>
  <Param name="PRM_ThresholdUsage">
    <Desc>Threshold - Maximum number of matching lines</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>99999</Max>
    <Value>0</Value>
    <Unit>Lines</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FDR_Monitoring</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter>TH_USAGE</OldParameter>
  </Param>
  <Param name="PRM_CaseSensitive">
    <Desc>Enforce case-sensitive match?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>ynYN</Range>
    <Value>n</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_Monitoring</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter>CaseSensitive</OldParameter>
  </Param>
  <Param name="PRM_LiteralMatch">
    <Desc>Require literal match?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>n</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_Monitoring</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter>LiteralMatch</OldParameter>
  </Param>
  <Param name="PRM_ScanWholeFileFirst">
    <Desc>Scan entire file on first iteration?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>ynYN</Range>
    <Value>n</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_Monitoring</Parent>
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

<AdvanceConfig></AdvanceConfig>

<ScriptDef>
  <Script language="VBScript">
<![CDATA[
'### Please do not remove the following comments.
'### Version string added by setQMLVersion.exe during build process.
'### Copyright (c) 2017 NetIQ Corporation. All rights reserved.
'### VERSION: 8.1.139.0



Const cstrKSType = "File System"
Const cstrKSName = "General_AsciiLog"
Const cstrApplicationName = "NT"
Const cstrACType = "General"
Const cstrDataLegend = "Number of Matching Lines in File"
Const cstrUnits = "Lines"
Const cstrDataGUID = "{317EBFCE-DF25-4ABD-8016-298B61033239}"
Const cstrTic = "'"
Const cstrQuo = """"
Const cstrNTMachineFolderObject = "NT_MachineFolder = "
Const clngLegendLength = 95
Const cstrMOVerPerfImprovement = "7.8.136" ' Changes made to parse on comma-separated search strings to provide performance boost
Const cstrMOVerInterfaceChange = "7.8.15"  ' New interface in MO for monitoring files greater than 2GB
Const cstr7Dot6 = "7.6.129.0"              ' Behavior change in MO to avoid reading file on first iteration but saving signature and offset
Const cintTraceLevel = 0                   ' Set to 1 for global ks tracing to the mctrace.log

' Monitoring options
Const MON_OPTS_NORMAL = 0
Const MON_OPTS_NO_MAX_SIZE = 1

' Simple class objects 
Class typeXMLRowData
  Public strStyle
  Public strData
End Class

Class typeNQCommon
  Public DataTypeRaw
  Public ACName
  Public ACValue
End Class


Private gstrNQCommon ' Type typeNQCommon
Private gobjNTMO
Private gobjNTSystem
Private gobjNQCommon
Private gobjFileSys
Private gobjWShell
Private gbInitializeFail
Private gbDeleteFileAfterEvent
Private gbFoundSomeFiles
Private gstrDirectory
Private gstrFileName
Private glngLegendLength
Private gbUseAsciiLogEx
Private gbUseAsciiLogMultiEx
Private gbIsVersion76orLater
Private glngMonitoringOptions
Private glngJobID
Private glngJobIter
Private gstrResultsFile

' Keep track of all files we searched during the current job iteration
' and the hashes used in local repository identifiers, as we need to cleanup
' unused ones in the repository
Private garyFilesSearched() ' String array
Private glngFilesSearched
Private garyHashesUsed()    ' String array
Private glngHashesUsed


' Turn on QTrace debugging on KS level
Sub NQTrace(strMessage)
  If cintTraceLevel > 0 Then
      If Len(strMessage) < 150 Then
          NQExt.QTrace "General_AsciiLog - " & strMessage & "                                                           "
      Else
          NQExt.QTrace "General_AsciiLog - " & strMessage & "                      "
      End If
  End If
End Sub


Function ConvertYNtoBool(strYN)
  Select Case LCase(strYN)
      Case "y"
          ConvertYNtoBool = True
      Case Else
          ConvertYNtoBool = False
  End Select
End Function


Function ConvertYNToYesNo(strYN)
  Select Case LCase(strYN)
      Case "y"
          ConvertYNToYesNo = "Yes"
      Case Else
          ConvertYNToYesNo = "No"
  End Select
End Function


Function GetPathFromFullFilePath(ByVal strFileName)
      If Mid(strFileName, Len(strFileName), 1) = "\" Then
              strFileName = Mid(strFileName, 1, Len(strFileName) - 1)
      End If

      Dim p
      p = InStrRev(strFileName, "\")
      If p > 1 Then
              GetPathFromFullFilePath = Left(strFileName, p - 1)
      Else
              GetPathFromFullFilePath = strFileName
      End If
End Function

Function GetLogicalDriveFromPath(ByVal strPath)
      GetLogicalDriveFromPath = NQExt.Item(strPath, 1, "\")
End Function


' GetLastDirFromPath: Assumes filname is part of path here
Function GetLastDirFromPath(ByVal strPath)
      Dim lngDirs
      lngDirs = NQExt.ItemCount(strPath, "\")
      GetLastDirFromPath = NQExt.Item(strPath, lngDirs - 1, "\")
End Function

Function GetRootDirFromPath(ByVal strPath)
      Dim lngDirs
      lngDirs = NQExt.ItemCount(strPath, "\")
      GetRootDirFromPath = NQExt.Item(strPath, 2, "\")
End Function

Function GetFileNameFromPath(ByVal strPath)
      Dim lngDirs
      lngDirs = NQExt.ItemCount(strPath, "\")
      GetFileNameFromPath = NQExt.Item(strPath, lngDirs, "\")
End Function

Function IsFullPathName(ByVal strPath)
      If Len(GetLogicalDriveFromPath(strPath)) > 0 And Len(GetRootDirFromPath(strPath)) > 0 And Len(GetFileNameFromPath(strPath)) > 0 Then
              IsFullPathName = True
      Else
              IsFullPathName = False
      End If
End Function


Function TrimCharacter(strTrimString, strStringToTrim)
      Dim lngStringLength

      If Len(strTrimString) >= 2 Then
              lngStringLength = Len(strTrimString)
      Else
              lngStringLength = 2
      End If

      ' Remove any leading characters
      Do While Mid(strTrimString, 1, 1) = strStringToTrim
              strTrimString = Mid(strTrimString, 2, lngStringLength - 1)
              lngStringLength = lngStringLength - 1
      Loop

      ' Remove any trailing characters
      Do While Mid(strTrimString, lngStringLength, 1) = strStringToTrim
              strTrimString = Mid(strTrimString, 1, lngStringLength - 1)
              lngStringLength = lngStringLength - 1
      Loop

      TrimCharacter = strTrimString
End Function


Function GetNumberOfDirectoriesFromPath(ByVal strPath)
      strPath = TrimCharacter(strPath, "\")
      GetNumberOfDirectoriesFromPath = NQExt.ItemCount(strPath, "\") - 1
End Function


Function GetAbridgedFilePath(ByVal strPath, ByVal lngMaxLength)
      Dim strLogicalDrive
      Dim strRootDir
      Dim strLastDir
      Dim strFileName
      Dim strDirectory
      Dim lngBaseLength
      Dim lngFolder

      strLogicalDrive = GetLogicalDriveFromPath(strPath)
      strRootDir = GetRootDirFromPath(strPath)

      If GetNumberOfDirectoriesFromPath(strPath) <= 2 Then
              strLastDir = ""
      Else
              strLastDir = GetLastDirFromPath(strPath) & "\"
      End If

      strFileName = GetFileNameFromPath(strPath)
      lngBaseLength = Len(strLogicalDrive & "\") + Len(strRootDir & "\") + Len(strLastDir) + Len(strFileName)
      lngFolder = 3

      If strRootDir = strFileName Then
              GetAbridgedFilePath = strLogicalDrive & "\" & strFileName
      Else
              If NQExt.ItemCount(strPath, "\") > lngFolder Then
                      Do While lngFolder <= NQExt.ItemCount(strPath, "\") - 2
                              If (lngBaseLength + Len(strDirectory & "\") + Len(NQExt.Item(strPath, lngFolder, "\") & "\")) <= lngMaxLength Then
                                      strDirectory = AppendString(strDirectory, NQExt.Item(strPath, lngFolder, "\"), "\")
                                      lngFolder = lngFolder + 1
                              Else
                                      strDirectory = AppendString(strDirectory, "\...", "")
                                      Exit Do
                              End If
                      Loop
              End If
              
                              
              If (strDirectory <> "") Then                    
                      GetAbridgedFilePath = strLogicalDrive & "\" & strRootDir & "\" & strDirectory & "\" & strLastDir & strFileName
              Else
                      GetAbridgedFilePath = strLogicalDrive & "\" & strRootDir & "\" & strLastDir & strFileName
              End If
              
      End If
End Function


Function DeleteFile(Byval strFileName, Byref strErrorMessage)
      On Error Resume Next 'OK
      If gobjFileSys.FileExists(strFileName) Then
              gobjFileSys.DeleteFile strFileName, True
      End If

      If Not Err.Number = 0 Then
              strErrorMessage = Err.Description
              DeleteFile = False
      Else
              DeleteFile = True
      End If
      On Error Goto 0
End Function


Function GetDynamicLegendXML(strKSName, strApplication, strACType, strObjectName, strObjectInfo, _
                              strFullPathObjectName, strFullPathDelim, strDescription, strUnit)

      Dim strTemp

      strTemp = "<?xml version=""1.0""?>"                                                                                                             & _
                              "<APPMANAGER>"                                                                                                          & _
                                      "<LEGENDDETAIL>"                                                                                                & _
                                              "<ORIGINKSNAME>"                & strKSName                     & "</ORIGINKSNAME>"                     & _
                                              "<APPLICATION>"                 & strApplication                & "</APPLICATION>"                      & _
                                              "<ACTYPE>"                      & strACType                     & "</ACTYPE>"                           & _
                                              "<DESCRIPTION>"                 & strDescription                & "</DESCRIPTION>"                      & _
                                              "<OBJECTINFO>"                  & strObjectInfo                 & "</OBJECTINFO>"                       & _
                                              "<OBJECTNAME>"                  & strObjectName                 & "</OBJECTNAME>"                       & _
                                              "<FULLPATHOBJECTNAME>"          & strFullPathObjectName         & "</FULLPATHOBJECTNAME>"               & _
                                              "<FULLPATHDELIM>"               & strFullPathDelim              & "</FULLPATHDELIM>"                    & _
                                              "<UNIT>"                        & strUnit                       & "</UNIT>"                             & _
                                      "</LEGENDDETAIL>"                                                                                               & _
                              "</APPMANAGER>"

      GetDynamicLegendXML = strTemp
End Function


Sub DoEvent(Byref strDoEvent, strEventType, strShortMessage, strDetailMessage, intSev, strAction, strResourceName)
  DoEventDeleteFile strDoEvent, strEventType, strShortMessage, strDetailMessage, intSev, strAction, strResourceName, False
End Sub

Sub DoEventDeleteFile(Byref strDoEvent, strEventType, strShortMessage, strDetailMessage, intSev, strAction, strResourceName, bDeleteFile)
  Dim lngMessageType
  Dim strSeparator
  Dim lngDeleteFile
  Dim strErrorMessage
      
  NQTrace "DoEventDeleteFile: Enter"    

      If ConvertYNtoBool(strDoEvent) Then
              lngMessageType = 0
              lngDeleteFile = 0

              On Error Resume Next 'OK
              If gobjFileSys.FileExists(strDetailMessage) Then
                      If Not Err.Number = 0 Then
                              lngMessageType = 0
                      Else
                              NQTrace "DoEventDeleteFile: Detail file exists (setting lngMessageType = 1) = " & strDetailMessage
                              lngMessageType = 1

                              If CBool(bDeleteFile) Then
                                      NQTrace "DoEventDeleteFile: Setting lngDeleteFile to 1 to delete it here"
                                      lngDeleteFile = 1
                              Else
                                      NQTrace "DoEventDeleteFile: Leaving lngDeleteFile == 0 since data collection is on"
                              End If
                      End If
              End If
              On Error Goto 0

              If Len(strEventType) = 0 Then
                      strSeparator = ""
              Else
                      strSeparator = ": "
              End If

              ' For debug purposes
              'NQTrace "DoEventDeleteFile: Copying off results file " & Chr(34) & strDetailMessage & Chr(34) & " to " & Chr(34) & gstrResultsFile & Chr(34)
              'gobjFileSys.CopyFile strDetailMessage, gstrResultsFile

              NQTrace "DoEventDeleteFile: Creating event with event detail => " & strDetailMessage
              NQExt.CreateEvent intSev, strEventType & strSeparator & strShortMessage, strAction, strResourceName, 0.0, strDetailMessage, "", 0, lngMessageType, lngDeleteFile

              NQExt.NQSleep(100)
              If lngDeleteFile = 1 Then
                      If Not DeleteFile(strDetailMessage, strErrorMessage) Then
                              NQTrace "DoEventDeleteFile: WARNING: The temporary file " & cstrQuo & strDetailMessage & cstrQuo & " could not be deleted.  The error message returned is " & strErrorMessage & "."
                      Else
                              NQTrace "DoEventDeleteFile: The temporary file " & cstrQuo & strDetailMessage & cstrQuo & " was deleted successfully."
                      End If
              End If
      End If
      
      NQTrace "DoEventDeleteFile: Exit"    
End Sub

Function GetSchemaXML(strDetailMessage)
      Dim strXML
      Dim strLine
      Dim fileHandle
      Dim fileStream
      Dim lngPosBeginning
      Dim lngPosEnd
      Dim bMessageInFile

      On Error Resume Next 'OK
      BuildXMLHeader strXML, False

      If gobjFileSys.FileExists(strDetailMessage) Then
              If Not Err.Number = 0 Then
                      bMessageInFile = False
              Else
                      bMessageInFile = True
              End If
      End If

      If bMessageInFile Then
              Set fileHandle = gobjFileSys.GetFile(strDetailMessage)
              Set fileStream = fileHandle.OpenAsTextStream()
              If Err.Number = 0 Then
                      Do While Not fileStream.AtEndOfStream
                              If Err.Number = 0 Then
                                      strLine = fileStream.ReadLine()

                                      If InStr(strLine, "<CDEF>") > 0 Or InStr(strLine, "<TABLE NAME") > 0 Then
                                              strXML = AppendString(strXML, strLine, "")
                                      End If
                              Else
                                      Exit Do
                              End If
                      Loop
              Else
                      GetSchemaXML = strDetailMessage
              End If
              fileStream.Close()
              Set fileStream = Nothing
              Set fileHandle = Nothing
      Else
              lngPosBeginning = InStr(UCase(strDetailMessage), "<TABLE NAME")
              lngPosEnd = InStr(UCase(strDetailMessage), "<R>") - lngPosBeginning
              strXML = AppendString(strXML, Mid(strDetailMessage, lngPosBeginning, lngPosEnd), "")
      End If

      strXML = Trim(strXML)
      CloseXMLTable strXML, False
      BuildXMLFooter strXML, False
      GetSchemaXML = strXML

      On Error Goto 0

End Function



Sub DoData(Byref strDoData, strDataType, strLegend, dblDataPoint, strDescription, strUnit, _
            strDetailMessage, strResourceName)

  Dim lngMessageType
  Dim strSeparator
  Dim strDynamicLegendXML
  Dim strXMLSchema
  Dim strStreamID
  Dim strErrorMessage
  Dim strRowsOnly
      
  NQTrace "DoData: Enter"    
  If ConvertYNtoBool(strDoData) Then
      NQTrace "DoData: Data collection is turned on"
      lngMessageType = 0
              
      On Error Resume Next 'OK
      If gobjFileSys.FileExists(strDetailMessage) Then
          If Not Err.Number = 0 Then
                  NQTrace "DoData: Temp file with detailed msg does not exist, so setting lngMessageType to 0"
                  lngMessageType = 0
          Else
                  NQTrace "DoData: Temp file with detailed msg exists, so setting lngMessageType to 1"
                  lngMessageType = 1
          End If
          strRowsOnly = strDetailMessage
      Else
          strRowsOnly = strDetailMessage      
      End If


      NQTrace "DoData: strDetailMessage (results file) = " & Chr(34) & strDetailMessage & Chr(34)

      On Error Goto 0

      If Len(strDataType) = 0 Then
              strSeparator = ""
      Else
              strSeparator = " - "
      End If

      strDynamicLegendXML = GetDynamicLegendXML(cstrKSName, cstrApplicationName, cstrACType, strResourceName, NQExt.Item(strLegend, 1, "*"), "", "", strDescription, strUnit)
      strXMLSchema = GetSchemaXML(strDetailMessage)
      strStreamID = NQExt.Item(strLegend, 1, "*") & "_" & NQExt.Item(strLegend, 2, "*")
      strLegend = strDataType & strSeparator & "Instances of " & cstrQuo & NQExt.Item(strLegend, 1, "*") & cstrQuo & " in " & GetAbridgedFilePath(NQExt.Item(strLegend, 2, "*"), glngLegendLength)

      NQTrace "DoData: Calling CreateData for strStreamID = " & strStreamID & ", strLegend = " & strLegend & ", with data point = " & CStr(dblDataPoint)
      NQext.CreateData strStreamID, strLegend, strDynamicLegendXML, strResourceName, dblDataPoint, strRowsOnly, lngMessageType, strXMLSchema,,,, 1

      NQExt.NQSleep(100)
      If lngMessageType = 1 Then
              If Not DeleteFile(strDetailMessage, strErrorMessage) Then
                      NQTrace "DoData: WARNING: The temporary file " & cstrQuo & strDetailMessage & cstrQuo & " could not be deleted.  The error message returned is " & strErrorMessage & "."
              Else
                      NQTrace "DoData: The temporary file " & cstrQuo & strDetailMessage & cstrQuo & " was deleted successfully."
              End If
      End If
  End If
  
  NQTrace "DoData: Exit"    
End Sub


Function Replace(strString, strFind, strReplace)
      Dim lngPos
      Dim strNewString

      strNewString = strString
      lngPos = InStr(1, strNewString, strFind)

      Do While lngPos > 0
              strNewString = Mid(strNewString, 1, lngPos - 1) & strReplace & Mid(strNewString, lngPos + Len(strFind))
              lngPos = InStr(lngPos + Len(strReplace), strNewString, strFind)
      Loop

      Replace = strNewString
End Function


Function GetRandomString(lngCharacters)
      Dim strTemp
      Dim I

      Randomize
      strTemp = ""
      For I = 1 To lngCharacters
              strTemp = strTemp & Chr(Int(26 * Rnd + 65))
      Next

      GetRandomString = strTemp
End Function


Function CreateFile(Byref strFileName)
      Dim tempDir
      Dim textFile

      tempDir = gobjWShell.ExpandEnvironmentStrings("%TEMP%")

      If tempDir = "" Then
              gstrResultsFile = "ResultsXML_" & glngJobID & "_Iteration" & glngJobIter & ".xml"
      Else
              gstrResultsFile = tempDir & "\ResultsXML_" & glngJobID & "_Iteration" & glngJobIter & ".xml"
      End If


      On Error Resume Next 'OK

      Do While gobjFileSys.FileExists(strFileName) Or Len(strFileName) = 0
              strFileName = tempDir & "\" & GetRandomString(15) & ".xml"
      Loop

      ' 8 = for append, True = create
      Set textFile = gobjFileSys.OpenTextFile(strFileName, 8, True)
      textFile.Close()
      Set textFile = Nothing

      If Err.Number = 0 Then
              NQTrace "CreateFile: File created successfully: " & strFileName
              CreateFile = True
      Else
              NQTrace "CreateFile: File could not be created: " & strFileName
              CreateFile = False
      End If
      On Error Goto 0
End Function


Sub AppendFile(strFileName, strMessage)
      Dim textFile 
      On Error Resume Next 'OK
      Set textFile = gobjFileSys.OpenTextFile(strFileName, 8, True)
      textFile.WriteLine(strMessage)
      textFile.Close() 
      Set textFile = Nothing
      On Error Goto 0
End Sub


Sub BuildXMLHeader(Byref strDetailMessage, bWriteXMLToFile)
      Dim strTemp
      Dim strFileName

      strTemp = "<?xml version='1.0'?>" & "<APPMANAGER>" & "<DATADETAIL>"

      If bWriteXMLToFile Then
              If CreateFile(strFileName) Then
                      strDetailMessage = strFileName
                      AppendFile strDetailMessage, strTemp
              Else
                      strDetailMessage = AppendString(strDetailMessage, strTemp, "")
              End If
      Else
              strDetailMessage = strTemp
      End If
End Sub


Sub CreateXMLColumns(Byref arystrColumns) 'Byval strColumnName, Byval strColumnAttribute)

      ReDim arystrColumns(1, 1)
      arystrColumns(0, 0) = "File Name"
      arystrColumns(0, 1) = gstrNQCommon.ACName

      arystrColumns(1, 0) = "Matching Lines"
      arystrColumns(1, 1) = gstrNQCommon.ACValue

End Sub


Function BuildXMLColumnDefinition(arystrColumns)

      Dim strTemp
      Dim I

      strTemp = "<CDEF>"

      For I = LBound(arystrColumns, 1) To UBound(arystrColumns, 1)
              strTemp = strTemp & "<C" & CStr(I) & " NAME='" & arystrColumns(I, 0) & "' TYPE='String'"

              If UCase(arystrColumns(I, 1)) = "ACNAME" Or UCase(arystrColumns(I, 1)) = "ACVALUE" Then
                      strTemp = strTemp & " " & arystrColumns(I, 1) & "=" & cstrTic & "True" & cstrTic
              End If

              strTemp = strTemp & "/>"
      Next

      BuildXMLColumnDefinition = strTemp & "</CDEF>"

End Function


Sub BuildXMLTableDefinition(strTitle, strGUID, strDescription, arystrColumns, bFreeFormat, strDetailMessage, bWriteXMLToFile)
      Dim strTemp
      Dim I

      'Note: The TABLE NAME must be unique.  If an EXTENDEDNAME is supplied, it will override the TITLE, so we will make the DESCRIPTION be the title as well.  This will cause the resulting format to be <DESCRIPTION>:<EXTENDEDNAME>.
      strTemp = "<TABLE NAME=" & cstrQuo & cstrKSName & cstrQuo & " UUID=" & cstrQuo & strGUID & cstrQuo

      If bFreeFormat Then
              strTemp = strTemp & " FORMAT='free'>"
      Else
              strTemp = strTemp & " DESCRIPTION=" & cstrQuo & strDescription & cstrQuo & ">"
      End If

      strTemp = strTemp & " <EXTENDEDNAME>" & strTitle & "</EXTENDEDNAME>"
      strTemp = strTemp & BuildXMLColumnDefinition(arystrColumns)

      If bWriteXMLToFile Then
              AppendFile strDetailMessage, strTemp
      Else
              strDetailMessage = strDetailMessage & strTemp
      End If
End Sub

Sub ClearRow(Byref arystrRows)
      Dim I
      For I = 0 To UBound(arystrRows)
              arystrRows(I).strData = ""
              arystrRows(I).strStyle = ""
      Next
End Sub


Sub BuildXMLRow(ByRef arystrFields, ByRef strDetailMessage, bWriteXMLToFile)
      BuildXMLRowDataType arystrFields, strDetailMessage, bWriteXMLToFile, ""
End Sub

Sub BuildXMLRowDataType(ByRef arystrFields, ByRef strDetailMessage, bWriteXMLToFile, strRowDataType)

      Dim strTemp
      Dim I
      Dim strValue

      strTemp = "<R>"

      For I = LBound(arystrFields) To UBound(arystrFields)
              If Len(arystrFields(I).strData) > 0 Then
                      strValue = arystrFields(I).strData

                      If Len(Trim(strRowDataType)) > 0 Then
                              strRowDataType = " " & Trim(strRowDataType)
                      End If

                      strTemp = strTemp & "<C" & CStr(I) & strRowDataType & ">" & strValue & "</C" & CStr(I) & ">"
              End If
      Next

      strTemp = strTemp & "</R>"

      If bWriteXMLToFile Then
              AppendFile strDetailMessage, strTemp
      Else
              strDetailMessage = AppendString(strDetailMessage, strTemp, "")
      End If

      ClearRow arystrFields
End Sub


Sub CloseXMLTable(strDetailMessage, bWriteXMLToFile)
      Dim strTemp
      strTemp = "</TABLE>"

      If bWriteXMLToFile Then
              AppendFile strDetailMessage, strTemp
      Else
              strDetailMessage = AppendString(strDetailMessage, strTemp, "")
      End If
End Sub


Sub BuildXMLFooter(strDetailMessage, bWriteXMLToFile)
      Dim strTemp
      strTemp = "</DATADETAIL>" & "</APPMANAGER>"

      If bWriteXMLToFile Then
              AppendFile strDetailMessage, strTemp
      Else
              strDetailMessage = AppendString(strDetailMessage, strTemp, "")
      End If
End Sub


Sub AddFooterRow(arystrRows, Byref strDetailMessage, Byval strStyle)
      Dim I
      For I = 0 To UBound(arystrRows)
              arystrRows(I).strStyle = strStyle
      Next

      BuildXMLRow arystrRows, strDetailMessage, True
End Sub


Function AppendString(strToAppend, strToString, strDelimiter)
      ' If there is nothing to append, simply don't append anything...
      If Len(strToString) > 0 Then
              ' Check to see whether a delimiter is appropriate, which depends on whether the strToAppend already has data in it or not...
              If Len(strToAppend) = 0 Then
                      AppendString = strToString
              Else
                      AppendString = strToAppend & strDelimiter & strToString
              End If
      Else
              AppendString = strToAppend
      End If
End Function



' CompVal: this function does a string compare and is used to compare two version strings, 
' indicating which one is greater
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


Function GetHashFromString(ByVal strKey)
  Dim  strHash
  strHash = ""

  On Error Resume Next 'OK

  strHash = gobjNQCommon.HashStringSHA1(strKey)
  If Err.Number = 0 Then
      GetHashFromString = strHash
  Else
      GetHashFromString = ""
      NQTrace "GetHashFromString: Error occurred fetching hash for string => " & strKey & ", Desc: " & Err.Description
  End If
  
  On Error GoTo 0

End Function




' RetrieveData: returns value requested from agent local repository, returns bool
Function RetrieveData(strName, _   
                    ByRef Value,   _ 
                    strConversion, _
                    bUseJobID,     _
                    bRestrictWildcards)

      Dim strValue
      Dim bOK
      NQTrace "RetrieveData: Enter"

      If CBool(bRestrictWildcards) Then
              strName = Replace(strName, "*", "<asterisk>")
      End If

      If bUseJobID Then
              strName = CStr(NQExt.GetJobID()) & "_" & strName
      End If

      NQTrace "RetrieveData: Retrieving value for string - " & strName
      strValue = ""
      bOK = NQExt.DictionaryRetrieveValue(strName, strValue)
      If strValue = "" Then
              If glngJobIter = 1 Then
                      NQTrace "RetrieveData: Retrieval of data failed, but this is expected since 1st job iteration"
              Else
                      NQTrace "RetrieveData: Error - Retrieval of data failed (not expected on this iteration)"
              End If
              RetrieveData = False
      Else
              On Error Resume Next 'OK

              Select Case LCase(strConversion)
                      Case "integer"
                              Value = CInt(strValue)
                      Case "boolean"
                              Value = CBool(strValue)
                      Case "long"
                              Value = CLng(strValue)
                      Case "double"
                              Value = CDbl(strValue)
                      Case "date"
                              Value = CDate(strValue)
                      Case "string"
                              Value = CStr(strValue)
              End Select

              If Not Err.Number = 0 Then
                      DoEvent "y", "Job Failure", "Unable to retrieve data from the data dictionary", _
                              "Unable to convert the data from string to" & vbCrLf & _
                              "to " & strConversion & ".", _
                              PRM_SeverityFail, AKPID, cstrNTMachineFolderObject & NT_MachineFolder
                      RetrieveData = False
              Else
                      RetrieveData = True
              End If

              On Error GoTo 0
      End If
      
      NQTrace "RetrieveData: Exit"
End Function



Sub StoreData(strName, _
            strValue, _ 
            bUseJobID, _ 
            bRestrictWildcards)

      Dim intErrorCount
      
      NQTrace "StoreData: Enter with name = " & strName
      intErrorCount = 0

      If CBool(bRestrictWildcards) Then
              strName = Replace(strName, "*", "<asterisk>")
      End If

      If bUseJobID Then
              strName = CStr(NQExt.GetJobID()) & "_" & strName
      End If

      NQTrace "StoreData: Storing data in identifier = " & strName

      Do While (Not NQExt.DictionaryInsertValue(strName, strValue) = 0)
              NQTrace "StoreData: Error - unable to store this data in the dictionary"
              If intErrorCount > 3 Then
                      DoEvent "y", "Job Failure", "Unable to store data in the data dictionary", _
                                              "Data is stored in the data dictionary (local database)" & vbCrLf & _
                                              "so that the data is available after job, agent, and" & vbCrLf & _
                                              "even server restarts." & vbCrLf & vbCrLf & _
                                              "However, this job was unable to successfully write" & vbCrLf & _
                                              "to the data dictionary.  This could be due to several" & vbCrLf & _
                                              "problems including (but not limited to):" & vbCrLf & _
                                              "* Low disk space on the logical disk where the AppManager" & vbCrLf & _
                                              "  agent is installed (c:\, by default)." & vbCrLf & _
                                              "* Missing or corrupt local repository." & vbCrLf & _
                                              "* The data to be written could not be formatted" & vbCrLf & _
                                              "  correctly to be stored in the data dictionary." & vbCrLf & _
                                              "* The data may be too large to fit in the data dictionary." & vbCrLf & vbCrLf & _
                                              "The value the job was attempting to store was:" & vbCrLf & _
                                              strName & " = " & strValue, _
                                              PRM_SeverityFail, AKPID, cstrNTMachineFolderObject & NT_MachineFolder
                      intErrorCount = 0
                      Exit Do
              Else
                      NQExt.NQSleep(500)
                      intErrorCount = intErrorCount + 1
              End If
      Loop
      
      NQTrace "StoreData: Exit"
End Sub



Function ReplaceSpecialXMLCharacters(Byval strString)
      'Note, the order of these replacements is important.  Do not change the order or else the XML parsing will yield unexpected results.
      strString = Replace(strString,  "&",            "&amp;")
      strString = Replace(strString,  ">",            "&gt;")
      strString = Replace(strString,  "<",            "&lt;")
      strString = Replace(strString,  cstrTic,        "&apos;")
      strString = Replace(strString,  cstrQuo,        "&quot;")

      ReplaceSpecialXMLCharacters = strString
End Function



Sub GetConfigFooter(Byref strDetailMessage, ByRef strSearchString)

      Dim arystrRows(1)

      Set arystrRows(0) = New typeXMLRowData
      Set arystrRows(1) = New typeXMLRowData 

      arystrRows(0).strData = "Threshold for matching lines"
      arystrRows(1).strData = CStr(PRM_ThresholdUsage)
      AddFooterRow arystrRows, strDetailMessage, ""

      arystrRows(0).strData = "Directory to monitor"
      arystrRows(1).strData = ReplaceSpecialXMLCharacters(PRM_Directory)
      AddFooterRow arystrRows, strDetailMessage, ""

      arystrRows(0).strData = "Include sub-directories?"
      arystrRows(1).strData = ConvertYNToYesNo(PRM_EnumDirectory)
      AddFooterRow arystrRows, strDetailMessage, ""

      arystrRows(0).strData = "File name"
      arystrRows(1).strData = ReplaceSpecialXMLCharacters(PRM_FileName)
      AddFooterRow arystrRows, strDetailMessage, ""

      arystrRows(0).strData = "Date selection format"
      arystrRows(1).strData = ReplaceSpecialXMLCharacters(PRM_DateSelection)
      AddFooterRow arystrRows, strDetailMessage, ""

      arystrRows(0).strData = "Search pattern(s)"
      arystrRows(1).strData = ReplaceSpecialXMLCharacters(strSearchString)
      AddFooterRow arystrRows, strDetailMessage, ""

      arystrRows(0).strData = "Case sensitive?"
      arystrRows(1).strData = ConvertYNToYesNo(PRM_CaseSensitive)
      AddFooterRow arystrRows, strDetailMessage, ""

      arystrRows(0).strData = "Require literal match?"
      arystrRows(1).strData = ConvertYNToYesNo(PRM_LiteralMatch)
      AddFooterRow arystrRows, strDetailMessage, ""

      arystrRows(0).strData = "Scan entire file on first iteration?"
      arystrRows(1).strData = ConvertYNToYesNo(PRM_ScanWholeFileFirst)
      AddFooterRow arystrRows, strDetailMessage, ""

      Set arystrRows(0) = Nothing 
      Set arystrRows(1) = Nothing 

End Sub



Sub FindInFile(strFileName, strSearchString, strDelimiter, strCaseSensitive, strLiteralMatch)

      Dim dblResult
      Dim dblTotalResult
      Dim lngErrorCode
      Dim varErrorCode
      Dim strAgtDetail
      Dim varAgtDetail
      Dim strCreateEvent
      Dim strEventMessage
      Dim intSeverity

      Dim strErrorMessage
      Dim varErrorMessage

      Dim lngFileCreateTime
      Dim lngPrevFileCreateTime
      Dim lngPrevFileModTime

      Dim strPreviousOffset
      Dim strFinalOffset
      Dim strFinalCreateTime
      Dim strFinalModTime

      Dim varFinalOffset
      Dim varFinalFileCreateTime
      Dim varFinalFileModTime

      Dim lngFileLength1
      Dim lngFileLength2
      Dim I ' Long
      Dim J ' Long
      Dim strSearch
      Dim arystrRows(1) ' typeXMLRowData
      Dim strTitle
      Dim strDescription
      Dim arystrColumns() ' String array
      Dim strDetailMessage
      Dim lngPos
      Dim strErrorString
      Dim strDictName
      Dim strFileFromMO
      Dim fileHandleFromMO ' File handle object
      Dim lngFileNum
      Dim strReadFromFile
      Dim lngLineCount
      Dim strDigitalSignature
      Dim lngNumSearchStrings
      Dim strFirstSearchString
      Dim strCurrentSearchString

      CreateXMLColumns arystrColumns
      strTitle = "Lines Matching Search Criteria"
      strDescription = ReplaceSpecialXMLCharacters(gstrFileName)
      gbFoundSomeFiles = True

      NQTrace "FindInFile: Enter with filename = " & strFileName & " and search string(s) = " & Chr(34) & strSearchString & Chr(34)

      ' ENG259245 - keep track of the files we are actually looking for during this job iteration
      glngFilesSearched = glngFilesSearched + 1
      Redim Preserve garyFilesSearched(glngFilesSearched - 1)
      garyFilesSearched(glngFilesSearched - 1) = strFileName
      NQTrace "FindInFile: We have now searched " & CStr(glngFilesSearched) & " files during this job iteration."

      ' How many search strings has user specified?
      If (strLiteralMatch = "y") Then
              lngNumSearchStrings = 1
      Else
              lngNumSearchStrings = NQExt.ItemCount(strSearchString, strDelimiter)
      End If


      ' If searching for multiple strings and using recent version of WinOS MO (7.8.60 or later),
      ' do an all-in-one search - pass all search strings in and read the file once, greatly improving performance
      If (gbUseAsciiLogMultiEx = True) And (lngNumSearchStrings > 1) Then

              NQTrace "FindInFile: User searching with multiple strings => " & Chr(34) & strSearchString & Chr(34)
              strCreateEvent   = ""
              strEventMessage  = ""
              strDetailMessage = ""
              strDigitalSignature = ""
              intSeverity = 0

              ' Use first word in list of multiple search strings for storing data dictionary items
              strFirstSearchString = NQExt.Item(strSearchString, 1, strDelimiter)
              NQTrace "FindInFile: Using string " & Chr(34) & strFirstSearchString & Chr(34) & " for getting dictionary hash"
              
              strDictName = ""
              strDictName = GetHashFromString(strFileName & "::" & strFirstSearchString)
              If strDictName = "" Then
                      strDictName = strFileName & "::" & strFirstSearchString
              Else
                      glngHashesUsed = glngHashesUsed + 1
                      Redim Preserve garyHashesUsed(glngHashesUsed - 1)
                      garyHashesUsed(glngHashesUsed - 1) = strDictName
              End If

              If glngJobIter = 1 Then
                      ' Reset the Cursor and FileCreateTime to 0, ignoring the previously captured values 
                      ' if the user wants to scan the entire file on the first iteration
                      strPreviousOffset = "0"
                      lngPrevFileCreateTime = 0
                      lngPrevFileModTime = 0

                      If PRM_ScanWholeFileFirst = "n" Then
                              strPreviousOffset = "-1"
                      End If
                      
              Else
                      If Not RetrieveData(strDictName & "::PrevOffset", strPreviousOffset, "String", True, True) Then
                              strPreviousOffset = "0"
                      Else
                              NQTrace "FindInFile: " & strDictName & "::PrevOffset found in local repository = " & strPreviousOffset
                      End If

                      If Not RetrieveData(strDictName & "::FileCreateTime", lngPrevFileCreateTime, "Long", True, True) Then
                              lngPrevFileCreateTime = 0
                      Else
                              NQTrace "FindInFile: " & strDictName & "::FileCreateTime found in local repository = " & lngPrevFileCreateTime
                      End If
                      
                      If Not RetrieveData(strDictName & "::FileModTime", lngPrevFileModTime, "Long", True, True) Then
                              lngPrevFileModTime = 0
                      Else
                              NQTrace "FindInFile: " & strDictName & "::FileModTime found in local repository = " & lngPrevFileCreateTime
                      End If
                      
                      If Not RetrieveData(strDictName & "::DigitalSignature", strDigitalSignature, "String", True, True) Then
                              strDigitalSignature = ""
                      Else
                              NQTrace "FindInFile: " & strDictName & "::DigitalSignature found in local repository = " & strDigitalSignature
                      End If  
                                      
              End If


              ' Post WinOS 7.7 GA interface for supporting VBScript and Summit AsciiLog KSes and for putting Rx search
              ' function in one interface location
              NQTrace "FindInFile: Calling AsciiLogEx() with strFileName = " & strFileName & ", strSearchString = " & strSearchString & ", strPreviousOffset = " & strPreviousOffset
              dblTotalResult = gobjNTSystem.AsciiLogEx(strFileName, strSearchString, glngMonitoringOptions, strPreviousOffset, _
                                                       lngPrevFileCreateTime, lngPrevFileModTime, strCaseSensitive, strLiteralMatch, _
                                                       varAgtDetail, varErrorCode, varErrorMessage, varFinalOffset, strDigitalSignature, _
                                                       varFinalFileCreateTime, varFinalFileModTime)
              
              strAgtDetail = CStr(varAgtDetail)
              varAgtDetail = Empty
              NQTrace "FindInFile: AsciiLogEx() function returned matching lines => " & Chr(34) & strAgtDetail & Chr(34)
              
              lngErrorCode = CLng(varErrorCode)
              varErrorCode = Empty
              strErrorMessage = CStr(varErrorMessage)
              varErrorMessage = Empty
              strFinalOffset = CStr(varFinalOffset)
              varFinalOffset = Empty
              strFinalCreateTime = CStr(varFinalFileCreateTime)
              varFinalFileCreateTime = Empty
              strFinalModTime = CStr(varFinalFileModTime)
              varFinalFileModTime = Empty

              
              NQTrace "FindInFile: Managed object returned cursor pos = " & strFinalOffset & ", dblTotalResult (matches) = " & CStr(dblTotalResult)

              If Not lngErrorCode = 0 Then
                      ' Terminate the job.
                      strEventMessage = "An error occurred while searching file: " & strFileName
                      strDetailMessage = "The following error occurred searching file: " & strFileName & vbCrLf & vbCrLf & strErrorMessage
                      DoEvent "y", "Job Failure", strEventMessage, strDetailMessage, PRM_SeverityFail, AKPID, "NT_MachineFolder = " & NT_MachineFolder

              Else
                      ' Job completed successfully - check threshold crossing and process each search string's results
                      NQTrace "FindInFile: Managed object returned successfully, total # of matches amongst search strings = " & CStr(dblTotalResult)
                      For I = 1 To lngNumSearchStrings

                              strCurrentSearchString = NQExt.Item(strSearchString, I, strDelimiter)
                              NQTrace "FindInFile: =====>  Looking at matching lines for search string " & Chr(34) & strCurrentSearchString & Chr(34)

                              Dim strResultLine
                              Dim strMatchingLine
                              strResultLine = ""
                              strMatchingLine = ""
                              strDetailMessage = ""
                              dblResult = 0

                              Set arystrRows(0) = New typeXMLRowData
                              Set arystrRows(1) = New typeXMLRowData 

                              ' See how many matches in the results had this specific search string in it
                              BuildXMLHeader strDetailMessage, True
                              BuildXMLTableDefinition strTitle, cstrDataGUID, strDescription, arystrColumns, False, strDetailMessage, True

                              For J = 1 To NQExt.ItemCount(strAgtDetail, vbLf)
                                      If Len(Trim(NQExt.Item(strAgtDetail, J, vbLf))) > 0 Then
                                              strResultLine = NQExt.Item(strAgtDetail, J, vbLf)
                                              If InStr(strResultLine, strCurrentSearchString) > 0 Then
                                                      dblResult = dblResult + 1
                                                      arystrRows(0).strData = ReplaceSpecialXMLCharacters(strFileName)
                                                      arystrRows(1).strData = ReplaceSpecialXMLCharacters(strResultLine)

                                                      NQTrace "FindInFile: Match - calling BuildXMLRowDataType for matching " & Chr(34) & strCurrentSearchString & Chr(34) & " in result line detail => " & strResultLine
                                                      BuildXMLRowDataType arystrRows, strDetailMessage, True, gstrNQCommon.DataTypeRaw
                                              End If

                                      End If
                              Next

                              If dblResult = 0 Then
                                      ' No matches in this file for the search strings specified in the KS
                                      GetConfigFooter strDetailMessage, strCurrentSearchString
                                      CloseXMLTable strDetailMessage, True
                                      BuildXMLFooter strDetailMessage, True
                                      strCreateEvent = PRM_EventNoMatches
                                      strEventMessage = strFileName & " contains no matches for " & strCurrentSearchString
                                      intSeverity = PRM_SeverityNoMatches
                              Else
                                      ' Matches found in the file searched - need to divide up which lines contained each search string, so
                                      ' iterate through all search strings
                                      If dblResult > PRM_ThresholdUsage Then
                                              strCreateEvent = PRM_EventMatchesFound
                                              strEventMessage = "More than " & CStr(PRM_ThresholdUsage) & " instances of " & cstrQuo & strCurrentSearchString & cstrQuo & " have been found in " & strFileName
                                              intSeverity = PRM_SeverityMatchesFound
                                      End If  
                                      
                                      
                                      ' Append number of matches to XML detail already started above and then add footer
                                      arystrRows(0).strData = "Total"
                                      arystrRows(1).strData = FormatNumber(dblResult, 0)
                                      AddFooterRow arystrRows, strDetailMessage, ""
                                      GetConfigFooter strDetailMessage, strCurrentSearchString
                                      CloseXMLTable strDetailMessage, True
                                      BuildXMLFooter strDetailMessage, True
                                      
                              End If

                              On Error Resume Next 'OK
                              If gobjFileSys.FileExists(strDetailMessage) Then
                                  NQTrace "FindInFile: Before event and data creation, detailed event temp file exists: " & strDetailMessage
                              Else
                                  NQTrace "FindInFile: Before event and data creation, no temp file exists for detail results"
                              End If
                              On Error Goto 0

                              ' If we are not reading the file for search string on first iteration, do not raise events or create datastream
                              glngLegendLength = clngLegendLength - Len(strCurrentSearchString)

                              If ((PRM_ScanWholeFileFirst = "n") And (glngJobIter = 1)) Then
                                      NQTrace "FindInFile: Skipping event and data creation since not reading file on first iteration"
                              Else
                                      DoEventDeleteFile strCreateEvent, cstrKSType, strEventMessage, strDetailMessage, intSeverity, AKPID, cstrNTMachineFolderObject & NT_MachineFolder, gbDeleteFileAfterEvent

                                      NQTrace "FindInFile: Calling DoData with dblResult = " & CStr(dblResult)
                                      DoData PRM_Data, cstrKSType, strCurrentSearchString & "*" & strFileName, dblResult, _
                                                      cstrDataLegend, cstrUnits, strDetailMessage, cstrNTMachineFolderObject & NT_MachineFolder
                              End If

                              Set arystrRows(0) = Nothing
                              Set arystrRows(1) = Nothing

                              ' ENG263104: Now that we are done creating events and data collecting, remove the temp
                              ' file here to ensure that it is deleted if not done so by DoEvent or DoData
                              If Not DeleteFile(strDetailMessage, strErrorMessage) Then
                                  NQTrace "FindInFile: WARNING: The temporary file " & cstrQuo & strDetailMessage & cstrQuo & " could not be deleted.  The error message returned is " & strErrorMessage & "."
                              Else
                                  NQTrace "FindInFile: The temporary file " & cstrQuo & strDetailMessage & cstrQuo & " still existed and was successfully deleted."
                              End If


                      Next  ' Go to results for next search string

              End If  ' End if AsciiLogEx call successful
              

              ' Store the Cursor and FileCreateTime in the data dictionary
              NQTrace "FindInFile: Storing 4 data dictionary vals for file: " & CStr(strFileName) & " plus search string set: " & CStr(strSearchString)
              StoreData strDictName & "::PrevOffset", CStr(strFinalOffset), True, True
              StoreData strDictName & "::FileCreateTime", CStr(strFinalCreateTime), True, True
              StoreData strDictName & "::FileModTime", CStr(strFinalModTime), True, True
              StoreData strDictName & "::DigitalSignature", CStr(strDigitalSignature), True, True


      Else
              NQTrace "FindInFile: Single search string or backlevel MO version"
              For I = 1 To lngNumSearchStrings

                      strCreateEvent   = ""
                      strEventMessage  = ""
                      strDetailMessage = ""
                      strDigitalSignature = ""
                      intSeverity = 0
                      If strLiteralMatch = "y" Then
                              strSearch = strSearchString
                      Else
                              strSearch = NQExt.Item(strSearchString, I, strDelimiter)
                      End If
                      glngLegendLength = clngLegendLength - Len(strSearch)
                      
                      strDictName = ""
                      strDictName = GetHashFromString(strFileName & "::" & strSearch)
                      If strDictName = "" Then
                              strDictName = strFileName & "::" & strSearch
                      Else
                              glngHashesUsed = glngHashesUsed + 1
                              Redim Preserve garyHashesUsed(glngHashesUsed - 1)
                              garyHashesUsed(glngHashesUsed - 1) = strDictName
                      End If

                      If glngJobIter = 1 Then
                              ' Reset the Cursor and FileCreateTime to 0, ignoring the previously captured values 
                              ' if the user wants to scan the entire file on the first iteration
                              strPreviousOffset = "0"
                              lngPrevFileCreateTime = 0
                              lngPrevFileModTime = 0

                              If PRM_ScanWholeFileFirst = "n" And gbIsVersion76orLater = True Then
                                      strPreviousOffset = "-1"
                              End If
                              
                      Else
                              If Not RetrieveData(strDictName & "::PrevOffset", strPreviousOffset, "String", True, True) Then
                                      strPreviousOffset = "0"
                              Else
                                      NQTrace "FindInFile: " & strDictName & "::PrevOffset found in local repository = " & strPreviousOffset
                              End If

                              If Not RetrieveData(strDictName & "::FileCreateTime", lngPrevFileCreateTime, "Long", True, True) Then
                                      lngPrevFileCreateTime = 0
                              Else
                                      NQTrace "FindInFile: " & strDictName & "::FileCreateTime found in local repository = " & lngPrevFileCreateTime
                              End If
                              
                              If Not RetrieveData(strDictName & "::FileModTime", lngPrevFileModTime, "Long", True, True) Then
                                      lngPrevFileModTime = 0
                              Else
                                      NQTrace "FindInFile: " & strDictName & "::FileModTime found in local repository = " & lngPrevFileCreateTime
                              End If
                              
                              If Not RetrieveData(strDictName & "::DigitalSignature", strDigitalSignature, "String", True, True) Then
                                      strDigitalSignature = ""
                              Else
                                      NQTrace "FindInFile: " & strDictName & "::DigitalSignature found in local repository = " & strDigitalSignature
                              End If  
                                              
                      End If


                      If gbUseAsciiLogEx = False Then
                              NQTrace "FindInFile: Calling Log() with strFileName = " & strFileName & ", strSearch = " & strSearch & ", strPreviousOffset = " & strPreviousOffset
                              dblResult = gobjNTSystem.Log(strFileName, strSearch, CLng(strPreviousOffset), lngPrevFileCreateTime, strCaseSensitive, strLiteralMatch, "y", _
                                                           varAgtDetail, varErrorCode, varErrorMessage, varFinalOffset, strDigitalSignature, varFinalFileCreateTime) 'ENG222585
                      Else
                              ' Post WinOS 7.7 GA interface for supporting VBScript and Summit AsciiLog KSes and for putting Rx search
                              ' function in one interface location
                              NQTrace "FindInFile: Calling AsciiLogEx() with strFileName = " & strFileName & ", strSearch = " & strSearch & ", strPreviousOffset = " & strPreviousOffset
                              dblResult = gobjNTSystem.AsciiLogEx(strFileName, strSearch, glngMonitoringOptions, strPreviousOffset, _
                                                                  lngPrevFileCreateTime, lngPrevFileModTime, strCaseSensitive, strLiteralMatch, _
                                                                  varAgtDetail, varErrorCode, varErrorMessage, varFinalOffset, strDigitalSignature, _
                                                                  varFinalFileCreateTime, varFinalFileModTime)
                      End If
                      
                      strAgtDetail = CStr(varAgtDetail)
                      varAgtDetail = Empty
                      lngErrorCode = CLng(varErrorCode)
                      varErrorCode = Empty
                      strErrorMessage = CStr(varErrorMessage)
                      varErrorMessage = Empty
                      strFinalOffset = CStr(varFinalOffset)
                      varFinalOffset = Empty
                      strFinalCreateTime = CStr(varFinalFileCreateTime)
                      varFinalFileCreateTime = Empty
                      strFinalModTime = CStr(varFinalFileModTime)
                      varFinalFileModTime = Empty

                      Set arystrRows(0) = New typeXMLRowData
                      Set arystrRows(1) = New typeXMLRowData 
                      
                      NQTrace "FindInFile: Managed object returned cursor pos = " & strFinalOffset & ", dblResult (matches) = " & CStr(dblResult)

                      If Not lngErrorCode = 0 Then
                              ' Results are in file (over 32k in length, or another problem occurred)                 
                              strErrorString = "The complete detail data is in "

                              lngPos = InStr(1, strErrorMessage, strErrorString)
                              If Not lngPos = 0 Then
                                      strFileFromMO = Trim( Replace( Mid(strErrorMessage, lngPos + Len(strErrorString), Len(strErrorMessage) - lngPos + Len(strErrorString)), vbLf, "" ) )
                                      NQExt.NQSleep(400)

                                      If gobjFileSys.FileExists(strFileFromMO) Then
                                              lngFileNum  = FreeFile
                                              BuildXMLHeader strDetailMessage, True
                                              BuildXMLTableDefinition strTitle, cstrDataGUID, strDescription, arystrColumns, False, strDetailMessage, True
                                              strCreateEvent = PRM_EventMatchesFound
                                              strEventMessage = "More than " & CStr(PRM_ThresholdUsage) & " instances of " & cstrQuo & strSearch & cstrQuo & " have been found in " & strFileName
                                              intSeverity = PRM_SeverityMatchesFound
                                              lngLineCount = 0

                                              NQTrace "FindInFile: Reading results file " & strFileFromMO

                                              ' 1 = Read
                                              Set fileHandleFromMO = gobjFileSys.OpenTextFile(strFileFromMO, 1)
                                              Do While Not fileHandleFromMO.AtEndOfStream
                                                      strReadFromFile = fileHandleFromMO.ReadLine
                                                      NQTrace "FindInFile: Line read from results file => " & strReadFromFile

                                                      If Len(strReadFromFile) > 0 Then
                                                              lngLineCount = lngLineCount + 1
                                                              arystrRows(0).strData = ReplaceSpecialXMLCharacters(strFileName)
                                                              arystrRows(1).strData = ReplaceSpecialXMLCharacters(strReadFromFile)
                                                              BuildXMLRowDataType arystrRows, strDetailMessage, True, gstrNQCommon.DataTypeRaw
                                                      End If
                                              Loop
                                              fileHandleFromMO.Close
                                              Set fileHandleFromMO = Nothing

                                              arystrRows(0).strData = "Total"
                                              arystrRows(1).strData = CStr(lngLineCount)
                                              AddFooterRow arystrRows, strDetailMessage,""

                                              GetConfigFooter strDetailMessage. strSearch
                                              CloseXMLTable strDetailMessage, True
                                              BuildXMLFooter strDetailMessage, True

                                              If Not DeleteFile(strFileFromMO, strErrorMessage) Then
                                                      NQTrace "FindInFile: WARNING - results file from MO => " & cstrQuo & strFileFromMO & cstrQuo & " could not be deleted. The error message returned is " & strErrorMessage & "."
                                              End If

                                      Else
                                              strCreateEvent = "y"
                                              strEventMessage = "Error reading file"
                                              strDetailMessage = "An error occurred reading the" & vbCrLf & strFileFromMO & vbCrLf & _
                                                                 "file.  The error message returned is:" & vbCrLf & strErrorMessage
                                              intSeverity = PRM_SeverityFail
                                      End If

                              Else
                                      If lngErrorCode = -1 Then
                                              ' Terminate the job.
                                              strEventMessage = "An error occurred while searching file: " & strFileName
                                              strDetailMessage = "The following error occurred searching file: " & strFileName & vbCrLf & vbCrLf & strErrorMessage
                                              DoEvent "y", "Job Failure", strEventMessage, strDetailMessage, PRM_SeverityFail, AKPID, "NT_MachineFolder = " & NT_MachineFolder
                                      End If
                              End If


                      Else
                              ' Error code == 0 (Success - normal return of results in variables)
                              NQTrace "FindInFile: Managed object returned successfully, # of matches = " & CStr(dblResult)
                              If dblResult = 0 Then
                                      BuildXMLHeader strDetailMessage, True
                                      BuildXMLTableDefinition strTitle, cstrDataGUID, strDescription, arystrColumns, False, strDetailMessage, True
                                      GetConfigFooter strDetailMessage, strSearch
                                      CloseXMLTable strDetailMessage, True
                                      BuildXMLFooter strDetailMessage, True
                                      strCreateEvent = PRM_EventNoMatches
                                      strEventMessage = strFileName & " contains no matches for " & strSearch
                                      intSeverity = PRM_SeverityNoMatches
                              Else
                                      If dblResult > PRM_ThresholdUsage Then
                                              strCreateEvent = PRM_EventMatchesFound
                                              strEventMessage = "More than " & CStr(PRM_ThresholdUsage) & " instances of " & cstrQuo & strSearch & cstrQuo & " have been found in " & strFileName
                                              intSeverity = PRM_SeverityMatchesFound
                                      End If  
                                      
                                      BuildXMLHeader strDetailMessage, True
                                      BuildXMLTableDefinition strTitle, cstrDataGUID, strDescription, arystrColumns, False, strDetailMessage, True
                                      
                                      NQTrace "FindInFile: Number of lines in result details string (vbLf)= " & CStr( NQExt.ItemCount(strAgtDetail, vbLf) )
                                      For J = 1 To NQExt.ItemCount(strAgtDetail, vbLf)
                                              If Len(Trim(NQExt.Item(strAgtDetail, J, vbLf))) > 0 Then
                                                      arystrRows(0).strData   = ReplaceSpecialXMLCharacters(strFileName)
                                                      arystrRows(1).strData   = ReplaceSpecialXMLCharacters(NQExt.Item(strAgtDetail, J, vbLf))

                                                      NQTrace "FindInFile: Calling BuildXMLRowDataType for result line detail => " & CStr( NQExt.Item(strAgtDetail, J, vbLf) )
                                                      BuildXMLRowDataType arystrRows, strDetailMessage, True, gstrNQCommon.DataTypeRaw
                                              End If
                                      Next

                                      arystrRows(0).strData = "Total"
                                      arystrRows(1).strData = FormatNumber(dblResult, 0)
                                      AddFooterRow arystrRows, strDetailMessage, ""

                                      GetConfigFooter strDetailMessage, strSearch
                                      CloseXMLTable strDetailMessage, True
                                      BuildXMLFooter strDetailMessage, True
                                      
                              End If
                      End If

                      
                      On Error Resume Next 'OK
                      If gobjFileSys.FileExists(strDetailMessage) Then
                          NQTrace "FindInFile: Before event and data creation, detailed event temp file exists: " & strDetailMessage
                      Else
                          NQTrace "FindInFile: Before event and data creation, no temp file exists for detail results"
                      End If
                      On Error Goto 0

                      'Store the Cursor and FileCreateTime in the Data Dictionary
                      NQTrace "FindInFile: Storing 3 data dictionary vals for file: " & CStr(strFileName) & " plus search string: " & CStr(strSearch)
                      StoreData strDictName & "::PrevOffset", CStr(strFinalOffset), True, True
                      StoreData strDictName & "::FileCreateTime", CStr(strFinalCreateTime), True, True
                      StoreData strDictName & "::FileModTime", CStr(strFinalModTime), True, True
                      StoreData strDictName & "::DigitalSignature", CStr(strDigitalSignature), True, True

                      ' If we are not reading the file for search string on first iteration, do not
                      ' raise events or create datastream
                      if ((PRM_ScanWholeFileFirst = "n") And (glngJobIter = 1)) Then
                              NQTrace "FindInFile: Skipping event and data creation since not reading file on first iteration"
                      Else
                              DoEventDeleteFile strCreateEvent, cstrKSType, strEventMessage, strDetailMessage, intSeverity, AKPID, cstrNTMachineFolderObject & NT_MachineFolder, gbDeleteFileAfterEvent

                              NQTrace "FindInFile: Calling DoData with dblResult = " & CStr(dblResult)
                              DoData PRM_Data, cstrKSType, strSearch & "*" & strFileName, dblResult, _
                                              cstrDataLegend, cstrUnits, strDetailMessage, cstrNTMachineFolderObject & NT_MachineFolder
                      End If

                      Set arystrRows(0) = Nothing
                      Set arystrRows(1) = Nothing

                      ' ENG263104: Now that we are done creating events and data collecting, remove the temp
                      ' file here to ensure that it is deleted if not done so by DoEvent or DoData
                      If Not DeleteFile(strDetailMessage, strErrorMessage) Then
                          NQTrace "FindInFile: WARNING: The temporary file " & cstrQuo & strDetailMessage & cstrQuo & " could not be deleted.  The error message returned is " & strErrorMessage & "."
                      Else
                          NQTrace "FindInFile: The temporary file " & cstrQuo & strDetailMessage & cstrQuo & " still existed and was successfully deleted."
                      End If
              Next

      End If
      
End Sub




Function GetDateBySelectionFormat()

      ' Returns string matching PRM_DateSelection choice

      Dim dateNow
      Dim nDay, strDay
      Dim nMonth, strMonth
      Dim nYear, strYear2Digits, strYear4Digits
      Dim strDateSelection

      On Error Resume Next 'OK
      strDateSelection = PRM_DateSelection
      dateNow = Now

      NQTrace "GetDateBySelectionFormat: Current date and time => " & CStr(dateNow)    

      ' Set month to two character string
      nMonth = Month(dateNow)
      If nMonth <= 9 Then
         strMonth = "0" & CStr(nMonth)
      Else
         strMonth = CStr(nMonth)
      End If
      NQTrace "GetDateBySelectionFormat: strMonth = " & strMonth

      ' Set day to two character string
      nDay = Day(dateNow)
      If nDay <= 9 Then
         strDay = "0" & CStr(nDay)
      Else
         strDay = CStr(nDay)
      End If
      NQTrace "GetDateBySelectionFormat: strDay = " & strDay

      ' Set year to both 2 and 4 character strings - determine usage below
      nYear = Year(dateNow)
      if nYear >= 100 then
              strYear4Digits = CStr(nYear)
              strYear2Digits = Right( CStr(nYear), 2)
      Else
              ' Unexpected not to have 4-digit year
              strYear4Digits = "00" & CStr(nYear)
              strYear2Digits = CStr(nYear)
      end if

      NQTrace "GetDateBySelectionFormat: strYear4Digits = " & strYear4Digits & ", strYear2Digits = " & strYear2Digits

      ' PRM_DateSelection indicates format user wants in search
      Select Case strDateSelection
              Case "MMDDYY"
                      GetDateBySelectionFormat = strMonth & strDay & strYear2Digits
              Case "MMDDYYYY"
                      GetDateBySelectionFormat = strMonth & strDay & strYear4Digits
              Case "YYMMDD"
                      GetDateBySelectionFormat = strYear2Digits & strMonth & strDay
              Case "YYYYMMDD"
                      GetDateBySelectionFormat = strYear4Digits & strMonth & strDay
              Case "DDMMYY"
                      GetDateBySelectionFormat = strDay & strMonth & strYear2Digits
              Case "DDMMYYYY"
                      GetDateBySelectionFormat = strDay & strMonth & strYear4Digits
              case Else
                      GetDateBySelectionFormat = strMonth & strDay & strYear2Digits
      End Select

      On Error GoTo 0

End Function


Function AdjustForDateSelection(ByVal strFileName)
      Dim lngPos

      NQTrace "AdjustForDateSelection: Starting with filename: " & strFileName
      If Not PRM_DateSelection = "<none>" Then
              NQTrace "AdjustForDateSelection: strFileName is -- " & strFileName
              lngPos = InStr(1, strFileName, "%")
              If lngPos > 0 Then
                      strFileName = Mid(strFileName, 1, lngPos - 1) & GetDateBySelectionFormat() & Mid(strFileName, lngPos + 1, Len(strFileName))
              End If
      End If
      NQTrace "AdjustForDateSelection: Returning strFileName to examine: " & strFileName
      AdjustForDateSelection = strFileName
End Function



Sub GetWinOSMOVersion()

  Dim winOSVer

  ' ENG246080 - due to an interface change for the MO function used in this KS, we need to ensure 
  ' this KS works with older agents since it is so widely used - must find the version of qnta4.dll, 
  ' qwin2ka4.dll, or qdotneta4.dll, then compare it to the version of the MO that we know 
  ' introduced the MO interface change; Note: not looking for qwin2k8 or later as if it is 
  ' all that exists, then we know to use the newer interface
  winOSVer = ""

  NQExt.MCVersion "qdotneta4.dll", winOSVer
  If (winOSver <> "") Then
      NQTrace "GetWinOSMOVersion: Windows Server 2003 and later DLL found with version: " & winOSVer
      If (CompVal(winOSVer, cstrMOVerInterfaceChange) = 2) Then
          gbUseAsciiLogEx = False
      End If

      If (CompVal(winOSVer, cstrMOVerPerfImprovement) = 2) Then
          gbUseAsciiLogMultiEx = False
      End If
      

      If (CompVal(winOSVer, cstr7Dot6) = 1) Then
          gbIsVersion76orLater = True
      End If

  Else 
      NQExt.MCVersion "qwin2ka4.dll", winOSVer
      If (winOSver <> "") Then
          NQTrace "GetWinOSMOVersion: Windows 2000 Server DLL found with version: " & winOSVer
          If (CompVal(winOSVer, cstrMOVerInterfaceChange) = 2) Then
              gbUseAsciiLogEx = False
          End If

          If (CompVal(winOSVer, cstrMOVerPerfImprovement) = 2) Then
              gbUseAsciiLogMultiEx = False
          End If

          If (CompVal(winOSVer, cstr7Dot6) = 1) Then
              gbIsVersion76orLater = True
          End If

      Else 
          gbUseAsciiLogEx = False
          gbUseAsciiLogMultiEx = False
          NQTrace "GetWinOSMOVersion: No qdotneta4.dll or qwin2k4.dll found on this agent computer"
      End If
  End If

End Sub



Function GetWordFromAbbr(strAbbr, bCapitalize)

      Dim strTemp
      Select Case LCase(strAbbr)
              Case "y"
                      strTemp = "yes"
              Case "n"
                      strTemp = "no"
              Case Else
                      strTemp = strAbbr
      End Select

      If bCapitalize Then
              GetWordFromAbbr = UCase(Mid(strTemp, 1, 1)) & Mid(strTemp, 2, Len(strTemp))
      Else
              GetWordFromAbbr = strTemp
      End If
End Function

Function ScrubFileSpec(ByVal strFileSpec)

      Dim strRegExpReady
      Dim bNoStartSymbol
      Dim bNoEndSymbol

      strRegExpReady = strFileSpec

      bNoStartSymbol = False
      bNoEndSymbol = False

      ' Uses of * and ? as described in the help for this KS must be 
      ' transformed into VBScript.RegExp equivalent of .* and .
      ' Assumption that these are not real portions of a file that
      ' is to be monitored

      If (Left(strRegExpReady, 1) = "*") Then
              bNoStartSymbol = True
      End If

      If (Right(strRegExpReady, 1) = "*") Then
              bNoEndSymbol = True
      End If

      If Len(strRegExpReady) > 0 Then
              strRegExpReady = Replace(strRegExpReady, ".", "\.")   ' Must be done first
              strRegExpReady = Replace(strRegExpReady, "*", ".*")
              strRegExpReady = Replace(strRegExpReady, "?", ".")
      End If

      ' Ensure we use start and end input symbols unless wildards used
      If bNoStartSymbol = False Then
              strRegExpReady = "^" & strRegExpReady
      End If

      If bNoEndSymbol = False Then
              strRegExpReady = strRegExpReady & "$"
      End If

      NQTrace "ScrubFileSpec: Returning scrubbed regular expression => " & Chr(34) & strRegExpReady & Chr(34)

      ScrubFileSpec = strRegExpReady
End Function


Sub EnumFiles(strDirectory, strFileName)

      Dim fileObjs
      Dim fileObj
      Dim folderObj
      Dim regExpObj
      Dim bIsMatch
      Dim errno
      Dim strDetailMessage

      ' Remove trailing backslash as not needed here
      If Right(strDirectory, 1) = "\" Then
              strDirectory = Left(strDirectory, Len(strDirectory) - 1)
      End If
      NQTrace "EnumFiles: Enter with strDirectory =>   " & strDirectory

      'If its a root directory, add a backslash in to get the right folder
	    If (Len(strDirectory) = 2) Then
              Set folderObj = gobjFileSys.GetFolder(strDirectory & "\")
	    Else
		        Set folderObj = gobjFileSys.GetFolder(strDirectory)
	    End if
      NQTrace "EnumFiles: folderObj returned =>   " & folderObj
      Set fileObjs = folderObj.Files

      NQTrace "EnumFiles: Setting up regular expression for files matching => " & Chr(34) & strFileName & Chr(34)
      Set regExpObj = New RegExp
      regExpObj.Pattern = ScrubFileSpec(strFileName)
      regExpObj.IgnoreCase = true

      For Each fileObj In fileObjs

              NQTrace "EnumFiles: Examining if file " & Chr(34) & fileObj.name & Chr(34) & " is a match"
              On Error Resume Next 'OK

              bIsMatch = False
              errno = 0

              bIsMatch = regExpObj.Test(fileObj.name)
              errno = Err.Number

              On Error Goto 0

              if errno = 0 Then
                      If ( (fileObj.name <> ".") And (fileObj.name <> "..") And (bIsMatch = True) ) Then
                              If gobjFileSys.FileExists(strDirectory & "\" & fileObj.name) Then
                                      NQTrace "EnumFiles: File matches filename parameter - now searching through it => " & strDirectory & "\" & fileObj.name
                                      FindInFile strDirectory & "\" & fileObj.name, PRM_SearchPattern, ",", PRM_CaseSensitive, PRM_LiteralMatch
                              End If
                      Else
                              NQTrace "EnumFiles: ------ File does not match file name search parameter ------ => " & strDirectory & "\" & fileObj.name
                      End If

              Else
                      NQTrace "EnumFiles: Warning - An error occurred applying the user_s search pattern on this file, so skipping it"
                      strDetailMessage = "The file name pattern '" & strFileName & "' is not a valid regular expression." & vbCrLf & _
                                         "The file name pattern must adhere to the Microsoft VBScript regular expression syntax."
                      DoEvent "y", "Job Failure", "Error occurred using file name parameter", _
                              strDetailMessage, PRM_SeverityFail, AKPID, cstrNTMachineFolderObject & NT_MachineFolder
                      Exit For
              End If
      Next

      Set fileObjs = Nothing
      Set fileObj = Nothing
      Set folderObj = Nothing 
      Set regExpObj = Nothing

      NQTrace "EnumFiles: Exit"
End Sub


Sub EnumDirs(strSubDirPath, strFileName)

      Dim folderObj
      Dim subfolderObjs
      Dim subfolderObj

      NQTrace "EnumDirs: Enter with strSubDirPath = " & strSubDirPath & " and strFileName = " & strFileName

      Err.Clear
      On Error Resume Next
      Set folderObj = gobjFileSys.GetFolder(strSubDirPath)
      Set subfolderObjs = folderObj.SubFolders

      If Err.Number <> 0 Then
              NQTrace "EnumDirs: [Error] Error occurred attaching to folder " & strSubDirPath & "; Error message: " & Err.Description
      Else
              ' Able to attach to this folder; iterate through subfolders
              For Each subfolderObj In subfolderObjs

                      If Err.Number <> 0 Then
                              ' For each fails sometimes with a permissions error
                              NQTrace "EnumDirs: [Error] Error occurred iterating over one of the subfolders -- Error message: " & Err.Description
                              Err.Clear
                      Else
                              ' Assigned object to subfolder successfully
                              If (subfolderObj.name <> ".") And (subfolderObj.name <> "..") Then
                                      ' 16 = directory, 32 = archive
                                      If subfolderObj.attributes = 16 Or subfolderObj.attributes = 16 + 32 Then
                                              'NQTrace "EnumDirs: Calling EnumDirs() recursively with strSubDirPath = " & Chr(34) & strSubDirpath & "\" & subfolderObj.name & Chr(34) & " and strFileName = " & strFileName
                                              EnumDirs strSubDirPath & "\" & subfolderObj.name, strFileName
                                      Else
                                              NQTrace "EnumDirs: Skipping folder with name => " & subfolderObj.name
                                      End If
                              End If
                      End if

              Next

              NQTrace "EnumDirs: Calling EnumFiles() with strSubDirPath = " & strSubDirPath & " and strFileName = " & strFileName
              EnumFiles strSubDirPath, strFileName
      End If

      Set folderObj = Nothing 
      Set subfolderObjs = Nothing 
      Set subfolderObj = Nothing 

      On Error GoTo 0
      NQTrace "EnumDirs: Exit"

End Sub



Sub GetFiles(strDirectory, strFileName, bEnumDirectories)

      Dim folderObj
      Dim subfolderObjs
      Dim subfolderObj

      NQTrace "GetFiles: Enter"

      If (gobjFileSys.FolderExists(strDirectory) = False) Then
              NQTrace "GetFiles: Folder from which to look for matching files to monitor does not exist, so exiting => " & CStr(strDirectory)
              NQTrace "GetFiles: Exit"
              Exit Sub
      End If


      If bEnumDirectories Then

              NQTrace "GetFiles: Calling GetFolder for directory => " & strDirectory
              Set folderObj = gobjFileSys.GetFolder(strDirectory)
              Set subfolderObjs = folderObj.SubFolders

              for Each subfolderObj In subfolderObjs
                      NQTrace "GetFiles: Subfolder found => " & subfolderObj.name
                      If subfolderObj.name <> "." And subfolderObj.name <> ".." Then
                              ' 16 = directory, 32 = archive
                              If subfolderObj.attributes = 16 Or subfolderObj.attributes = 16 + 32 Then
                                      'NQTrace "GetFiles: Calling EnumDirs() recursively with strSubDirPath = " & strDirectory & "\" & subfolderObj.name & " and strFileName = " & strFileName
                                      if Right(strDirectory, 1) = "\" Then
                                              EnumDirs strDirectory & subfolderObj.name, strFileName
                                      Else
                                              EnumDirs strDirectory & "\" & subfolderObj.name, strFileName
                                      End If
                              End If
                      Else
                              NQTrace "GetFiles: Skipping folder with name => " & subfolderObj.name
                      End If
              Next

              Set folderObj = Nothing 
              Set subfolderObjs = Nothing 
              Set subfolderObj = Nothing 
      End If

      EnumFiles strDirectory, strFileName

      NQTrace "GetFiles: Exit"
End Sub


Function ReadDirAndFilePath(strShortMessage, strDetailMessage)

      On Error Resume Next 'OK

      ReadDirAndFilePath = True
      NQTrace "ReadDirAndFilePath: Enter"

      If Len(PRM_Directory) = 0 Then
              If IsFullPathName(PRM_FileName) Then
                      gstrDirectory = GetPathFromFullFilePath(PRM_FileName)
                      gstrFileName = GetFileNameFromPath(PRM_FileName)
              Else
                      strShortMessage = "Configuration Error"
                      strDetailMessage = "You must specify a " & cstrQuo & "directory to monitor or full path to a file" & cstrQuo & "."
                      ReadDirAndFilePath = False
                      On Error GoTo 0
                      Exit Function
              End If
      Else
              If (ConvertYNtoBool(PRM_EventNoFilesFound) = True) Then
                      NQTrace "ReadDirAndFilePath: Checking presence of folder " & PRM_Directory
                      If (gobjFileSys.FolderExists(PRM_Directory) = False) Then
                              NQTrace "ReadDirAndFilePath: Folder from which to look for matching files to monitor does not exist - failing initialization and raising event"
                              strShortMessage = cstrKSType & ": Directory path does not exist"
                              strDetailMessage = "Directory " & cstrQuo & PRM_Directory & cstrQuo & " does not exist on this host. Please specify a valid directory. "
                              ReadDirAndFilePath = False
                              On Error GoTo 0
                              Exit Function
                      End If
              End If

              gstrDirectory = PRM_Directory
              gstrFileName = PRM_FileName
      End If

      If Not (Right(gstrDirectory, 1) = "\") Then
              gstrDirectory = gstrDirectory & "\"
      End If

      NQTrace "ReadDirAndFilePath: gstrDirectory = " & gstrDirectory 
      NQTrace "ReadDirAndFilePath: gstrFileName = " & gstrFileName
      NQTrace "ReadDirAndFilePath: Exit"
      On Error GoTo 0

End Function


Function InitializeOnce(strShortMessage, strDetailMessage)

      ' Only things that need first iteration assignment/initialization should be processed here.
      ' Only elements that cannot generate run-time errors should also be processed here.
      ' Examples include setting up Resource Objects for treeview icon notification of events.

      Dim lngRetVal

      On Error Resume Next 'OK

      gstrResultsFile =""
      gbUseAsciiLogEx = True
      gbUseAsciiLogMultiEx = True
      gbIsVersion76orLater = False
      GetWinOSMOVersion

      Set gstrNQCommon = New typeNQCommon 
      gstrNQCommon.DataTypeRaw = "DataType = 'RawData'"
      gstrNQCommon.ACName = "ACType = 'ACName'"
      gstrNQCommon.ACValue = "ACType = 'ACValue'"


      ' Load NQCommon
      Set gobjNQCommon = CreateObject("NQCommon.QMisc")
      if Not Err.Number = 0 Then
              NQTrace "InitializeOnce: Unable to load NQCommon.QMisc COM interface - raising event"
              strShortMessage = "Failed to create NQCommon COM interface"
              strDetailMessage = "Unable to create a connection to the NQCommon COM interface." & vbCrLf & _
                                 "Ensure that NQCommon.dll is installed and registered."
              InitializeOnce = False
              On Error Goto 0
              Exit Function
      End If

      ' Load WScript.Shell
      Set gobjWShell = CreateObject("WScript.Shell")
      If Not Err.Number = 0 Then
              NQTrace "InitializeOnce: Unable to load WScript.Shell COM interface - raising event"
              strShortMessage = "Failed to load WScript.Shell COM interface"
              strDetailMessage = "Unable to load WScript.Shell COM interface that is expected to be present on the host."
              InitializeOnce = False
              On Error Goto 0
              Exit Function
      End If


      ' Monitoring options - MON_OPTS_NORMAL == 0 by default means normal operation
      'glngMonitoringOptions = glngMonitoringOptions + MON_OPTS_NO_MAX_SIZE
      glngMonitoringOptions = MON_OPTS_NORMAL

      ' Check logic of parameter settings
      If Not PRM_EventMatchesFound = "y" And Not PRM_EventNoFilesFound   = "y" _
              And Not PRM_EventNoMatches = "y" And Not PRM_Data = "y" Then

              strShortMessage = "Configuration Error"
              strDetailMessage = "You must configure the job to create an event" & vbCrLf & _
                                 "or create a data point, or both."
              InitializeOnce = False
              On Error Goto 0
              Exit Function
      End If

      If Not PRM_DateSelection = "<none>" Then
              If Not InStr(1, gstrFileName, "%") > 0 Then
                      strShortMessage = "Configuration Error"
                      strDetailMessage = "You selected a " & cstrQuo & "Date selection format" & cstrQuo & " but" & vbCrLF & _
                                         "you did not use the " & cstrQuo & "%" & cstrQuo & " wildcard in" & vbCrLf & _
                                         "the " & cstrQuo & "File name" & cstrQuo & " parameter.  You MUST use this" & vbCrLf & _
                                         "wildcard to indicate where in the file name you want the current date, in" & vbCrLf & _
                                         "the date format selected, to be placed."
                      InitializeOnce = False
                      On Error Goto 0
                      Exit Function
              End If
      End If

      If ConvertYNToBool(PRM_Data) Then
              gbDeleteFileAfterEvent = False
      Else
              gbDeleteFileAfterEvent = True
      End If

      On Error Goto 0
      InitializeOnce = True

End Function



Function Initialize()

      Dim strProgID
      Dim strShortMessage
      Dim strDetailMessage

      On Error Resume Next 'OK

      ' Need gobjFileSys before calling ReadDirAndFilePath()
      Set gobjFileSys = CreateObject("Scripting.FileSystemObject")
      If Err.Number <> 0 Then
              strShortMessage = "Failed to create Scripting.FileSystemObject Object"
              strDetailMessage = "Unable to create the Windows Scripting.FileSystemObject object."
              NQTrace "Initialize: Unable to load Scripting.FileSystemObject COM interface - raising event"
              InitializeOnce = False
              On Error Goto 0
              Exit Function
      End If

      If Not ReadDirAndFilePath(strShortMessage, strDetailMessage) Then
              Initialize = False
              gbInitializeFail = True
              DoEvent "y", "Job Failure", strShortMessage, strDetailMessage, PRM_SeverityFail, AKPID, cstrNTMachineFolderObject & NT_MachineFolder
              On Error Goto 0
              Exit Function
      End If
      
      'We need to perform one-time initialization if this is the first iteration of this job OR if the one-time initialization failed on the last iteration.
      If (glngJobIter = 1 Or gbInitializeFail) Then
              If Not InitializeOnce(strShortMessage, strDetailMessage) Then
                      Initialize = False
                      gbInitializeFail = True
                      DoEvent "y", "Job Failure", strShortMessage, strDetailMessage, PRM_SeverityFail, AKPID, cstrNTMachineFolderObject & NT_MachineFolder
                      On Error Goto 0
                      Exit Function
              End If
      End If

      ' Now that we have successfully completed all the one-time initialization, let's proceed with the remaining initialization...
      ' Load WinOS MO
      strProgID = NQExt.GetProgID("NetiQAgent.NT", AppManID)
      Set gobjNTMO = CreateObject(strProgID)
      If Not Err.Number = 0 Then
              strShortMessage = "Failed to load NT COM interface"
              strDetailMessage = "Unable to create a connection to the NT COM interface." & vbCrLf & _
                                 "Ensure that the managed object is installed and registered."
              Initialize = False
              gbInitializeFail = True
              NQTrace "Initialize: Unable to load WinOS MO NT COM interface - raising event"
              DoEvent "y", "Job Failure", strShortMessage, strDetailMessage, PRM_SeverityFail, AKPID, cstrNTMachineFolderObject & NT_MachineFolder
              On Error Goto 0
              Exit Function
      End If

      Set gobjNTSystem = gobjNTMO.System


      On Error Goto 0
      gbInitializeFail = False
      Initialize = True
End Function


Sub Main()

      Dim bFileMonitoredThisIteration
      Dim I
      Dim J
      Dim K


      glngJobID = NQExt.GetJobID()
      glngJobIter = NQExt.IterationCount()
      NQTrace "Main: Enter for job ID " & glngJobID & " on iteration " & glngJobIter

      'We need to re-initialize the script on each iteration of the job.
      If Initialize() Then
              'Here is where the logic of the KS is located.
              'This section should only contain a basic outline of what the KS does.
              'The actual "work" should be done in Subs and/or Functions.
              '...
              ' Clear files searched array on every iteration
              Erase garyFilesSearched
              Erase garyHashesUsed
              glngFilesSearched = 0
              glngHashesUsed = 0
              gbFoundSomeFiles = False
              NQTrace "Main: Calling GetFiles with gstrDirectory = " & gstrDirectory
              GetFiles gstrDirectory, AdjustForDateSelection(gstrFileName), ConvertYNtoBool(PRM_EnumDirectory)
              
              NQTrace "Main: Cleanup data dictionary after searching this directory = there were " & CStr(glngHashesUsed) & " different hash keys stored in LR"
              
              ' ENG259245: Cleanup the data dictionary for the job if we have saved data for files that we did 
              ' monitor in prior iterations but those files no longer exist - NOTE: we should monitor the performance of this change
              ' and make any tweaks necessary
              Dim strDictPattern
              Dim aryDictValues()
              Dim lngDictValues
              Dim strFileNameSearched
              Dim strHashUsed
              Dim strCurrentDictValue
              
              strDictPattern = CStr(glngJobID) & "_*"
              lngDictValues = NQExt.DictionaryRetrieveByPattern(strDictPattern, aryDictValues)
              If lngDictValues > 0 Then
                      NQTrace "Main: Retrieved " & lngDictValues & " data dictionary values for pattern: " & strDictPattern
                      For I = 0 To (lngDictValues - 1)
                              bFileMonitoredThisIteration = False
                              strFileNameSearched = ""
                              strCurrentDictValue = CStr(aryDictValues(I * 2))
                              NQTrace "Main: ==> Retrieved dictionary name: " & strCurrentDictValue & " and value: " & CStr(aryDictValues(I * 2 + 1))

                              ' a) First check against LR key containing filename::search_string
                              If glngFilesSearched > 0 Then
                                      For J = 0 to (glngFilesSearched - 1)
                                              strFileNameSearched = CStr(glngJobID) & "_" & garyFilesSearched(J) & "::"
                                              If InStr(strCurrentDictValue, strFileNameSearched) > 0 Then
                                                   NQTrace "Main: ----- Dictionary name for file searched, " & strFileNameSearched & " was found in this retrieved dictionary value"
                                                   bFileMonitoredThisIteration = True
                                                   Exit For
                                              Else
                                                   NQTrace "Main: ----- Dictionary name for file searched, " & strFileNameSearched & " was *NOT* found in this retrieved dictionary value"
                                              End If
                                      Next
                              Else
                                      NQTrace "Main: No files searched through this iteration"
                              End If

                              ' b) Now check against LR key containing generated hash keys
                              strHashUsed = ""
                              If glngHashesUsed > 0 Then
                                      For K = 0 to (glngHashesUsed - 1)
                                              strHashUsed = CStr(glngJobID) & "_" & garyHashesUsed(K) & "::"
                                              If InStr(strCurrentDictValue, strHashUsed) > 0 Then
                                                   NQTrace "Main: ----- Dictionary name for file searched, " & strHashUsed & " was found in this retrieved dictionary value"
                                                   bFileMonitoredThisIteration = True
                                                   Exit For
                                              Else
                                                   NQTrace "Main: ----- Dictionary name for file searched, " & strHashUsed & " was *NOT* found in this retrieved dictionary value"
                                              End If
                                      Next
                              Else
                                      NQTrace "Main: No files searched through this iteration"
                              End If


                              If bFileMonitoredThisIteration = False Then
                                      NQTrace "Main: This dictionary value does not match a file monitored this iteration, so removing it"
                                      If NQExt.DictionaryRemoveValue(strCurrentDictValue) <> 0 Then
                                              NQTrace "Main: An error occurred removing this data dictionary value!"
                                      End If
                              Else
                                      NQTrace "Main: Keeping this dictionary value"
                              End If
                      Next
              Else
                      NQTrace "GetFiles: Unable to retrieve values from data dictionary or there were none for pattern: " & strDictPattern
              End If

              ' Raise event if no files found and user indicated to raise such an event
              If Not gbFoundSomeFiles And ConvertYNtoBool(PRM_EventNoFilesFound) Then
                      DoEvent "y", cstrKSType, "No files found", _
                                      "Search Directory       : " & gstrDirectory & vbCrLf & _
                                      "Include Sub-Directories: " & GetWordFromAbbr(PRM_EnumDirectory, True) & vbCrLf & _
                                      "File Name              : " & gstrFileName & vbCrLf & _
                                      "Date Format            : " & PRM_DateSelection, _
                                      PRM_SeverityNoFilesFound, AKPID, cstrNTMachineFolderObject & NT_MachineFolder
              End If

      End If

      ' Free resources initialized every iteration
      Set gobjNTSystem = Nothing
      Set gobjNTMO = Nothing
      Set gobjFileSys = Nothing

      NQTrace "Main: Exit"

End Sub

]]>
</Script>
</ScriptDef>

