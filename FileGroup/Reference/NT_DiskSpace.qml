<KSID>
  <Type>Regular</Type>
  <Name>NT_DiskSpace</Name>
  <Desc>Monitors logical drives for disk utilization, the amount of free space available, and the percentage of disk growth.</Desc>
  <Version>
    <AppManID>8.1.139.0</AppManID>
    <KSVerID>1.1</KSVerID>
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
  <Type name="NT_LogicalDiskFolder"></Type>
  <Type name="NT_LogicalDiskObj">
    <Detail3>1</Detail3>
  </Type>
</ObjType>

<Schedule>
  <Default type="interval" runmode="sched">
    <Interval>
      <Hour>0</Hour>
      <Minute>5</Minute>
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
  <Desc>Monitors logical drives for the percentage of disk utilization, the amount of free space in megabytes, and the percentage of disk growth since the last iteration. At every iteration, this script automatically monitors all logical disks on a server and all shared drives in a cluster. The owner of the quorum disk monitors the space on shared drives. You can override the automatic monitoring by providing a specific list of drives to monitor. Also, you can provide a list of drives to exclude from monitoring.</Desc>
  <Param name="FOLDER_EVENT">
    <Desc>Event Notification</Desc>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_KSERR">
    <Desc>Event severity when job fails</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>5</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FOLDER_EVENT</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_DOEVENT">
    <Desc>Raise event if threshold is crossed?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FOLDER_EVENT</Parent>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_EVENT_INDIVIDUAL">
    <Desc>Raise a separate event for individual drives?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>n</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>PRM_DOEVENT</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_SEV">
    <Desc>Event severity when a threshold is crossed</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>5</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>PRM_DOEVENT</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_IGNORE_GROWTH">
    <Desc>Do not raise events if disk growth thresholds are crossed?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>n</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>PRM_DOEVENT</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_EVENT_ON_ALLTHRESH">
    <Desc>Only raise events when both disk space and disk utilization thresholds are crossed?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>n</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>PRM_DOEVENT</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_XML">
    <Desc>Use XML format for event message?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>PRM_DOEVENT</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="FOLDER_SETTINGS">
    <Desc>Disk Space Monitoring</Desc>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_DRIVE_I">
    <Desc>Drives to monitor (overrides automatic monitoring)</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>32767</Size>
    <Range><![CDATA[ *#+[]()@ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz1234567890&\,:_-.$]]></Range>
    <ReqInput>0</ReqInput>
    <Parent>FOLDER_SETTINGS</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_DRIVE_E">
    <Desc>Drives to exclude</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>500</Size>
    <Range><![CDATA[ /*#+[]()|^?{}@ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz1234567890&\,:_-.$]]></Range>
    <ReqInput>0</ReqInput>
    <Parent>FOLDER_SETTINGS</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_USELABEL">
    <Desc>Use volume label in Drives to exclude?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>n</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FOLDER_SETTINGS</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_MOUNTPOINTS">
    <Desc>Monitor mount points?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FOLDER_SETTINGS</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_IGNORESMALL">
    <Desc>Ignore disks with minimal total size?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FOLDER_SETTINGS</Parent>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_SMALLSIZE">
    <Desc>Minimum size for disk monitoring</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>2560000</Max>
    <Value>100</Value>
    <Unit>MB</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>PRM_IGNORESMALL</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="FOLDER_THRESHOLDS">
    <Desc>Thresholds</Desc>
    <ReqInput>0</ReqInput>
    <Parent>FOLDER_SETTINGS</Parent>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_TH_MEGA">
    <Desc>Global threshold - Minimum available disk space </Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>999999999</Max>
    <Value>100</Value>
    <Unit>MB</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FOLDER_THRESHOLDS</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_TH_PERCENT">
    <Desc>Global threshold - Maximum disk utilization</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>100</Max>
    <Value>90</Value>
    <Unit>%</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FOLDER_THRESHOLDS</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_TH_GROWTHPERCENT">
    <Desc>Global threshold - Maximum percentage of disk growth</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Value>25</Value>
    <Unit>%</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FOLDER_THRESHOLDS</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="FOLDER_PERDISKTHRESHOLDS">
    <Desc>Apply per-disk thresholds?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>n</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FOLDER_THRESHOLDS</Parent>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_TH_PERDISK_AVAIL_MB">
    <Desc>Per-disk threshold - Minimum available disk space in MB</Desc>
    <Type>String</Type>
    <Size>500</Size>
    <ReqInput>0</ReqInput>
    <Parent>FOLDER_PERDISKTHRESHOLDS</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_TH_PERDISK_USED_PERCENT">
    <Desc>Per-disk threshold - Maximum disk utilization in %</Desc>
    <Type>String</Type>
    <Size>500</Size>
    <ReqInput>0</ReqInput>
    <Parent>FOLDER_PERDISKTHRESHOLDS</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_TH_PERDISK_GROWTHPERCENT">
    <Desc>Per-disk threshold - Maximum percentage of disk growth in %</Desc>
    <Type>String</Type>
    <Size>500</Size>
    <ReqInput>0</ReqInput>
    <Parent>FOLDER_PERDISKTHRESHOLDS</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="FOLDER_DATA">
    <Desc>Data Collection</Desc>
    <ReqInput>0</ReqInput>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_DATAA">
    <Desc>Collect data for available disk space?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>n</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FOLDER_DATA</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_DATAU">
    <Desc>Collect data for disk utilization? </Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>n</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FOLDER_DATA</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_DATAG">
    <Desc>Collect data for disk growth?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>n</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FOLDER_DATA</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="AKPID">
    <Desc>Action</Desc>
    <Type>String</Type>
    <Size>40</Size>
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




' Global constants
Const AM_INSTALL_PATH_32 = "HKEY_LOCAL_MACHINE\SOFTWARE\NetIQ\AppManager\4.0\InstallPath"
Const AM_INSTALL_PATH_64 = "HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\NetIQ\AppManager\4.0\InstallPath"
Const cintTraceLevel = 0         ' Set to 1 for global ks tracing to the mctrace.log


' For XML Formatting
Const cssBackgroundYellow = "BACKGROUND: yellow;"
Const cssBackgroundRed = "BACKGROUND: red;"
Const cssColorWhite = "COLOR: white;"
Const cssColorRed = "COLOR: red;"
Const cssColorYellow = "COLOR: yellow;"
Const constMaxColumns = 9


' For Dynamic legend
Const KSName = "NT_DiskSpace"
Const Application = "NT"
Const KSType = "Logical Disk"
Const constMSCSRequirementVersion = "7.6.45.0"
Const constDiskVolumeInterface = "7.7.42.0"
Const constLogicalDiskObject = "NT_LogicalDiskObj = "
Const HKEY_LOCAL_MACHINE = &H80000002
Const constInfoSeverity = 25



' Global script variables
Private objNT ' Object
Private objCLU ' Object
Private objNQWinExt ' Object
Private gstrDiskFolderResource
Private gstrMachineName
Private gstrJobID
Private gstrWinOSMOVer
Private gstrTempPath
Private glngJobIteration
Private bUseMSCSmo
Private bInitialized
Private strCurrentIterDiskState
Private strLastIterInactive
Private bIsCluster
Private THRESHOLD_MB ' Long
Private THRESHOLD_PERCENTAGE ' Long
Private THRESHOLD_GROWTH ' Long
Private PRM_DISKS_TO_INCLUDE ' String
Private PRM_DISKS_TO_EXCLUDE ' String
Private gstrHelpCardXML ' String
Private gstrArrThresholdAvailableMB ' String array
Private gstrArrThresholdUsedPercentage ' String array
Private gstrArrThresholdDiskGrowthPercent ' String array



' Turn on QTrace debugging on KS level
Sub NQTrace(strMessage)
  If cintTraceLevel > 0 Then
      If Len(strMessage) < 150 Then
          NQExt.QTrace "NT_DiskSpace - " & strMessage & "                                          "
      Else
          NQExt.QTrace "NT_DiskSpace - " & strMessage & "                 "
      End If
  End If
End Sub



Function GetMOVersion()  ' Returns string

  Dim strVersion
      
  ' Check the version of the WinOS MO
  strVersion = ""
  NQExt.MCVersion "qdotneta4.dll", strVersion
      
  If (strVersion = "") Then
      NQExt.MCVersion "qwin2k8a4.dll", strVersion
  End If
  
  If (strVersion = "") Then
      NQExt.MCVersion "qwin2ka4.dll", strVersion
  End If

  If (strVersion = "") Then
      NQExt.MCVersion "qnta4.dll", strVersion
  End If
  
  If (strVersion = "") Then
      NQTrace "GetMOVersion: WinOS MO DLL not installed"
  Else
      NQTrace "GetMOVersion: WinOS MO version = " & strVersion
  End If

  GetMOVersion = strVersion

End Function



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



Function ConvertYNtoBool(strYN)
Select Case LCase(strYN)
    Case "y"
        ConvertYNtoBool = True
    Case Else
        ConvertYNtoBool = False
End Select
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



Function GetPathForTempFile()

      Dim objWSH
      Dim eventMsgShort, eventMsgDetail
      Dim amInstPath

      NQTrace "GetPathForTempFile: Enter"

      amInstPath = ""
      GetPathForTempFile = amInstPath

      ' Load WSH for registry read
      On Error Resume Next 'OK
      Set objWSH = CreateObject("WScript.Shell")
      If Err.Number <> 0 Or objWSH Is Nothing Then
              eventMsgShort = "Error while creating Windows Script Host Shell object"
              eventMsgDetail = ShortMsg & vbCrlf & "Error: " &  Err.Description
              DoEvent PRM_KSERR, eventMsgShort, gstrDiskFolderResource, eventMsgDetail, False
              Set objWSH = Nothing
              On Error GoTo 0
              Exit Function
      End If

      ' Get the NetIQ install location of AppManager on 32-bit Windows
      amInstPath = objWSH.RegRead(AM_INSTALL_PATH_32)
      If Err.number <> 0 Or amInstPath = "" Then
              ' Try location on 64-bit Windows
              NQTrace "GetPathForTempFile: Unable to get InstallPath reg value in 32-bit reg location/trying location for a 64-bit computer - Err.Desc = " & Err.Description
              amInstPath = objWSH.RegRead(AM_INSTALL_PATH_64)
              If Err.number <> 0 Or amInstPath = "" Then
                      NQTrace "GetPathForTempFile: Unable to get NetIQ InstallPath reg value on 64-bit Windows - Err.Desc = " & Err.Description
                      ShortMsg = "Error - unable to retrieve AppManager installation path"
                      DetailMsg = ShortMsg & vbCrlf & vbCrlf &  "Error: " & _
                                  "RegRead method failed to retrieve InstallPath value." & vbcrlf & Err.Description
                      DoEvent PRM_KSERR, ShortMsg, gstrDiskFolderResource, DetailMsg, False
                      Set objWSH = Nothing
                      On Error GoTo 0
                      Exit Function
              End If
      End If

      On Error GoTo 0

      NQTrace "GetPathForTempFile: AM installation path found = " & amInstPath
      GetPathForTempFile = amInstPath

      Set objWSH = Nothing
End Function



Sub RunCommandLine(ByVal strCMD)
  Dim lngExit
  strCMD = "cmd /c " & strCMD
  NQTrace "RunCommandLine: Calling nqWin32Ext.nqCreateProcess() with command = " & CStr(strCmd)
  objNQWinExt.nqCreateProcess "", strCmd, 0, "", 10000, lngExit
  NQTrace "RunCommandLine: nqWin32Ext.nqCreateProcess() has returned with exit code = " & CStr(lngExit)
End Sub



Sub SortArray(ByRef arrToSort)
  	Dim I, J
      Dim strTemp

      NQTrace "SortArray: Enter"

  	For i = (UBound(arrToSort) - 1) to 0 Step -1
      		For j= 0 to i
          			If UCase(arrToSort(j)) > UCase(arrToSort(j + 1)) Then
              				strTemp = arrToSort(j + 1)
              				arrToSort(j + 1) = arrToSort(j)
              				arrToSort(j) = strTemp
          			End If
      		Next
  	Next

      NQTrace "SortArray: Exit"

End Sub



' GetMountPoints - Use the DOS command mountvol to get mount points
Function GetMountPoints()

      Dim strTempFile
      Dim strCMD
      Dim bVolumeWasRead
      Dim strDrive
      Dim strTemp
      Dim lngFile
      Dim strLine
      Dim objFSO
      Dim objFile

      NQTrace "GetMountPoints: Enter"

      strTemp = ""
      Set objFSO = Nothing
      Set objFile = Nothing

      GetMountPoints = strTemp

      ' Construct temp filename for results
      strTempFile = gstrTempPath
      If Right(strTempFile, 1) <> "\" Then
          strTempFile = strTempFile & "\"
      End If

      strTempFile = strTempFile & "diskspace_" & gstrJobID & ".tmp"
      NQTrace "GetMountPoints: Temp file for mountvol output results => " & CStr(strTempFile)

      ' Execute mountvol command and gather results in temp file
      strCMD = "mountvol /L > " & Chr(34) & strTempFile & Chr(34)
      RunCommandLine(strCMD)

      bVolumeWasRead = False
      strDrive = ""

      ' Read 
      Set objFSO = CreateObject("Scripting.FileSystemObject")
      If Err.Number <> 0 Then
              NQTrace "GetMountPoints: ERROR - unable to load FileSystemObject interface - Err.Desc = " & Err.Description
              Err.Clear
      Else
              ' Ensure file with results from mountvol.exe exists, then open and read it
              If Not objFSO.FileExists(strTempFile) Then
                      NQTrace "GetMountPoints: ERROR - Temp file with results cannot be found after executing mountvol.exe, so exiting function"
                      Exit Function
              End If

              ' Read through each line of mountvol.exe results file
              NQTrace "GetMountPoints: Opening file containing mountvol results => " & Chr(34) & CStr(strTempFile) & Chr(34)
              Set objFile = objFSO.OpenTextFile(strTempFile, 1)
              If Err.Number = 0 Then
                      Do While objFile.AtEndOfStream <> True
                              If Err.Number = 0 Then
                                      strLine = objFile.ReadLine
                                      strLine = Trim(strLine)

                                      If bVolumeWasRead = True Then
                                          
                                              If strLine = "" Then
                                                      bVolumeWasRead = False
                                                      strDrive = ""
                                              Else
                                                      If InStr(strLine, "***") = 0 Then
                                                              NQTrace "GetMountPoints: Saving mount pount path found = " & Chr(34) & strLine & Chr(34)
                                                              If strTemp = "" Then
                                                                      strTemp = strLine
                                                              Else
                                                                      strTemp = strTemp & "," & strLine
                                                              End If
                                                      End If
                                              End If

                                      Else
                                              If InStr(strLine, "\\?\") > 0 Then
                                                      bVolumeWasRead = True
                                                      strDrive = ""
                                              End If
                                      End If

                              Else
                                      NQTrace "GetMountPoints: Warning - exiting loop of file read because error is set to " & Err.Description
                                      Exit Do
                              End If 
                      Loop

                      objFile.Close
                      NQTrace "GetMountPoints: File containing mountvol results now closed; done reading it"

              Else
                      NQTrace "GetMountPoints: ERROR - Results file from mountvol.exe could not be opened. Error Description = " & Err.Description
              End If  

              NQExt.NQSleep 1000  ' Sleep to ensure file closed
              On Error Resume Next 'OK
              NQTrace "GetMountPoints: Deleting temp file - " & strTempFile
              objFSO.DeleteFile strTempFile, True
              On Error GoTo 0

              Set objFile = Nothing
              Set objFSO = Nothing
      End If            

      NQTrace "GetMountPoints: Exit with possible mount points found = " & strTemp
      GetMountPoints = strTemp

End Function



' Build an XML Header for a structured message
Function BuildXMLHeader(ByVal strType)
      NQTrace "BuildXMLHeader: Enter"
      BuildXMLHeader = "<?xml version='1.0'?>" & vbLf & "<APPMANAGER>" & vbLf & "   <" & strType & "DETAIL>"
      NQTrace "BuildXMLHeader: Exit"
End Function



' Build a Table Header for a structured message. strHeaders should be in the format "Header1,Header2,...,Headern"
Function BuildXMLTableHeader(ByVal strTitle, ByVal strDesc, ByVal strHeaders)
      Dim strTemp
      Dim I ' Long
      Dim strRowName
      
      NQTrace "BuildXMLTableHeader: Enter"    
      strTemp = "     <TABLE NAME=" & Chr(34) & strTitle & Chr(34) & ">" & vbLf & _     
                "           <DESCRIPTION>" & strDesc & "</DESCRIPTION>" & vbLf & _
                "           <CDEF>"
      
      For I = 1 To NQExt.ItemCount(strHeaders, ",")
              strRowName = NQExt.Item(strHeaders, I, ",")
              strTemp = strTemp & vbLf & "               <C" & CStr(I - 1) & " NAME = '" & strRowName & "' TYPE = 'String'/>"
      Next
      
      strTemp = strTemp & vbLf & "           </CDEF>"
      BuildXMLTableHeader = strTemp
      NQTrace "BuildXMLTableHeader: Exit"      
End Function



' Build a Row of data for structured message. Fields should be in the format "Data1^Data2^...^Datan" and match
' the column headers used with BuildXMLTableHeader
Function BuildXMLRowEvent(ByVal strFields, ByVal dblFree, ByVal dblP, ByVal dblG)

      Dim I ' Long
      Dim strTemp
      Dim strCellData
      Dim nItems
      Dim bIsDataRow
  
      NQTrace "BuildXMLRowEvent: Enter"   
      strTemp = "         <R>"

      ' ENG306587: Replace ampersands with XML-supported char replacements
      strFields = Replace(strFields, "&", "&amp;")

      ' If nItems = constMaxColumns, then this function was called for a row of data for a drive, and thus,
      ' can act as needed to fill in data cells with differentiating colors
      nItems = NQExt.ItemCount(strFields, "^")
      If nItems = constMaxColumns Then
              bIsDataRow = True
      Else
              bIsDataRow = False
      End If
  
      For I = 1 To nItems
      
              strCellData = NQExt.Item(strFields, I, "^")

              If bIsDataRow = True Then
                     
                      If (CDbl(dblFree) < CDbl(THRESHOLD_MB)) And (I = 4 Or I = 7) Then
                              ' Free space threshold crossing - highlight column positions 4 and 7
                              strTemp = strTemp & vbLf & "        <C" & CStr(I - 1) & " STYLE='FONT-WEIGHT:bold;" & cssBackgroundYellow & _
                                      cssColorRed & "' DataType='RawData'>" & strCellData & "</C" & CStr(I - 1) & ">"
                      ElseIf (CDbl(dblP) > CDbl(THRESHOLD_PERCENTAGE)) And (I = 5 Or I = 8) Then
                              ' % usage threshold crossing - highlight column positions 5 and 8
                              strTemp = strTemp & vbLf & "        <C" & CStr(I - 1) & " STYLE='FONT-WEIGHT:bold;" & cssBackgroundYellow & _
                                      cssColorRed & "' DataType='RawData'>" & strCellData & "</C" & CStr(I - 1) & ">"
                      ElseIf ( ((PRM_EVENT_ON_ALLTHRESH = "n") Or (PRM_IGNORE_GROWTH = "n")) And (CDbl(dblG) > CDbl(THRESHOLD_GROWTH)) ) And (I = 6 Or I = 9) Then
                              ' % growth threshold crossing - highlight column positions 6 and 9
                              strTemp = strTemp & vbLf & "        <C" & CStr(I - 1) & " STYLE='FONT-WEIGHT:bold;" & cssBackgroundYellow & _
                                      cssColorRed & "' DataType='RawData'>" & strCellData & "</C" & CStr(I - 1) & ">"
                      Else
                              strTemp = strTemp & vbLf & "        <C" & CStr(I - 1) & " STYLE='' DataType='RawData'>" & strCellData & "</C" & CStr(I - 1) & ">"
                      End If

              Else
                      strTemp = strTemp & vbLf & "              <C" & CStr(I - 1) & " STYLE='' DataType='RawData'>" & strCellData & "</C" & CStr(I - 1) & ">"
              End If
          
      Next
  
      strTemp = strTemp & vbLf & "            </R>"
      BuildXMLRowEvent = strTemp

      NQTrace "BuildXMLRowEvent: Exit"
End Function



' Build a Row of data for structured message. Fields should be in the format "Data1^Data2^...^Datan" and match
' the column headers used with BuildXMLTableHeader
Function BuildXMLRowData(ByVal strFields)

      Dim I
      Dim strTemp
      Dim strRow
      
      NQTrace "BuildXMLRowData: Enter"    
      strTemp = "         <R>"

      ' ENG306587: Replace ampersands with XML-supported char replacements
      strFields = Replace(strFields, "&", "&amp;")
      
      For I = 1 To NQExt.ItemCount(strFields, "^")
              strRow = NQExt.Item(strFields, I, "^")
              strTemp = strTemp & vbLf & "               <C" & CStr(I - 1) & " DataType= 'RawData'>" & strRow & "</C" & CStr(I - 1) & ">"
      Next
      
      strTemp = strTemp & vbLf & "            </R>"
      BuildXMLRowData = strTemp
      NQTrace "BuildXMLRowData: Exit"
End Function


' Build the end of the table 
Function BuildXMLTableFooter()
  BuildXMLTableFooter = "     </TABLE>" 
End Function


' Build the XML footer
Function BuildXMLFooter(ByVal strType)
  BuildXMLFooter = "  </" & strType & "DETAIL>" & vbLf & "</APPMANAGER>"
End Function


' Wrapper for NQExt.CreateEvent callback
Sub DoEvent(ByVal lngSev, ByVal strShort, ByVal strRes, Byval strLong, ByVal bAction)

      Dim lngFile
      Dim lngDelete
      Dim objMyFSO
      Dim strAction

      NQTrace "DoEvent: Enter - short msg = " & strShort
      Set objMyFSO = CreateObject("Scripting.FileSystemObject")
      lngFile = 0
      lngDelete = 0
      
      If objMyFSO.FileExists(strLong) Then
          lngFile = 1
          lngDelete = 1
      End If
      
      Set objMyFSO = Nothing
      
      If bAction Then
          strAction = AKPID
      Else
          strAction = "AKP_NULL"
      End If
      
      NQExt.CreateEvent lngSev, strShort, strAction, strRes, 0, strLong, "", 0, lngFile, lngDelete
      NQTrace "DoEvent: Exit"

End Sub



Function GetDriveTypeString(ByVal lngType)
      Dim strType
      
      Select Case lngType
              Case 0 
                  strType = "Unknown"
                  
              Case 1
                  strType = "Removable"
                  
              Case 2 
                  strType = "Fixed"
                  
              Case 3
                  strType = "Network"
                  
              Case 4 
                  strType = "CD-ROM"
                  
              Case 5
                  strType = "RAM Disk"
                  
              Case Else
                  strType = "Unexpected Value"
      End Select

      GetDriveTypeString = strType
End Function



Function GetDriveType(Byval strDriveLetter) ' Returns Boolean

      Dim objFSO
      Dim objDrive
      Dim bMonitoredDriveType

      ' Constants returned by Drive.DriveType:
      '         Const DriveTypeUnknown = 0
      '         Const DriveTypeRemovable = 1
      '         Const DriveTypeFixed = 2
      '         Const DriveTypeNetwork = 3
      '         Const DriveTypeCDROM = 4
      '         Const DriveTypeRAMDisk = 5

      NQTrace "GetDriveType: Enter"
      bMonitoredDriveType = False
          
      On Error Resume Next 'OK
      Set objFSO = CreateObject("Scripting.FileSystemObject")
      NQTrace "GetDriveType: Processing drive or disk -> " & strDriveLetter
      If Len(strDriveLetter) > 2 Then 
              If Left(strDriveLetter, 2) = "\\" Then        
                      NQTrace "GetDriveType: Drive is a network share [UNC path]"
              Else
                      NQTrace "GetDriveType: Trimming mount point down to drive letter"
                      strDriveLetter = Left(strDriveLetter, 2)   ' For mount points
              End If
      End If

      NQTrace "GetDriveType: Getting drive object for drive = " & strDriveLetter
      Set objDrive = objFSO.GetDrive(strDriveLetter)
          
      If Not Err.Number = 0 Then
              NQTrace "GetDriveType: Error - unable to get object for this drive - Err.Desc = " & Err.Description
              bMonitoredDriveType = False
      Else
              NQTrace "GetDriveType: Retrieved drive object - drive type = " & GetDriveTypeString(objDrive.DriveType)
              If ((objDrive.DriveType <> 4) And (objDrive.DriveType <> 1)) Then   'CD Drive = 4, removable = 1
                      bMonitoredDriveType = True
              Else
                      If objDrive.DriveType = 4 Then
                              ' We do not want to monitor CD-ROM drives, so return False here
                              bMonitoredDriveType = False
                              NQTrace "GetDriveType: Drive is CD-ROM, so not monitoring it"
                      Else
                              NQTrace "GetDriveType: Drive Type is Removable - ensuring we can get size properties"
                              Dim dTotalDiskSize
                              Dim dFreeDiskSpace
                              bMonitoredDriveType = True
                              dTotalDiskSize = 0.0
                              dFreeDiskSpace = 0.0
                              dTotalDiskSize = objDrive.TotalSize
                              If Not Err.Number = 0 Then
                                      NQTrace "GetDriveType: Error while retrieving total disk size for " & strDriveLetter & " - Err.Num = " & CStr(Err.Number) & " and Err.Description = " & Err.Description             
                                      bMonitoredDriveType = False
                              Else
                                      dFreeDiskSpace = objDrive.FreeSpace
                                      If Not Err.Number = 0 Then
                                              NQTrace "GetDriveType: Error while retrieving free disk size for " & strDriveLetter & " - Err.Num = " & CStr(Err.Number) & " and Err.Description = " & Err.Description                  
                                              bMonitoredDriveType = False
                                      End If
                              End If
                      End If
              End If
      End If
          
      On Error Goto 0

      Set objDrive = Nothing
      Set objFSO = Nothing

      GetDriveType = bMonitoredDriveType

      If bMonitoredDriveType = True Then
              NQTrace "GetDriveType: Exit and returning TRUE (drive is a monitored type)"
      Else
              NQTrace "GetDriveType: Exit and returning FALSE (drive is *not* a monitored type)"
      End If

End Function


Function GetDriveTypeValue(Byval strDriveLetter)

      Dim objFSO
      Dim objDrive

      ' Constants returned by Drive.DriveType:
      '         Const DriveTypeUnknown = 0
      '         Const DriveTypeRemovable = 1
      '         Const DriveTypeFixed = 2
      '         Const DriveTypeNetwork = 3
      '         Const DriveTypeCDROM = 4
      '         Const DriveTypeRAMDisk = 5

      NQTrace "GetDriveTypeValue: Enter"
      GetDriveTypeValue = -1
        
      On Error Resume Next 'OK
      Set objFSO = CreateObject("Scripting.FileSystemObject")

      NQTrace "GetDriveTypeValue: Processing drive or disk -> " & strDriveLetter
      If Len(strDriveLetter) > 2 Then 
              If Left(strDriveLetter, 2) = "\\" Then        
                      ' UNC paths, network shares
                      NQTrace "GetDriveTypeValue: Drive is a network share [UNC path]"
              Else
                      ' Mount points
                      NQTrace "GetDriveTypeValue: Trimming mount point down to drive letter"
                      strDriveLetter = Left(strDriveLetter, 2)
              End If
      End If

      NQTrace "GetDriveTypeValue: Getting drive object for drive = " & strDriveLetter
      Set objDrive = objFSO.GetDrive(strDriveLetter)

      If Not Err.Number = 0 Then
          NQTrace "GetDriveTypeValue: Error - unable to get object for this drive - Err.Desc = " & Err.Description
          GetDriveTypeValue = -1
      Else
          NQTrace "GetDriveType: Retrieved drive object - drive type = " & GetDriveTypeString(objDrive.DriveType)
          GetDriveTypeValue = objDrive.DriveType
      End If
              
      On Error Goto 0

      Set objDrive = Nothing
      Set objFSO = Nothing
      NQTrace "GetDriveTypeValue: Exit"

End Function 



Function DiffLists(strList1, strList2, strDelimiter)

      ' Added to verify local ownership of disk resource
      Dim I ' Long
      Dim J ' Long
      Dim lngCount1
      Dim lngCount2
      Dim strItem1
      Dim strItem2
      Dim bFoundMatch
      Dim strResult
      
      lngCount1 = NQExt.ItemCount(strList1, strDelimiter)
      lngCount2 = NQExt.ItemCount(strList2, strDelimiter)
      
      For I = 1 To lngCount1 ' comparing logical disks (strlist1) to cluster objects (strlist2)
              bFoundMatch = False
              strItem1 = NQExt.Item(strList1, I, strDelimiter) ' next logical disk
              
              For J = 1 To lngCount2
                      strItem2 = NQExt.Item(strList2, J, strDelimiter) ' next cluster object
                      
                      If strItem1 = strItem2 Then ' item is both a local disk and cluster object
                              bFoundMatch = True ' DO NOT add to list
                              Exit For ' move to next logical disk
                      End If
                  
              Next 'J
          
              If Not bFoundMatch Then           ' item is NOT matching on both lists, add to monitor list
                      If strResult = "" Then
                              strResult = strItem1
                      Else
                              strResult = strResult & strDelimiter & strItem1
                      End If
              End If

      Next 'I
      
      For I = 1 To lngCount2      ' comparing cluster objects (strList2) to logical disks (strlist1)
              bFoundMatch = False
              strItem1 = NQExt.Item(strList2, I, strDelimiter)  ' next cluster object
          
              For J = 1 To lngCount1
                      strItem2 = NQExt.Item(strList1, J, strDelimiter) ' next logical disk
          
                      If strItem1 = strItem2 Then ' item is both a local disk and cluster object
                              bFoundMatch = True ' DON'T add to list
                              Exit For ' move to next logical disk
                      End If
              Next 'J
          
              If bFoundMatch = True Then 
                      If strResult = "" Then
                              strResult = strItem1
                      Else
                              strResult = strResult & strDelimiter & strItem1
                      End If
              End If

      Next 'I
      
      DiffLists = strResult

End Function 



Function GetFileSystem(Byval strDriveLetter)
      Dim objFSO
      Dim objDrive

      On Error Resume Next 'OK
      Set objFSO = CreateObject("Scripting.FileSystemObject")
      If Len(strDriveLetter) > 2 Then 
              strDriveLetter = Left(strDriveLetter, 2)   ' For mount points
      End If

      NQTrace "GetFileSystem: strDriveLetter = " & strDriveLetter
      Set objDrive = objFSO.GetDrive(strDriveLetter)

      If Not Err.Number = 0 Then
              GetFileSystem = "Unknown"
      Else
              GetFileSystem = objDrive.FileSystem
      End If

      Set objDrive = Nothing
      Set objFSO = Nothing
      On Error Goto 0

End Function



Function GetXMLSchema(Byval strDetail)
      Dim strTemp
      Dim strLine
      Dim I
      
      For I = 1 To NQExt.ItemCount(strDetail, vbLf)
              strLine = NQExt.Item(strDetail, I, vbLf)
          
              If InStr(UCase(strLine), "</CDEF>") > 0 Then
                      strTemp = strTemp & vbLf & strLine
                      Exit For
              End If
              
              If strTemp = "" Then
                      strTemp = strLine
              Else
                      strTemp = strTemp & vbLf & strLine
              End If
      Next
      
      strTemp = strTemp & vbLf & "        </TABLE>" & vbLf & "    </DATADETAIL>" & vbLf & "</APPMANAGER>"
      GetXMLSchema = strTemp
End Function



' Wrapper for CreateData
Sub DoData(ByVal strDisk, ByVal strType, ByVal strUnit, ByVal varStream, ByVal strLegend, ByVal dblValue, Byval strMsg)

      Dim strDynamicXML
      Dim strDesc
      Dim strObj
      Dim strSchema
      Dim strResourcePath
      
      NQTrace "DoData: Enter"
      
      Select Case UCase(strType)
          Case "USED"
                  If strUnit = "MB" Then
                          strDesc = "Logical Disk Utilization {MB}"
                  Else
                          strDesc = "% Logical Disk Utilization"
                  End If
          Case "GROWTH"
                  strDesc = "% Logical Disk Growth"
          Case "FREE"
                  strDesc = "Logical Disk Space Available {MB}"
      End Select
      
      strObj = "Logical Disk " & strDisk
      strResourcePath = constLogicalDiskObject & strDisk
      
      strDynamicXML = GetDynamicLegendXML(KSName, Application, KSType, strResourcePath, strObj, "", "", strDesc, strUnit)
      strSchema = GetXMLSchema(strMsg)

      NQTrace "DoData: Desc: " & strDesc
      NQTrace "DoData: Legend: " & strLegend
      NQTrace "DoData: DynamicXML: " & strDynamicXML
      NQTrace "DoData: DataMsg: " & strMsg
          
      NQExt.CreateData  varStream, strLegend, strDynamicXML, strResourcePath, dblValue, _
                             strMsg, 0, strSchema,,,, 0
      NQTrace "DoData: Exit"   

End Sub



Sub SetLocalSetting(ByVal strIndex, ByVal varValue)

      Dim intErrorCount
      intErrorCount = 0

      NQTrace "SetLocalSetting: Enter ==> Setting Value: " & varValue & " in Index: " & strIndex

      Do While (Not NQExt.DictionaryInsertValue(strIndex, varValue) = 0)
              NQTrace "SetLocalSetting: Error - unable to store this data in the dictionary"
              If intErrorCount > 3 Then
                      DoEvent PRM_KSERROR, "Error - Unable to store data in the data dictionary", gstrDiskFolderResource, _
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
                                      strIndex & " = " & CStr(varValue), _
                                      False

                      intErrorCount = 0
                      Exit Do
              Else
                      NQExt.NQSleep(500)
                      intErrorCount = intErrorCount + 1
              End If
      Loop

      NQTrace "SetLocalSetting: Exit"  

End Sub



Function GetLocalSetting(ByVal strIndex, ByVal varDefault)
      Dim bOK
      Dim varRet
      
      NQTrace "GetLocalSetting: Enter"    
      bOK = NQExt.DictionaryRetrieveValue(strIndex, varRet)
      
      If CStr(varRet) = "" Then
              GetLocalSetting = CStr(varDefault)
              NQTrace "GetLocalSetting: Dictionary value not found! - setting ret value to " & CStr(varDefault)
      Else
              GetLocalSetting = CStr(varRet)
              NQTrace "GetLocalSetting: Dictionary value found = " & Chr(34) & CStr(varRet) & Chr(34)
      End If
      
      NQTrace "GetLocalSetting: Exit"  
End Function



Sub AddItem(ByRef strArray(), ByVal strKey, ByVal strItem1, ByVal strItem2, ByVal strItem3)
      Dim lngItems

      lngItems = UBound(strArray) + 1
      Redim Preserve strArray(lngItems)

      ' Only append Volume GUID if MO version is greater than 7.7.42
      If (CompVal(gstrWinOSMOVer, constDiskVolumeInterface) = 1) Then
              ' Adding one more parameter for Volume GUID and storing it on array
              NQTrace "AddItem: Adding item to array in index " & lngItems & ":          " & strKey & "|" & strItem1 & "|" & strItem2 & "|" & strItem3
              strArray(lngItems) = strKey & "|" & strItem1 & "|" & strItem2 & "|" & strItem3
      Else
              NQTrace "AddItem: Adding item to array in index " & lngItems & ":          " & strKey & "|" & strItem1 & "|" & strItem2
              strArray(lngItems) = strKey & "|" & strItem1 & "|" & strItem2
      End If
End Sub



Function BuildRecordSet(ByRef objRS)
      Dim strErr

      NQTrace "BuildRecordSet: Enter"

      BuildRecordset = False

      objRS.Fields.Append "Disk", adVarchar, 2
      objRS.Fields.Append "Cluster", adInteger
      objRS.Fields.Append "Owner", adVarchar, 255

      objRS.Open  
      BuildRecordSet = True
      
      If Err.Number <> 0 Then
              strErr = Err.Description
              DoEvent PRM_KSERR, "Error building recordset", gstrDiskFolderResource, "Error initializing recordset:" & vbLf & strErr, False
              NQTrace "BuildRecordSet: Error: " & strErr
      End If

      NQTrace "BuildRecordSet: Exit"   
End Function



Function KnownDisk(ByRef strRS(), ByVal strDisk)

      Dim bFound
      Dim I
      Dim strD
      
      NQTrace "KnownDisk: Enter"  
      bFound = False
      KnownDisk = False

      ' No item is used in index 0
      For I = LBound(strRS) + 1 To UBound(strRS)
              strD = NQExt.Item(strRS(I), 1, "|")
              NQTrace "KnownDisk: Item found in existing recordset = " & CStr(strD)
              
              If UCase(strD) = UCase(strDisk) Then
                      bFound = True
                      Exit for
              End If
      Next

      If bFound = True then
              NQTrace "KnownDisk: Exit - This disk already in dynamic record set (returning TRUE) -> " & strDisk
      Else
              NQTrace "KnownDisk: Exit - This disk is unknown to our single record set (returning FALSE) -> " & strDisk
      End If

      KnownDisk = bFound  
End Function



Function ContainsMetaChars(ByVal strItem)

      Dim bFound
      bFound = False

      If InStr(strItem, "*") > 0 Then
              bFound = True
      ElseIf InStr(strItem, "$") > 0 Then
              bFound = True
      ElseIf InStr(strItem, "]") > 0 Then
              bFound = True
      ElseIf InStr(strItem, "[") > 0 Then
              bFound = True
      ElseIf InStr(strItem, "+") > 0 Then
              bFound = True
      ElseIf InStr(strItem, "(") > 0 Then
              bFound = True
      ElseIf InStr(strItem, ")") > 0 Then
              bFound = True
      ElseIf InStr(strItem, "|") > 0 Then
              bFound = True
      ElseIf InStr(strItem, "^") > 0 Then
              bFound = True
      ElseIf InStr(strItem, "?") > 0 Then
              bFound = True
      ElseIf InStr(strItem, "{") > 0 Then
              bFound = True
      ElseIf InStr(strItem, "}") > 0 Then
              bFound = True
      ElseIf InStr(strItem, ",") > 0 Then
              bFound = True
      ElseIf InStr(strItem, ".") > 0 Then
              bFound = True
      End If

      ContainsMetaChars = bFound
End Function



Function ExcludeDisk(ByVal strDisk)

      Dim I ' Long
      Dim J ' Long
      Dim strTemp
      Dim strCurrentExclude
      Dim bFound
      Dim strNewTemp
      Dim bLabel
      Dim strLabel
      Dim objRegExp
      Dim bRegExpAvailable
      Dim objMyFSO
      Dim objVol
      Dim bMetaCharsUsed
      Dim bMatch
      Dim strEventMsg
      Dim strDetailMsg

      NQTrace "ExcludeDisk: Enter"    
      bFound = False
      bRegExpAvailable = True
      bLabel = False
      bMatch = False

      NQTrace "ExcludeDisk: Processing disk => " & strDisk

      On Error Resume Next 'OK
      Set objRegExp = CreateObject("VBScript.RegExp")
      If Err.Number <> 0 Then
              NQTrace "ExcludeDisk: Warning - unable to load RegExp engine object - cannot use reg expressions here"
              bRegExpAvailable = False
              Err.Clear
      Else
              bRegExpAvailable = True
      End If


      If PRM_USELABEL = "y" Then

              NQTrace "ExcludeDisk: Using volume labels in drives to exclude"

              If Len(strDisk) > 2 Then 

                     ' strDisk is a mount point being monitored - requires WMI to get the volume label identifier
                      Dim objWMI ' Object
                      Dim colItems ' Object
                      Dim objItem ' Object
                      
                      Set objWMI = GetObject("winmgmts:{impersonationLevel=impersonate}!\\.\root\cimv2")
                      If Err.Number <> 0 Then
                              NQTrace "ExcludeDisk: Warning - unable to load WMI - Err.Desc = " & Err.Description
                              Err.Clear
                              Set objRegExp = Nothing
                              On Error GoTo 0
                              Exit Function
                      End If
                      
                      Set colItems = objWMI.ExecQuery("Select * from Win32_Volume")
                      If Right(strDisk, 1) <> "\" then
                              strDisk = strDisk & "\"
                      End If
                      
                      For Each objItem in colItems
                              NQTrace "ExcludeDisk: Matching volume label in list " & UCase(objItem.Name) & " to specified string of " & UCase(strDisk)
                              If UCase(objItem.Name) = UCase(strDisk) Then
                                      strLabel = objItem.Label
                                      Exit For
                              End If
                      Next
                      
                      Set objItem = Nothing
                      Set colItems = Nothing
                      Set objWMI = Nothing
                      
                      If strLabel = "" Then
                              NQTrace "ExcludeDisk: Unable to find volume label as match to mount point being monitored"
                              bLabel = False
                      Else
                              NQTrace "ExcludeDisk: Match found with volume label from WMI"
                              bLabel = True
                      End If
                  
              Else        
                     ' strDisk is the drive letter being monitored
                      Set objMyFSO = CreateObject("Scripting.FileSystemObject")
                      If Err.Number <> 0 Then
                              NQTrace "ExcludeDisk: Warning - unable to load FileSystemObject interface - Err.Desc = " & Err.Description
                              Err.Clear
                      Else
                              Set objVol = objMyFSO.GetDrive(strDisk)
                              If Err.Number <> 0 Then
                                      NQTrace "ExcludeDisk: Warning - GetDrive called for this disk - Err.Desc = " & Err.Description
                                      Err.Clear
                                      ExcludeDisk = True
                                      Set objMyFSO = Nothing    
                                      Set objRegExp = Nothing
                                      On Error GoTo 0
                                      Exit Function
                              Else
                                      strLabel = objVol.VolumeName
                                      If Err.Number <> 0 Then
                                              NQTrace "ExcludeDisk: Warning - Unable to get volume label for this drive - Err.Desc = " & Err.Description
                                              Err.Clear
                                      Else
                                              NQTrace "ExcludeDisk: Volume label for disk " & strDisk & " is " & Chr(34) & strLabel & Chr(34)
                                              bLabel = True
                                      End If
                                      Set objVol = Nothing
                              End If
                              
                              Set objMyFSO = Nothing      
                      End If
                  
              End If
      Else
              NQTrace "ExcludeDisk: User NOT entering disks to exclude by volume label"
      End If  ' End if using volume label

          
      For I = 1 To NQExt.ItemCount(PRM_DISKS_TO_EXCLUDE, ",")

              strTemp = UCase(NQExt.Item(PRM_DISKS_TO_EXCLUDE, I, ","))
              strCurrentExclude = strTemp

              NQTrace "ExcludeDisk: Checking " & UCase(strTemp) & " against " & UCase(strDisk)
              If (UCase(strDisk) = UCase(strTemp)) Then
                      NQTrace "ExcludeDisk: This is a match - we will exclude this disk"
                      bFound = True
                      Exit For
              ElseIf ( (Right(strDisk, 1) = ":") And UCase(Left(strDisk, Len(strDisk) - 1)) = UCase(strTemp) ) Then
                      NQTrace "ExcludeDisk: This is a match (after comparing user entry without colon on monitored disk) - we will exclude this disk"
                      bFound = True
                      Exit For
              End If

              ' For checking volume labels
              If bLabel = True Then
                      NQTrace "ExcludeDisk: Checking " & UCase(strTemp) & " against volume label " & UCase(strLabel)
                      If UCase(strLabel) = UCase(strTemp) Then
                              NQTrace "ExcludeDisk: This is a match via volume label - we will exclude this disk"
                              bFound = True
                              Exit For
                      End If
              End If    


              ' Look for use of regular expressions and wildcards
              bMetaCharsUsed = False
              bMetaCharsUsed = ContainsMetaChars(strTemp)
              If bRegExpAvailable = True And bMetaCharsUsed = True Then

                      strNewTemp = ""
                      If (InStr(strTemp, "*") > 0) Then
                              NQTrace "ExcludeDisk: Substituting asterisk wildcards user entered with regular expression variation"
                              For J = 1 To NQExt.ItemCount(strTemp, "*")
                                      If strNewtemp = "" Then
                                              strNewTemp = NQExt.Item(strTemp, J, "*")
                                      Else
                                              strNewTemp = strNewTemp & ".*" & NQExt.Item(strTemp, J, "*")
                                      End If
                              Next
                      End If
                      
                      If strNewTemp <> "" Then
                              NQTrace "ExcludeDisk: Assigning " & strNewTemp & " to strTemp"
                              strTemp = strNewTemp
                      End If
                      
                      objRegExp.Pattern = strTemp
                      objRegExp.IgnoreCase = True

                      On Error Resume Next
                      If bLabel = True Then
                              NQTrace "ExcludeDisk: Comparing volume label = " & Chr(34) & LCase(strLabel) & Chr(34) & " to expression " & Chr(34) & LCase(strTemp) & Chr(34)
                              bMatch = objRegExp.Test(strLabel)
                      Else
                              NQTrace "ExcludeDisk: Comparing disk = " & Chr(34) & LCase(strDisk) & Chr(34) & " to expression " & Chr(34) & LCase(strTemp) & Chr(34)
                              bMatch = objRegExp.Test(strDisk)
                      End If

                      If Err.Number <> 0 Then
                              strEventMsg = "Error occurred comparing drive or volume label with exclusion string"
                              strDetailMsg = "An error occurred using this expression specified in the " & vbCrLf & Chr(34) & _
                                             "Drives to exclude" & Chr(34) & " parameter: " & Chr(34) & strTemp & Chr(34) & _
                                             vbCrLf & vbCrLf & "Error Detail: " & CStr(Err.Description)
                              NQTrace "ExcludeDisk: Error occurred using reg expression engine [exiting and returning False]; Detail: " & strDetailMsg
                              DoEvent PRM_KSERR, strEventMsg, gstrDiskFolderResource, strDetailMsg, False
                              On Error GoTo 0
                              Exit For
                      End If
                      On Error GoTo 0

                      If bMatch = True Then    
                              bFound = True
                              NQTrace "ExcludeDisk: Expression passed - this drive is to be excluded"
                              Exit For
                      Else
                              NQTrace "ExcludeDisk: Expression failed - no match on expression with this drive, so continuing"
                      End If          
                  
              End If


              ' ENG311086: If a user uses asterisks but doesn't delimit all metacharacters properly, and no
              ' match is found to exclude the drive thus far, let's do wildcard matching
              If bFound = False then
              
                      NQTrace "ExcludeDisk: No match found using regular expressions, so checking for asterisk at end of specified drive to exclude"

                      ' Unable to use regular expressions, so in this case, check for "a disk starting with ..."
                      If Right(strCurrentExclude, 1) = "*" Then

                              strCurrentExclude = Left(strCurrentExclude, Len(strCurrentExclude) - 1)
                              If bLabel = True Then
                                      If Len(strLabel) >= Len(strCurrentExclude) Then
                                              NQTrace "ExcludeDisk: [Wildcard use] Comparing " & Left(UCase(strLabel), Len(strCurrentExclude)) & " to " & strCurrentExclude
                                              If Left(UCase(strLabel), Len(strCurrentExclude)) = strCurrentExclude Then
                                                      NQTrace "ExcludeDisk: [Wildcard use] Match made - so excluding this drive" 
                                                      bFound = True
                                                      Exit For
                                              End If
                                      End If
                              Else
                                      If Len(strDisk) >= Len(strCurrentExclude) Then
                                              NQTrace "ExcludeDisk: [Wildcard use] Comparing " & Left(UCase(strDisk), Len(strCurrentExclude)) & " to " & strCurrentExclude
                                              If Left(UCase(strDisk), Len(strCurrentExclude)) = strCurrentExclude Then
                                                      NQTrace "ExcludeDisk: [Wildcard use] Match made - so excluding this drive" 
                                                      bFound = True
                                                      Exit For
                                              End If
                                          
                                      End If
                                  
                              End If
                           
                      End If  ' End if wildcard used on right
              
              End If  ' End if reg expr match not found
          
      Next

      If bRegExpAvailable = True Then
              Set objRegExp = Nothing
      End If

      ExcludeDisk = bFound

      If bFound = True Then
              NQTrace "ExcludeDisk: Exit and returning TRUE (disk should be excluded)"
      Else
              NQTrace "ExcludeDisk: Exit and returning TRUE (disk should NOT be excluded)"
      End If

End Function



Function IsSharedDisk(ByVal strCheckDisk)

      Dim lngRC
      Dim lngCount
      Dim strDisks
      Dim strErr
      Dim strDisk
      Dim strTemp
      Dim strNode
      Dim I ' Long   
      Dim lngSharedDisk ' Return 0 for local disk
      
      NQTrace "IsSharedDisk: Enter"

      lngSharedDisk = 0  
      
      lngCount = 0
      If strCurrentIterDiskState <> "" Then
              strDisks = strCurrentIterDiskState
              lngCount = NQExt.ItemCount(strDisks, ",")
      End If
      
      For I = 1 To lngCount

              ' strDisks string will be in the format of VolName@Node#GIUD,VolName@Node#GIUD,VolName@Node#GIUD for 7.6.293.0 MO version and later. 
              ' eg: "Q:@BLRDVAM6197N2#\\?\Volume{173c9166-cf89-11df-b46e-005056887336}\,Disk3Partition1@BLRDVAM6197N2#\\?\Volume{173c9166-cf89-11df-b46e-005056887336}\"
              ' Splitting Disks and Node separately.
              strTemp = NQExt.Item(strDisks, I, ",")
              If (CompVal(gstrWinOSMOVer, constDiskVolumeInterface) = 1) Then
                      strTemp = NQExt.Item(strTemp, 1, "#")
              End If
              strDisk = NQExt.Item(strTemp, 1, "@")
              strNode = NQExt.Item(strTemp, 2, "@")       

              If ( (UCase(strCheckDisk) = UCase(strDisk)) And (UCase(gstrMachineName) = UCase(strNode)) ) Then      
                      lngSharedDisk = 2    ' Shared and active disk
                      NQTrace "IsSharedDisk: Disk " & CStr(strCheckDisk) & " is shared and active"
                      Exit For
              Elseif UCase(strCheckDisk) = UCase(strDisk) Then
                      lngSharedDisk = 1    ' Shared but inactive disk
                      NQTrace "IsSharedDisk: Disk " & CStr(strCheckDisk) & " is shared and inactive"
                      Exit For
              End If
      Next

      IsSharedDisk = lngSharedDisk

      If lngSharedDisk = 0 Then
              NQTrace "IsSharedDisk: Exit and returning 0 [disk is not shared]"
      Else
              NQTrace "IsSharedDisk: Exit and returning " & CStr(lngSharedDisk) & " [disk is shared]"
      End If
      
End Function



Sub AddClusterDisksToRS(ByRef strRS())

      Dim lngRC
      Dim lngCount
      Dim strDisks
      Dim strErr
      Dim strDisk
      Dim strNode
      Dim strTemp
      Dim strTemp1
      Dim strGuid
      Dim I ' Long
      Dim J ' Long
      Dim nSize
      Dim strOverrideDisk
      Dim strPaths
      Dim strLogicalDisk
      Dim bSkipGUIDCompare
          
      NQTrace "AddClusterDisksToRS: Enter"
      If (CompVal(gstrWinOSMOVer, constDiskVolumeInterface) = 1) Then
              bSkipGUIDCompare = False
      Else
              ' WinOS MO is backlevel - skip GUID comparisons
              bSkipGUIDCompare = True
      End If
      
      
      lngCount = 0
      If strCurrentIterDiskState <> "" Then
              strDisks = strCurrentIterDiskState
              lngCount = NQExt.ItemCount(strDisks, ",")
      End If
      
      For I = 1 To lngCount

              strGuid = ""
              
              If (CompVal(gstrWinOSMOVer, constDiskVolumeInterface) = 1) Then
                      strTemp = NQExt.Item(strDisks, I, ",")
                      strTemp1 = NQExt.Item(strTemp, 1, "#")
                      strGuid = NQExt.Item(strTemp, 2, "#")
                      strDisk = NQExt.Item(strTemp1, 1, "@")
                      strNode = NQExt.Item(strTemp1, 2, "@")
              Else
                      strTemp = NQExt.Item(strDisks, I, ",")
                      strDisk = NQExt.Item(strTemp, 1, "@")
                      strNode = NQExt.Item(strTemp, 2, "@")
              End If
              
              If PRM_DISKS_TO_INCLUDE <> "" Then         
                      For J = 1 To NQExt.ItemCount(PRM_DISKS_TO_INCLUDE, ",")
                              strOverrideDisk = NQExt.Item(PRM_DISKS_TO_INCLUDE, J, ",")
                              If Len(strOverrideDisk) < 2 Then
                                      strOverrideDisk = strOverrideDisk & ":"
                              End If

                              If ((UCase(strOverrideDisk) = UCase(strDisk))) And (Not KnownDisk(strRS, strDisk)) And Not ExcludeDisk(strDisk) And (UCase(strNode) = UCase(gstrMachineName)) Then        
                                      NQTrace "AddClusterDisksToRS: Adding shared override disk to final recordset" & strDisk & ", node " & strNode
                                      AddItem strRS, strDisk, "1", strNode, strGuid
                              End If
                      Next 

              Elseif (Not KnownDisk(strRS, strDisk)) And Not ExcludeDisk(strDisk) And (UCase(strNode) = UCase(gstrMachineName)) Then

                      If ( (InStr(UCase(strDisk), "DISK") > 0) And (InStr(UCase(strDisk), "PARTITION") > 0) ) And Not (Mid(strDisk, 2, 1) = ":") Then
                              ' ENG309425/ENG314282: A partition identified by DiskXPartionY which does not have a drive letter, and
                              ' as we ignore these during discovery, we won't monitor them if picked up dynamically here as well
                              NQTrace "AddClusterDisksToRS: Warning - NOT adding shared disk = " & strDisk & " for node " & strNode & " - this disk does not have a drive letter or valid path, so excluding it" 
                      Else
                              NQTrace "AddClusterDisksToRS: Adding shared disk to final recordset = " & strDisk & ", node " & strNode
                              AddItem strRS, strDisk, "1", strNode, strGuid
                      End If
              Else
                      NQTrace "AddClusterDisksToRS: NOT adding shared disk = " & strDisk & " for node " & strNode & " - this disk is either known already, is in the exclude list, or is not accessible by this node."
              End If
      Next        

      
      ' Add Mount Points if any
      If PRM_MOUNTPOINTS = "y" Then
              NQTrace "AddClusterDisksToRS: User selected to monitor mount points, so getting list of mount points"
              strPaths = GetMountPoints()
              If strPaths <> "" Then
                      For I = 1 To NQExt.ItemCount(strPaths, ",")
                              strDisk = NQExt.Item(strPaths, I, ",")
                              strDisk = Left(strDisk, Len(strDisk) - 1)
                              strLogicalDisk = Left(strDisk, 2)              
                              
                              If PRM_DISKS_TO_INCLUDE <> "" Then         
                                      ' If user enters mount point on cluster agent in Drives to Monitor, allow it and do as many 
                                      ' logical checks as necessary to ensure disk can be monitored (eg. we have 
                                      ' already found it in this case)
                                      For J = 1 To NQExt.ItemCount(PRM_DISKS_TO_INCLUDE, ",")
                                              strOverrideDisk = NQExt.Item(PRM_DISKS_TO_INCLUDE, J,, ",")
                                              If ((UCase(strOverrideDisk) = UCase(strDisk))) And (Not KnownDisk(strRS, strDisk)) _
                                                             And Not ExcludeDisk(strDisk) And (IsSharedDisk(strLogicalDisk) = 2) Then        
                                                      NQTrace "AddClusterDisksToRS: Adding shared override (mount point) to final recordset to monitor: " & strDisk
                                                      AddItem strRS, strDisk, "2", "", ""
                                              End If
                                      Next
                                  
                              ElseIf (Not strDisk = "") And (Not KnownDisk(strRS, strDisk)) And (GetDriveType(strDisk) = True) And (Not ExcludeDisk(strDisk)) And (IsSharedDisk(strLogicalDisk) = 2) Then  
                                      NQTrace "AddClusterDisksToRS: Adding shared (mount point) to final recordset to monitor: " & strDisk
                                      AddItem strRS, strDisk, "2", "", ""
                              Else
                                      NQTrace "AddClusterDisksToRS: NOT adding shared disk mount point: " & strDisk & " - the disk is already known, not a monitored type, or is in the exclude list"
                              End If              
                      Next
              End If
      End If ' End if monitoring mount points

      
      NQTrace "AddClusterDisksToRS: Exit"
  
End Sub



Sub AddLocalDisksToRS(ByRef strRS())

      Dim lngCount
      Dim strDisks
      Dim strErr
      Dim strDisk
      Dim strLogicalDisk
      Dim I ' Long
      Dim lngDiskType
      Dim strPaths
          
      NQTrace "AddLocalDisksToRS: Enter"    
      
      NQTrace "AddLocalDisksToRS: PRM_DISKS_TO_INCLUDE = " & PRM_DISKS_TO_INCLUDE
      If PRM_DISKS_TO_INCLUDE = "" Then
              Dim varDisks
              Dim varNothing

              varDisks = objNT.Disk.EnumLogicalDisk()
              
              strDisks = CStr(varDisks)
              NQTrace "AddLocalDisksToRS: Logical disks found attached to this computer = " & Chr(34) & strDisks & Chr(34)
              varDisks = varNothing
      Else
              strDisks = PRM_DISKS_TO_INCLUDE
      End If
      
      NQTrace "AddLocalDisksToRS: strDisks = " & strDisks
      
      For I = 1 To NQExt.ItemCount(strDisks, ",")
              strDisk = NQExt.Item(strDisks, I, ",")
              
              If Len(strDisk) < 2 Then
                      strDisk = strDisk & ":"
              End If      

              If (Not KnownDisk(strRS, strDisk)) And (GetDriveType(strDisk) = True) And (Not ExcludeDisk(strDisk)) And (IsSharedDisk(strDisk) = 0) Then
                      lngDiskType = GetDriveTypeValue(strDisk)
                      If (lngDiskType = 1 Or lngDiskType = 4) Then 
                              NQTrace "AddLocalDisksToRS: Adding removable disk to list of disks to monitor: " & strDisk
                              AddItem strRS, strDisk, "3", "", ""   ' Removable Device
                      Elseif (lngDiskType <> -1) Then 
                              NQTrace "AddLocalDisksToRS: Adding local disk to list of disks to monitor: " & strDisk
                              AddItem strRS, strDisk, "0", "", ""   ' Local Device
                      End If
              Else 
                      NQTrace "AddLocalDisksToRS: NOT adding private disk to recordset for monitoring: " & strDisk & " - disk is shared, already known about, is in the exclude list, or is an unmonitored type"
              End If

      Next

      ' Add Mount Points if any - NOTE: added check for PRM_DISKS_TO_INCLUDE, which is to ensure that the user
      ' has not entered anything in Drives to Monitor, which is an override for dynamic enumeration and
      ' thus we do not want to and find mount points here since they have specified what to monitor
      If PRM_MOUNTPOINTS = "y" And PRM_DISKS_TO_INCLUDE = "" Then
      
              NQTrace "AddLocalDisksToRS: User selected to monitor mount points (and did not specify inclusion list), so getting list of mount points"
              strPaths = GetMountPoints()
              If strPaths <> "" Then
                      For I = 1 To NQExt.ItemCount(strPaths, ",")
                              strDisk = NQExt.Item(strPaths, I, ",")
                              strDisk = Left(strDisk, Len(strDisk) - 1)
                              strLogicalDisk = Left(strDisk, 2)                          
                              
                              If (Not strDisk = "") And (Not KnownDisk(strRS, strDisk)) And (GetDriveType(strDisk) = True) And (Not ExcludeDisk(strDisk))  And (IsSharedDisk(strLogicalDisk) = 0) Then
                                      NQTrace "AddLocalDisksToRS: Adding new local disk to those that will be monitored: " & strDisk
                                      lngDiskType = GetDriveTypeValue(strDisk)
                                      If (lngDiskType = 1 Or lngDiskType = 4) Then 
                                              AddItem strRS, strDisk, "3", "", ""   'Removable Device
                                      Elseif (lngDiskType <> -1) Then 
                                              AddItem strRS, strDisk, "2", "", ""   'Mount points
                                      End If
                              Else
                                      NQTrace "AddLocalDisksToRS: Not adding private mount point = " & strDisk & " - disk is already known about, is an unmonitored type, is shared, or is in exclude list"
                              End If
                      Next
              End If
      End If
      
      NQTrace "AddLocalDisksToRS: Exit"  
End Sub



Function MakeString(ByVal strMsg, ByVal dblMBFree, ByVal dblPercent, ByVal dblDiskGrowth)

      Dim strTemp1
      Dim strTemp2
      Dim strSign

      NQTrace "MakeString: Enter with strMsg " & Chr(34) & strMsg & Chr(34)
      
      strTemp1 = NQExt.Item(strMsg, 1, "*")
      strTemp2 = NQExt.Item(strMsg, 2, "*")
      
      If CDbl(dblMBFree) <= CDbl(THRESHOLD_MB) Then
              strSign = "<="
      Else
              strSign = ">"
      End If

      strMsg = strTemp1 & strSign & strTemp2

      strTemp1 = NQExt.Item(strMsg, 1, "!")
      strTemp2 = NQExt.Item(strMsg, 2, "!")

      If CDbl(dblPercent) >= CDbl(THRESHOLD_PERCENTAGE) Then
              strSign = ">="
      Else
              strSign = "<"
      End If
      
      strMsg = strTemp1 & strSign & strTemp2

      strTemp1 = NQExt.Item(strMsg, 1, "^")
      strTemp2 = NQExt.Item(strMsg, 2, "^")
      
      If CDbl(dblDiskGrowth) >= CDbl(THRESHOLD_GROWTH) Then
              strSign = ">="
      Else
              strSign = "<"
      End If

      MakeString = strTemp1 & strSign & strTemp2

      NQTrace "MakeString: Exit with " & Chr(34) & strTemp1 & strSign & strTemp2 & Chr(34)
End Function



Function CheckDiskSpace(ByVal strDisk, ByVal lngCluster, ByRef strRow) ' Returns Boolean

      Dim strDiskLetter
      Dim strDiskToCheck
      Dim dblTotal
      Dim dblFree
      Dim bOK
      Dim dblPercentInUse
      Dim dblMBTotal
      Dim dblMBFree
      Dim dblMBPrevSpaceUsed
      Dim dblMBCurrSpaceUsed
      Dim dblDiskGrowth
      Dim strMBPrevSpaceUsed
      Dim strComment
      Dim strEventMsg
      Dim strEventMsg2
      Dim strDataMsg1
      Dim strDataMsg2
      Dim strDataMsg3 ' For Disk Growth data collection
      Dim strDataMsg4 ' For Disk Growth data collection
      Dim strDriveLetter

      NQTrace "CheckDiskSpace: Enter"
      strMBPrevSpaceUsed = ""
      
      NQTrace "CheckDiskSpace: Thresholds for drive letter << " & Trim(strDisk) & " >> are THRESHOLD_MB = " & THRESHOLD_MB & _
              ", THRESHOLD_PERCENTAGE = " & THRESHOLD_PERCENTAGE & " and THRESHOLD_GROWTH = " & THRESHOLD_GROWTH
      
      Select Case CLng(lngCluster)
              Case 0
                      If GetDriveTypeValue(strDisk) = 3 Then
                              strComment = "Network"
                      Else
                              strComment = "Local"
                      End If
              Case 1
                      strComment = "Shared"
              Case 2
                      strComment = "Mount Point"
              Case 3
                      strComment = "Removable Device"
      End Select      
      
      strDiskToCheck = strDisk & "\"
          
      ' ENG277838: strDriveLetter variable is only used for unique identification in
      ' storing info in the local repository, so use strdisk without appended slash
      strDriveLetter = strDisk
          
      NQTrace "CheckDiskSpace: strDiskToCheck = " & strDiskToCheck & " and strDriveLetter = " & strDriveLetter
      strEventMsg = BuildXMLHeader("EVENT") & vbLf & BuildXMLTableHeader("NT_DiskSpace", "Logical Disk Space", "Drive,Comment,Total Space (MB),Free Space (MB),% Used,Disk Growth (%),Free Space - TH (MB),Disk Used - TH (%),Disk Growth TH - (%)")
      strDataMsg1 = BuildXMLHeader("DATA") & vbLf & _
          BuildXMLTableHeader("NT_DiskSpace: Free Space by MegaByte", "Free Space by MegaByte", "Logical Disk,Free Space (MB),Total Space (MB),Disk Used (%),Threshold")

      strDataMsg2 = BuildXMLHeader("DATA") & vbLf & _
          BuildXMLTableHeader("NT_DiskSpace : Disk Utilization by Percentage", "Utilization by Percentage", "Logical Disk,Free Space (MB),Total Space (MB),Disk Used (%),Threshold")

      strDataMsg3 = BuildXMLHeader("DATA") & vbLf & _
          BuildXMLTableHeader("NT_DiskSpace : Disk Growth by Percentage", "Disk Growth by Percentage", "Logical Disk,Previous Disk Space (MB),Current Disk Space (MB),Disk Growth (%),Threshold")
                  
      strDataMsg4 = BuildXMLHeader("DATA") & vbLf & _
          BuildXMLTableHeader("NT_DiskSpace : Disk Utilization by MegaByte", "Utilization by MegaByte", "Logical Disk,Free Space (MB),Total Space (MB),Disk Used (MB),Threshold")


      ' Total Disk Size
      ' Free Disk Space Available
      On Error Resume Next 'OK
      Dim varTotal
      Dim varFree

      NQTrace "CheckDiskSpace: Calling LDiskSpaceEx() with drive letter = " & strDiskToCheck
      bOK = objNT.Disk.LDiskSpaceEx(strDiskToCheck, varTotal, varFree)
      NQTrace "CheckDiskSpace: LDiskSpaceEx returned bOK = " & CStr(bOK) & ", Err.Number = " & Err.Number & ", Err.Desc = " & Err.Description
      
      dblTotal = CDbl(varTotal)
      dblFree = CDbl(varFree)

      ' If error occurred during MO call, do not proceed with further calculations
      If bOK = False Or Err.Number <> 0 Then

              If bOK = False Then
                      ' Drive could not be accessed as specified - do not continue with monitoring it
                      strEventMsg = "AppManager could not retrieve disk space information for drive" & vbLf & _
                               strDiskToCheck & ". The drive does not exist or was not accessible by the user" & vbLf & _
                               "account running the NetIQ Client Resource Monitor service."
              Else
                      ' Exception thrown from MO - perhaps cluster disk related
                      strEventMsg = "Free (bytes): "  & CStr(dblFree) & vbLf & _
                                    "Total (bytes): " & CStr(dblTotal) & vbLf & _
                                    "Disk: "  & strDiskToCheck & vbLf & _
                                    "Input: " & strDisk & ", " & CStr(lngCluster) 
                  
                      If CLng(lngCluster) = 1 Then
                              strEventMsg = strEventMsg & vbLf & vbLf & "It is possible the cluster disk was in transition, or that" & vbLf & _
                                       "the NetIQmc service does not have permission to access the drive over the network"
                      End If
              End If
          
              DoEvent PRM_KSERR, "Error occurred while collecting statistics for drive " & strDiskToCheck, gstrDiskFolderResource, strEventMsg, False
              NQTrace "CheckDiskSpace: Error occurred while calling LDiskSpaceEx - msg: " & strEventMsg
              CheckDiskSpace = False  ' Don't raise another alert for this
              On Error GoTo 0
              Exit Function
      End If
      
      On Error GoTo 0

      ' Convert values from MO from Bytes to MegaBytes
      dblMBTotal = dblTotal / (1024.0 * 1024.0)
      dblMBTotal = FormatNumber(dblMBTotal, 2)

      dblMBFree = dblFree / (1024.0 * 1024.0)
      dblMBFree = FormatNumber(dblMBFree, 2)

      ' Ignore the disk if the user chose not to monitor those of certain size
      NQTrace "CheckDiskSpace: dblMBTotal = " & CStr(dblMBTotal)
      If (PRM_IGNORESMALL = "y" And (CDbl(dblMBTotal) <= CDbl(PRM_SMALLSIZE))) Then 
              NQTrace "CheckDiskSpace: Skipping this disk as its size is less than what user wants to monitor"
              CheckDiskSpace = False
              Exit Function
      Else
              NQTrace "CheckDiskSpace: Disk is of minimum size to monitor, or user not excluding disks based on size"
      End If

      ' Calculate percentage of current disk utilization
      ' Disk space currently in use (dblMBCurrSpaceUsed) is the amount of the total that is not free
      If dblMBTotal = 0 Then
              dblPercentInUse = 0.0
              dblMBCurrSpaceUsed = 0.0
      Else
              dblMBCurrSpaceUsed = dblMBTotal - dblMBFree
              dblMBCurrSpaceUsed = FormatNumber(dblMBCurrSpaceUsed, 2)

              dblPercentInUse = (dblMBCurrSpaceUsed / dblMBTotal) * 100
              dblPercentInUse = FormatNumber(dblPercentInUse, 2)
      End If


      ' Disk Growth
      Dim bLastIterInactive
      bLastIterInactive = False
      If glngJobIteration > 1 And bIsCluster = True Then
              bLastIterInactive = IsPrevIterDiskInactive(strDisk)
      End If  
          
      If glngJobIteration > 1 And bLastIterInactive = False Then      
              NQTrace "CheckDiskSpace: Disk was active on this computer last iteration - checking growth of this disk since last iteration"
              ' There is no such thing as previous disk size stored if on first job iteration,
              ' so only check after the first one.
              strMBPrevSpaceUsed = GetLocalSetting("_NQ_LogicalDisk_DISK_GROWTH_" & gstrJobID & "_" & strDriveLetter, "")
              NQTrace "CheckDiskSpace: Value of strMBPrevSpaceUsed = " & Chr(34) & strMBPrevSpaceUsed & Chr(34) & " for _NQ_LogicalDisk_DISK_GROWTH_" & gstrJobID & "_" & strDriveLetter & " for this job iteration of #" & CStr(glngJobIteration)
      Else
              NQTrace "CheckDiskSpace: Not checking disk growth since this is iter 1 or this disk was inactive last iteration"
      End If

      dblDiskGrowth = 0.0
      dblMBPrevSpaceUsed = 0.0
          
      If (strMBPrevSpaceUsed <> "") Then
              dblMBPrevSpaceUsed = CDbl(strMBPrevSpaceUsed)
              If (dblMBPrevSpaceUsed = 0) Then
                      dblDiskGrowth = dblMBCurrSpaceUsed * 100.0
              Else
                      dblDiskGrowth = ((dblMBCurrSpaceUsed - dblMBPrevSpaceUsed) / dblMBPrevSpaceUsed) * 100.0
              End If
                      
              dblDiskGrowth = CDbl(FormatNumber(dblDiskGrowth, 2))
                      
              NQTrace "CheckDiskSpace: Previous Disk Size (in MB) : " & CStr(dblMBPrevSpaceUsed)
              NQTrace "CheckDiskSpace: Current Disk Size (in MB): " & CStr(dblMBCurrSpaceUsed)
              NQTrace "CheckDiskSpace: Percent Disk Growth: " & CStr(dblDiskGrowth)
      Else
              NQTrace "CheckDiskSpace: No previous disk space usage value, so storing 0 for growth for this drive and iteration"
      End If

      ' Save data point for disk space in use for this drive to the local repository
      SetLocalSetting "_NQ_LogicalDisk_DISK_GROWTH_" & gstrJobID & "_" & strDriveLetter, CStr(dblMBCurrSpaceUsed)

      ' Start constructing result messages
      strRow = BuildXMLRowEvent(strDisk & "^" & strComment & "^" & FormatNumber(dblMBTotal, 2) & "^" & _
                                    FormatNumber(dblMBFree, 2) & "^" & FormatNumber(dblPercentInUse, 2) & "^" & _
                                    FormatNumber(dblDiskGrowth, 2) & "^" & CStr(THRESHOLD_MB) & "^" & _
                                    CStr(THRESHOLD_PERCENTAGE) & "^" & CStr(THRESHOLD_GROWTH), _
                                    dblMBFree, dblPercentInUse, dblDiskGrowth)

      If(Len(PRM_DRIVE_I) > 0 Or Len(PRM_DRIVE_E) > 0) Then
              strEventMsg = strEventMsg & vbLf & strRow & vbLf & BuildXMLTableFooter & vbLf & gstrHelpCardXML & vbLf & BuildXMLFooter("EVENT")
      Else
              strEventMsg = strEventMsg & vbLf & strRow & vbLf & BuildXMLTableFooter & vbLf & BuildXMLFooter("EVENT")
      End If      
      

      strDataMsg1 = strDataMsg1 & vbLf & BuildXMLRowData(strDisk & "^" & FormatNumber(dblMBFree, 2) & "^" & _
          FormatNumber(dblMBTotal, 2) & "^" & FormatNumber(dblPercentInUse, 2) & "^" & CStr(THRESHOLD_MB)) & vbLf & _
          BuildXMLTableFooter & vbLf & BuildXMLFooter("DATA")
                  
      strDataMsg2 = strDataMsg2 & vbLf & BuildXMLRowData(strDisk & "^" & FormatNumber(dblMBFree, 2) & "^" & _
          FormatNumber(dblMBTotal, 2) & "^" & FormatNumber(dblPercentInUse, 2) & "^" & CStr(THRESHOLD_PERCENTAGE)) & vbLf & _
          BuildXMLTableFooter & vbLf & BuildXMLFooter("DATA")
          
      strDataMsg3 = strDataMsg3 & vbLf & BuildXMLRowData(strDisk & "^" &  FormatNumber(dblMBPrevSpaceUsed, 2) & "^" & _       
          FormatNumber(dblMBCurrSpaceUsed, 2) & "^" & FormatNumber(dblDiskGrowth, 2) & "^" & CStr(THRESHOLD_GROWTH)) & vbLf & _
          BuildXMLTableFooter & vbLf & BuildXMLFooter("DATA")
                  
      strDataMsg4 = strDataMsg4 & vbLf & BuildXMLRowData(strDisk & "^" & FormatNumber(dblMBFree, 2) & "^" & _
          FormatNumber(dblMBTotal, 2) & "^" & FormatNumber(dblMBCurrSpaceUsed, 2) & "^" & "N/A") & vbLf & _
          BuildXMLTableFooter & vbLf & BuildXMLFooter("DATA")

      If PRM_XML = "n" Then
              strEventMsg2 = strDisk & " Free: " & FormatNumber(dblMBFree, 2) & " MB * Threshold " & CStr(THRESHOLD_MB) & " MB" & _
                  ", Util = " & FormatNumber(dblPercentInUse, 2) & "% ! Threshold " & CStr(THRESHOLD_PERCENTAGE) & _
                  "%. (Total = " & FormatNumber(dblMBTotal, 2) & " MB). Disk Growth = " & FormatNumber(dblDiskGrowth, 2) & "% ^ Threshold " & CStr(THRESHOLD_GROWTH) & "%."
              strEventMsg = MakeString(strEventMsg2, dblMBFree, dblPercentInUse, dblDiskGrowth)
              strRow = strEventMsg
      End If


      ' Check for threshold crossings
      NQTrace "CheckDiskSpace: THRESHOLD_MB = " & THRESHOLD_MB & " ===> dblMBFree = " & CStr(dblMBFree)
      NQTrace "CheckDiskSpace: THRESHOLD_PERCENTAGE = " & THRESHOLD_PERCENTAGE & " ===> dblPercentInUse = " & CStr(dblPercentInUse)
      NQTrace "CheckDiskSpace: THRESHOLD_GROWTH = " & THRESHOLD_GROWTH & " ===> dblDiskGrowth = " & CStr(dblDiskGrowth)

      If ( (PRM_EVENT_ON_ALLTHRESH = "y") And (CDbl(dblMBFree) < CDbl(THRESHOLD_MB)) And (CDbl(dblPercentInUse) > CDbl(THRESHOLD_PERCENTAGE)) ) Then

              ' User requires both free space and disk utilization thresholds to be crossed, and they are
              NQTrace "CheckDiskSpace: Both free space and utilization thresholds were crossed, so an event will be raised if user wanted one for this."
              CheckDiskSpace = True
              
              If PRM_DOEVENT = "y" And PRM_EVENT_INDIVIDUAL = "y" Then
                      ' User wants separate events for each disk
                      DoEvent PRM_SEV, "Disk " & strDisk & " has exceeded both disk utilization and available space thresholds.", constLogicalDiskObject & strDisk, strEventMsg, True
              End If
          
      ElseIf (PRM_EVENT_ON_ALLTHRESH = "n") And ( (CDbl(dblMBFree) < CDbl(THRESHOLD_MB)) Or (CDbl(dblPercentInUse) > CDbl(THRESHOLD_PERCENTAGE)) Or ((PRM_IGNORE_GROWTH = "n") And (CDbl(dblDiskGrowth) > CDbl(THRESHOLD_GROWTH))) ) Then

              NQTrace "CheckDiskSpace: One or more thresholds were crossed, so an event will be raised if user wanted one for this."
              CheckDiskSpace = True
              
              If PRM_DOEVENT = "y" And PRM_EVENT_INDIVIDUAL = "y" Then
                      ' User wants separate events for each disk
                      DoEvent PRM_SEV, "Disk " & strDisk & " has exceeded one or more threshold settings.", constLogicalDiskObject & strDisk, strEventMsg, True
              End If
          
      Else
              NQTrace "CheckDiskSpace: No threshold crossing took place given the user's choices, so no event will be created"
              CheckDiskSpace = False
      End If

      ' Data Collection
      If PRM_DATAA = "y" Then
              DoData strDisk, "free", "MB", strDisk & "AVAIL^^MB", "Ldsk: " & strDisk & " AVAIL^^MB", dblMBFree, strDataMsg1
      End If
      
      If PRM_DATAU = "y" Then
              DoData strDisk, "used", "%", strDisk & "USED^^%", "Ldsk: " & strDisk & " USED^^%", (dblPercentInUse), strDataMsg2
              
              ' ENG279555 - store datastream for MB of space used
              DoData strDisk, "used", "MB", strDisk & "USED^^MB", "Ldsk: " & strDisk & " USED^^MB", CDbl(FormatNumber(dblMBCurrSpaceUsed, 2)), strDataMsg4
      End If

      ' Skipping growth rate datastream creation if the disk was inactive on node in previous Iteration.
      If PRM_DATAG = "y" Then
              If glngJobIteration > 1 And bLastIterInactive = False Then
                      DoData strDisk, "growth", "%", strDisk & "GROWTH^^%", "Ldsk: " & strDisk & " GROWTH^^%", (dblDiskGrowth), strDataMsg3
              End If
      End If

      NQTrace "CheckDiskSpace: Exit"
End Function



Sub SetCurrentLogicalDriveThresholds(pstrDisk)

      Dim lSizeCnt
      Dim strTmpDisk
      Dim strDiskThreshold
      Dim bIsThresholdSet
      
      NQTrace "SetCurrentLogicalDriveThresholds: Enter" 

      If((Len(pstrDisk) = 0) Or (ConvertYNtoBool(FOLDER_PERDISKTHRESHOLDS) = False)) Then
              THRESHOLD_MB = PRM_TH_MEGA
              THRESHOLD_PERCENTAGE = PRM_TH_PERCENT
              THRESHOLD_GROWTH = PRM_TH_GROWTHPERCENT
              NQTrace "SetCurrentLogicalDriveThresholds: Exit after setting up global thresholds" 
              Exit Sub
      End If
       
      NQTrace "SetCurrentLogicalDriveThresholds: Disk to process thresholds for = " & pstrDisk
      pstrDisk = Trim(pstrDisk)


      ' Set threshold for minimum available disk space
      bIsThresholdSet = False
      If IsArray(gstrArrThresholdAvailableMB) = True Then
              For lSizeCnt = LBound(gstrArrThresholdAvailableMB) To UBound(gstrArrThresholdAvailableMB)
                      NQTrace "SetCurrentLogicalDriveThresholds: Index lSizeCnt: " & CStr(lSizeCnt) & " and gstrArrThresholdAvailableMB(lSizeCnt): " & gstrArrThresholdAvailableMB(lSizeCnt)
                      strTmpDisk = Trim(NQExt.Item(gstrArrThresholdAvailableMB(lSizeCnt), 1, "="))
                      strDiskThreshold = Trim(NQExt.Item(gstrArrThresholdAvailableMB(lSizeCnt), 2, "="))
                      NQTrace "SetCurrentLogicalDriveThresholds: Disk specified by user for minimum available disk space: " & strTmpDisk
                      
                      If (Right(pstrDisk, 1) = ":") Then
                              If (Right(strTmpDisk, 1) <> ":") Then
                                      strTmpDisk = strTmpDisk & ":"
                                      NQTrace "SetCurrentLogicalDriveThresholds: Disk specified by user for minimum available disk space threshold = " & strTmpDisk
                              End If
                      End If
                      
                      If (UCase(pstrDisk) = UCase(strTmpDisk) ) Then
                              THRESHOLD_MB = CLng(strDiskThreshold)
                              NQTrace "SetCurrentLogicalDriveThresholds: THRESHOLD_MB for Disk << " & pstrDisk & " >> is: " & CStr(THRESHOLD_MB)
                              bIsThresholdSet = True
                              Exit For
                      End If
              Next ' lSizeCnt
      End If

      If (bIsThresholdSet = False) Then
              THRESHOLD_MB = PRM_TH_MEGA
      End If



      ' Set threshold for maximum disk utilization (%)
      bIsThresholdSet = False
      lSizeCnt = 0
      If IsArray(gstrArrThresholdUsedPercentage) = True Then
              For lSizeCnt = LBound(gstrArrThresholdUsedPercentage) To UBound(gstrArrThresholdUsedPercentage)
                      NQTrace "SetCurrentLogicalDriveThresholds: Index lSizeCnt: " & CStr(lSizeCnt) & " and gstrArrThresholdUsedPercentage(lSizeCnt): " & gstrArrThresholdUsedPercentage(lSizeCnt)
                      strTmpDisk = Trim(NQExt.Item(gstrArrThresholdUsedPercentage(lSizeCnt), 1, "="))
                      strDiskThreshold = Trim(NQExt.Item(gstrArrThresholdUsedPercentage(lSizeCnt), 2, "="))
                      NQTrace "SetCurrentLogicalDriveThresholds: Disk specified by user for maximum disk utilization: " & strTmpDisk
                      
                      If (Right(pstrDisk, 1) = ":") Then
                              If (Right(strTmpDisk, 1) <> ":") Then
                                      strTmpDisk = strTmpDisk & ":"
                                      NQTrace "SetCurrentLogicalDriveThresholds: Disk specified by user for maximum disk utilization threshold = " & strTmpDisk
                              End If
                      End If
                      
                      If (UCase(pstrDisk) = UCase(strTmpDisk) ) Then
                              THRESHOLD_PERCENTAGE = CLng(strDiskThreshold)
                              NQTrace "SetCurrentLogicalDriveThresholds: THRESHOLD_PERCENTAGE for Disk << " & pstrDisk & " >> is: " & CStr(THRESHOLD_PERCENTAGE)
                              bIsThresholdSet = True
                              Exit For
                      End If
              Next ' lSizeCnt
      End If

      If (bIsThresholdSet = False) Then
              THRESHOLD_PERCENTAGE = PRM_TH_PERCENT
      End If
      
      ' Set threshold for maximum percentage of disk growth
      bIsThresholdSet = False
      lSizeCnt = 0
      If IsArray(gstrArrThresholdDiskGrowthPercent) = True Then
              For lSizeCnt = LBound(gstrArrThresholdDiskGrowthPercent) To UBound(gstrArrThresholdDiskGrowthPercent)
                      NQTrace "SetCurrentLogicalDriveThresholds: Index lSizeCnt: " & CStr(lSizeCnt) & " and gstrArrThresholdDiskGrowthPercent(lSizeCnt): " & gstrArrThresholdDiskGrowthPercent(lSizeCnt)
                      strTmpDisk = Trim(NQExt.Item(gstrArrThresholdDiskGrowthPercent(lSizeCnt), 1, "="))
                      strDiskThreshold = Trim(NQExt.Item(gstrArrThresholdDiskGrowthPercent(lSizeCnt), 2, "="))
                      NQTrace "SetCurrentLogicalDriveThresholds: Disk specified by user for maximum percentage of disk growth: " & strTmpDisk
                      
                      If (Right(pstrDisk, 1) = ":") Then
                              If (Right(strTmpDisk, 1) <> ":") Then
                                      strTmpDisk = strTmpDisk & ":"
                                      NQTrace "SetCurrentLogicalDriveThresholds: Disk specified by user for maximum percentage of disk growth threshold = " & strTmpDisk
                              End If
                      End If
                      
                      If (UCase(pstrDisk) = UCase(strTmpDisk)) Then
                              THRESHOLD_GROWTH = CLng(strDiskThreshold)
                              NQTrace "SetCurrentLogicalDriveThresholds: THRESHOLD_GROWTH for Disk << " & pstrDisk & " >> is: " & CStr(THRESHOLD_GROWTH)
                              bIsThresholdSet = True
                              Exit For
                      End If

              Next ' lSizeCnt
      End If


      If (bIsThresholdSet = False) Then
              THRESHOLD_GROWTH = PRM_TH_GROWTHPERCENT
      End If

      NQTrace "SetCurrentLogicalDriveThresholds: Exit"     
End Sub



Sub ProcessData()

      Dim I ' Long
      Dim strRS() ' String array
      Dim strMsg
      Dim bExceed
      Dim strRow
      Dim strDiskRes
      Dim lngCluster
      Dim strDisk
      Dim strOwner
      Dim strTemp
      Dim strDisks
      Dim bSpaceIssue
      Dim objMyFSO
      Dim objFile1
      Dim objFile2
      Dim strFile1
      Dim strFile2
      Dim strTempDir
      Dim bProcessDisk
      
      NQTrace "ProcessData: Enter"

      gstrHelpCardXML = ""
      ReDim strRS(0)

      Set objMyFSO = CreateObject("Scripting.FileSystemObject")
          
      If Right(gstrTempPath, 1) = "\" Then
              strTempDir = gstrTempPath
      Else
              strTempDir = gstrTempPath & "\"
      End If

      strFile1 = strTempDir & "diskspace_msg1_" & gstrJobID & ".tmp"
      strFile2 = strTempDir & "diskspace_msg2_" & gstrJobID & ".tmp"
      
      Set objFile1 = objMyFSO.CreateTextFile(strFile1)
      If Err.Number <> 0 Then
              NQTrace "ProcessData: ERROR - unable to create temp text file [1] - " & strFile1 & "; Err.Number = " & CStr(Err.Number) & ", Err.Description = " & Err.Description
      Else
              NQTrace "ProcessData: Temp file [1] for results created => " & strFile1
      End If

      Set objFile2 = objMyFSO.CreateTextFile(strFile2)
      If Err.Number <> 0 Then
              NQTrace "ProcessData: ERROR - unable to create temp text file [2] - " & strFile2 & "; Err.Number = " & CStr(Err.Number) & ", Err.Description = " & Err.Description
      Else
              NQTrace "ProcessData: Temp file [2] for results created => " & strFile2
      End If


      ' Assign parameter values to script variables
      SetCurrentLogicalDriveThresholds ""

      PRM_DISKS_TO_INCLUDE = PRM_DRIVE_I
      PRM_DISKS_TO_EXCLUDE = PRM_DRIVE_E
      If (Len(PRM_DRIVE_I) > 0 Or Len(PRM_DRIVE_E) > 0) Then
              gstrHelpCardXML = BuildXMLTableHeader("Help", "Help Card", "Setting,Value")
              gstrHelpCardXML = gstrHelpCardXML & BuildXMLRowEvent("Disks to Monitor^" & PRM_DISKS_TO_INCLUDE, 0, 0, 0) 
              gstrHelpCardXML = gstrHelpCardXML & vbLf & BuildXMLRowEvent("Exclude List^" & PRM_DISKS_TO_EXCLUDE, 0, 0, 0)
              gstrHelpCardXML = gstrHelpCardXML & vbLf & BuildXMLTableFooter
      End If  


      If bIsCluster = True Then  
              NQTrace "ProcessData: This is a cluster node - searching for cluster disks to monitor"
              AddClusterDisksToRS strRS
      End If

      If bIsCluster = False Then      
              NQTrace "ProcessData: This is a standalone node - searching for local disks to monitor"
              AddLocalDisksToRS strRS
      End If

      SortArray strRS

      NQTrace "ProcessData: Creating XML header"
      strMsg = BuildXMLHeader("EVENT") & vbLf & BuildXMLTableHeader("NT_DiskSpace", "Logical Disk Space", "Drive,Comment,Total Space (MB),Free Space (MB),% Used,Disk Growth (%),Free Space - TH (MB),Disk Used - TH (%),Disk Growth - TH (%)")
      NQTrace "ProcessData: strMsg = " & strMsg
      objFile1.WriteLine strMsg
      NQTrace "ProcessData: Writing header to objFile2"
      objFile2.WriteLine "Results for disk check:" & vbLf & vbLf

      ' Walk through each disk, finding the desired metrics and calculating the info needed'
      NQTrace "ProcessData: ----          Walk through every item in recordset          ----  "
      NQTrace "ProcessData: LBound(recordset) = " & LBound(strRS) & " to UBound(recordset) = " & UBound(strRS) 
      For I = LBound(strRS) + 1 To UBound(strRS)
              strRow = ""
              NQTrace "ProcessData: Processing item in index = " & CStr(I)
              strDisk = NQExt.Item(strRS(I), 1, "|")           ' Disk name
              lngCluster = CLng(NQExt.Item(strRS(I), 2, "|"))  ' Cluster/shared flag
              strOwner = NQExt.Item(strRS(I), 3, "|")          ' Owner name
              NQTrace "ProcessData: Looking at this disk in the final recordset => " & strDisk & ", Cluster: " & CStr(lngCluster) & ", Owner: " & strOwner
              bProcessDisk = False
              If ( bIsCluster = True And (lngCluster = 1 Or lngCluster = 2)) Then 
                      bProcessDisk = True 
              Elseif (bIsCluster = False And (lngCluster = 0 Or lngCluster = 2 Or lngCluster = 3)) Then 
                      bProcessDisk = True 
              Else
                      NQTrace "ProcessData: Skipping monitoring of this disk !!"
              End If
                      
              SetCurrentLogicalDriveThresholds Trim(strDisk)
              If (bProcessDisk = True) Then
                      NQTrace "ProcessData: --------------------------- Calling CheckDiskSpace for drive = " & strDisk & " ---------------------------"
                      bSpaceIssue = CheckDiskSpace(strDisk, lngCluster, strRow)
                      If bSpaceIssue = True Then 
                              If strDisks = "" Then
                                      strDisks = " (" & strDisk
                              Else
                                      strDisks = strDisks & "," & strDisk
                              End If

                              bExceed = True
                              strDiskRes = constLogicalDiskObject & strDisk
                              objFile2.WriteLine strRow
                              objFile1.WriteLine strRow
                      End If
              End If
      Next

      NQTrace "ProcessData: End of disk monitoring"

      strDisks = strDisks & ")"
      strMsg = BuildXMLTableFooter & vbLf & gstrHelpCardXML & vbLf & BuildXMLFooter("EVENT")
      objFile1.WriteLine strMsg
      
      objFile1.Close
      objFile2.Close
      Set objFile1 = Nothing
      Set objFile2 = Nothing

      If gstrDiskFolderResource <> "" Then
              ' Set resource to logical disk folder if available, rather than raising events for potentially
              ' multiple disks against one NT_LogicalDiskObj treeview object
              strDiskRes = gstrDiskFolderResource
      End If
          
      If PRM_XML = "n" Then
              strMsg = strFile2
      Else
              strMsg = strFile1
      End If

      ' Check for threshold crossing and raise event for all drives if user has chosen
      ' not to group all threshold crossings into one event per job
      If bExceed And PRM_EVENT_INDIVIDUAL = "n" And PRM_DOEVENT = "y" Then
              If PRM_EVENT_ON_ALLTHRESH = "y" Then
                      DoEvent PRM_SEV, "One or more disks has exceeded space available and utilization thresholds" & strDisks, strDiskRes, strMsg, True
              Else
                      DoEvent PRM_SEV, "One or more disks has exceeded a threshold setting" & strDisks, strDiskRes, strMsg, True
              End If
      End If

      On Error Resume Next 'OK
      If objMyFSO.FileExists(strFile1) Then
              NQTrace "ProcessData: Deleting temp file - " & strFile1
              objMyFSO.DeleteFile strFile1, True
      End If
      If objMyFSO.FileExists(strFile2) Then
              NQTrace "ProcessData: Deleting temp file - " & strFile2
              objMyFSO.DeleteFile strFile2, True
      End If

      Set objMyFSO = Nothing

      On Error GoTo 0

      ' Forcefully erase all elements in strRS
      Erase strRs

      NQTrace "ProcessData: Exit"
End Sub



Sub SetClusterNodeStateForEachDisk()
  
      Dim lngRC
      Dim lngCount
      Dim strSharedLogicalDisks
      Dim strErr

      NQTrace "SetClusterNodeStateForEachDisk: Enter"
      
      strCurrentIterDiskState = ""            
      
      If bUseMSCSmo = True Then
              lngRC = objCLU.EnumSharedLogicalDisk(0, lngCount, strSharedLogicalDisks, strErr)
      Else
              Dim varCount
              Dim varDisks
              Dim varErr
              Dim varNothing
              
              ' New MO interface introduced in MO 7.7.42.0 for getting volume GUID information.
              If (CompVal(gstrWinOSMOVer, constDiskVolumeInterface) = 1) Then                  
                      lngRC = objNT.Disk.EnumSharedLogicalDiskVolumeLabel(0, varCount, varDisks, varErr)
              Else
                      lngRC = objNT.Disk.EnumSharedLogicalDisk(0, varCount, varDisks, varErr)
              End If
          
              strSharedLogicalDisks = CStr(varDisks)
              
              varDisks = varNothing
              varErr = varNothing            
      End If
      
      strCurrentIterDiskState = strSharedLogicalDisks

      NQTrace "SetClusterNodeStateForEachDisk: Shared disks we can monitor this iteration = " & strCurrentIterDiskState
      NQTrace "SetClusterNodeStateForEachDisk: Exit"
      
End Sub



Function IsPrevIterDiskInactive(strDiskName)

      NQTrace "IsPrevIterDiskInactive: Enter" 
      
      Dim lngCount
      Dim strDisk
      Dim strNode
      Dim strTemp
      
      IsPrevIterDiskInactive = True
      lngCount = 0
      
      If strLastIterInactive <> "" Then
              lngCount = NQExt.ItemCount(strLastIterInactive, ",")
      End If
          
      For I = 1 To lngCount
              strTemp = NQExt.Item(strLastIterInactive, I, ",")
              ' Check for Volume GUID from the string if MO version is greater than 7.7.42
              If (CompVal(gstrWinOSMOVer, constDiskVolumeInterface) = 1) Then
                      strTemp = NQExt.Item(strTemp, 1, "#")
              End If
              strDisk = NQExt.Item(strTemp, 1, "@")
              strNode = NQExt.Item(strTemp, 2, "@")       
              If (UCase(strDisk) = UCase(strDiskName)) And (UCase(gstrMachineName) = UCase(strNode)) Then           
                      IsPrevIterDiskInactive = False
                      NQTrace "IsPrevIterDiskInactive: This shared disk was active in previous job iteration -> " & strDiskName
                      Exit For
              End If      
      Next
      
      NQTrace "IsPrevIterDiskInactive: Exit"   
   
End Function











Sub PreparePerDiskThresholds()

      NQTrace "PreparePerDiskThresholds: Enter"
      
      If Len(PRM_TH_PERDISK_AVAIL_MB) = 0 And Len(PRM_TH_PERDISK_USED_PERCENT) = 0 And Len(PRM_TH_PERDISK_GROWTHPERCENT) = 0 Then

                  DoEvent constInfoSeverity, "Per-disk threshold values were not provided. Global thresholds will be used.", gstrDiskFolderResource, _
                          "The ""Apply per-disk thresholds"" parameter was set to Yes, but per-disk threshold values were not provided" & _
                          " on the values tab of the properties dialog box.  Therefore, global threshold values were applied." & vbLf & _
                          vbLf & "Provide per-disk threshold values for the individual disks you want to monitor, using a comma to separate multiple values.  For example: " & _
                          vbLf & vbTab & "-- C:=90500,D:=550 for minimum available disk space in MB" & _
                          vbLf & vbTab & "-- C:=50,D:=80 for maximum disk utilization in %" & _
                          vbLf & vbTab & "-- C:=80,D:=120 for maximum disk growth in %", False

                  Exit Sub
          Else
                  Dim lArrCnt
                  Dim lItemsCnt
                  
                  If Len(PRM_TH_PERDISK_AVAIL_MB) > 0 Then
                          lItemsCnt = NQExt.ItemCount(PRM_TH_PERDISK_AVAIL_MB, ",")
                          NQTrace "PreparePerDiskThresholds:  Item Count for PRM_TH_PERDISK_AVAIL_MB: " & CStr(lItemsCnt)
                          Redim gstrArrThresholdAvailableMB(lItemsCnt)
                          
                          For lArrCnt = 0 To lItemsCnt - 1
                                  gstrArrThresholdAvailableMB(lArrCnt) = NQExt.Item(PRM_TH_PERDISK_AVAIL_MB, lArrCnt + 1, ",")
                                  NQTrace "PreparePerDiskThresholds:  For Minimum available disk space - index " & CStr(lArrCnt) & ", the string is: " & gstrArrThresholdAvailableMB(lArrCnt)
                          Next ' lArrCnt
                          
                          If UBound(gstrArrThresholdAvailableMB) > 1 Then
                                  SortArray gstrArrThresholdAvailableMB
                          End If
                  End If
                  
                  If Len(PRM_TH_PERDISK_USED_PERCENT) > 0 Then
                          lItemsCnt = NQExt.ItemCount(PRM_TH_PERDISK_USED_PERCENT, ",")
                          NQTrace "PreparePerDiskThresholds:  Item Count for PRM_TH_PERDISK_USED_PERCENT: " & CStr(lItemsCnt)
                          Redim gstrArrThresholdUsedPercentage(lItemsCnt)
                      
                          For lArrCnt = 0 To lItemsCnt - 1
                                  gstrArrThresholdUsedPercentage(lArrCnt) = NQExt.Item(PRM_TH_PERDISK_USED_PERCENT, lArrCnt + 1, ",")
                                  NQTrace "PreparePerDiskThresholds:  For Maximum disk utilization - index " & CStr(lArrCnt) & ", the string is: " & gstrArrThresholdUsedPercentage(lArrCnt)
                          Next ' lArrCnt
                  
                          If UBound(gstrArrThresholdUsedPercentage) > 1 Then
                                  SortArray gstrArrThresholdUsedPercentage
                          End If
                  End If
                  
                  If Len(PRM_TH_PERDISK_GROWTHPERCENT) > 0 Then
                          lItemsCnt = NQExt.ItemCount(PRM_TH_PERDISK_GROWTHPERCENT, ",")
                          NQTrace "PreparePerDiskThresholds:  Item Count for PRM_TH_PERDISK_GROWTHPERCENT: " & CStr(lItemsCnt)
                          Redim gstrArrThresholdDiskGrowthPercent(lItemsCnt)
                          
                          For lArrCnt = 0 To lItemsCnt - 1
                                  gstrArrThresholdDiskGrowthPercent(lArrCnt) = NQExt.Item(PRM_TH_PERDISK_GROWTHPERCENT, lArrCnt + 1, ",")
                                  NQTrace "PreparePerDiskThresholds:  For Maximum percentage of disk growth - index " & CStr(lArrCnt) & ", the string is: " & gstrArrThresholdDiskGrowthPercent(lArrCnt)
                          Next ' lArrCnt
                      
                          If UBound(gstrArrThresholdDiskGrowthPercent) > 1 Then
                                  SortArray gstrArrThresholdDiskGrowthPercent
                          End If
              End If
      End If      

      NQTrace "PreparePerDiskThresholds: Exit" 
End Sub



Sub Main()

      NQTrace "Main: Enter"

      glngJobIteration = NQExt.IterationCount()

      If PRM_EVENT_ON_ALLTHRESH = "y" Then
              NQTrace "Main: User wants events only when disk space avail and utilization thresholds are both crossed"
      Else
              NQTrace "Main: User wants events when any thresold is crossed (unless growth thresholding turned off)"
      End If 

      gstrDiskFolderResource = "NT_LogicalDiskFolder=" & NT_LogicalDiskFolder

      If glngJobIteration = 1 Or bInitialized = False Then        
          
              On Error Resume Next 'OK
              gstrMachineName = NQExt.GetMachName()

              gstrWinOSMOVer = ""
              gstrWinOSMOVer = GetMOVersion()

              gstrTempPath = ""
              gstrTempPath = GetPathForTempFile()

              gstrJobID = ""
              gstrJobID = CStr(NQExt.GetJobID())

              ' If MO is of a pre-7.6 version, need MSCS MO as well to do cluster node detection
              If (CompVal(gstrWinOSMOVer, constMSCSRequirementVersion) = 2) Then
                      bUseMSCSmo = True
                      Set objCLU = CreateObject("NetIQAgent.MSCS")
                      If Err.Number <> 0 Then
                              DoEvent PRM_KSERR, "Unable to use MSCS MO cluster object", gstrDiskFolderResource, _
                                      "The MSCS application must be installed to run this knowledge script. Error:" & vbLf & Err.Description, False
                              Exit Sub
                      End If
              Else
                      ' WinOS version is of version with new interface, so no need for MSCS
                      bUseMSCSmo = False
              End If

              On Error GoTo 0
              
              Dim strTmpResource
              strTmpResource = NQExt.Item(Detail_3, 1, ",")      
              If strTmpResource = "" Or strTmpResource = "NA" Then
                      NQTrace "Main: Based on Resource Name in treeview, this is not a cluster computer"
                      bIsCluster = False
              Else
                      NQTrace "Main: Based on Resource Name in treeview, this is a cluster computer"
                      bIsCluster = True
              End If                          
              
              ' Prepare the list of the per disk thresholds, if requested.
              If (ConvertYNtoBool(FOLDER_PERDISKTHRESHOLDS) = True) Then
                      PreparePerDiskThresholds()
              End If

              bInitialized = True
          
      End If  ' End of << If job iteration == 1 Or bInitialized = False Then >> condition check

      ' Tracing purposes only
      If bIsCluster = True Then
              NQTrace "Main: This is a clustered computer."
      Else
              NQTrace "Main: This is not a clustered computer."
      End If

      ' Load WinOS and NQWinExt interfaces upon every iteration to ensure allocated memory in output parms is released
      On Error Resume Next 'OK
      Set objNT = CreateObject("NetIQAgent.NT")
      If Err.Number <> 0 Then
              DoEvent PRM_KSERR, "Unable to load NetIQAgent.NT COM interface", gstrDiskFolderResource, "Error with COM interface - check AppManager for Windows installation:" & _
                  vbLf & Err.Description, False
              NQTrace "Main: Unable to load WinOS COM interface, so exiting with event"
              Exit Sub
      End If

      Set objNQWinExt = CreateObject("NetIQAgent.NQWinExt")
      If Err.Number <> 0 Then
              DoEvent PRM_KSERR, "Unable to use NetIQ Win32 COM Object", gstrDiskFolderResource, "Error with NetIQ Win32 COM object, check installation:" & _
                  vbLf & Err.Description, False
              Set objNT = Nothing
              Set objCLU = Nothing
              Exit Sub
      End If

      On Error GoTo 0

      ' Find shared disks accessible by this computer
      SetClusterNodeStateForEachDisk()

      ' Primary entry to disk monitoring
      NQTrace "Main: Calling ProcessData() to monitor disks"
      ProcessData()     

      ' Save list of shared disks that were monitored this iteration on this node, so that upon
      ' the next job iteration, we'll know whether to try and grab local repository information
      ' on that particular drive
      If bIsCluster = True Then 
              NQTrace "Main: Save list of shared disks monitored this iteration for future iterations"
              strLastIterInactive = strCurrentIterDiskState
      End If

      ' Release COM interfaces
      Set objNQWinExt = Nothing
      Set objNT = Nothing
      Set objCLU = Nothing
          
      NQTrace "Main: Exit"

End Sub
]]>
</Script>
</ScriptDef>

