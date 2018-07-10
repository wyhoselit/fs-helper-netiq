Option Explicit
' Note:  vbCrLf and vbTab are intrinsic VBScript constants
' and do not need to be declared.
Const Tic = "'"
Const Quo = """"

Dim CaseSensitive
CaseSensitive = "y"
Dim gbLegacyAsyncVer
gbLegacyAsyncVer = False

' File I/O Constants
Const ForReading = 1
Const ForWriting = 2
Const ForAppending = 8
Const Delim = "|"
Dim settingList
Dim Event_Filter_File
Event_Filter_File = "\c:\EventFilter.txt"

'GetAllSetting
SettingFromFile

wscript.echo "Last Setting:"
wscript.echo "----------------------------------"
wscript.echo settingList
wscript.echo "----------------------------------"
Dim allConfig
Dim thisConfig

allConfig = Split(settingList, vbCrLf)
for each thisConfig in allConfig
  'wscript.echo "CurrentConfig: " & thisConfig
  StartAsyncMonitorFile(thisConfig)

next
'###############################################
'# NAME: SettingFromFile
'#
'# DESCRIPTION:
'#
'# RETURN VALUE:
'###############################################
Sub StartAsyncMonitorFile(configString)
  Dim configArray
  Dim numConfig
  Dim thisLogs,thisType, thisEvents,thisCategory,thisComputer,thisSources,thisUser,thisDescription,thisKeywords,thisCaseSensitive
    On Error Resume Next
    if(Len(configString) = 0 ) Then Exit sub
    wscript.echo "StartAsyncMonitorFile: " & configString
    configArray = Split(configString, "|")
    numConfig = UBound(configArray)
    wscript.echo "StartAsyncMonitorFile: UBound=" & numConfig
    ' Set the filters to be used based on the job configuration
    thisLogs = ""
    If numConfig >= 0 Then
      thisLogs = configArray(0)
      wscript.echo "StartAsyncMonitorFile: thisLog=" & thisLogs
    End if
    thisType = ""
    If numConfig >= 1 Then
      thisType = configArray(1)
      wscript.echo "StartAsyncMonitorFile: thisType=" & thisType
    End if
    thisEvents =""
    If numConfig >= 2 Then
      thisEvents = configArray(2)
      wscript.echo "StartAsyncMonitorFile: thisEvents=" & thisEvents
    End if
    thisCategory =""
    If numConfig >= 3 Then
      thisCategory = configArray(3)
      wscript.echo "StartAsyncMonitorFile: thisCategory=" & thisCategory
    End if
    thisComputer=""
    If numConfig >= 4 Then
      thisComputer = configArray(4)
      wscript.echo "StartAsyncMonitorFile: thisComputer=" & thisComputer
    End if
    thisSources =""
    If numConfig >= 5 Then
      thisSources = configArray(5)
      wscript.echo "StartAsyncMonitorFile: thisSources=" & thisSources
    End if
    thisUser =""
    If numConfig >= 6 Then
      thisUser = configArray(6)
      wscript.echo "StartAsyncMonitorFile: thisUser=" & thisUser
    End if
    thisDescription =""
    If numConfig >= 7 Then
      thisDescription = configArray(7)
      wscript.echo "StartAsyncMonitorFile: thisDescription=" & thisDescription
    End if
    thisKeywords =""
    If numConfig >= 8 Then
      thisKeywords = configArray(8)
      wscript.echo "StartAsyncMonitorFile: thisKeywords=" & thisKeywords
    End if
    thisCaseSensitive = CaseSensitive
    If numConfig >= 9 Then
      thisCaseSensitive = configArray(9)
      wscript.echo "StartAsyncMonitorFile: thisCaseSensitive=" & thisCaseSensitive
    End if

    If thisType <> "" Then
      wscript.echo "gobjNtEvents.SetFilter(""TYPES"", "& thisType &", sError)"
      'lError = gobjNtEvents.SetFilter("TYPES", thisType, sError)
    End If

    If thisEvents <> "" Then
      wscript.echo "gobjNtEvents.SetFilter(""EVENTIDS"", "& thisEvents &", sError)"
      'lError = gobjNtEvents.SetFilter("EVENTIDS", thisEvents, sError)
    End If
    If thisCategory <> "" Then
      wscript.echo "gobjNtEvents.SetFilter(""CATEGORIES"", "& thisCategory &", sError)"
      'lError = gobjNtEvents.SetFilter("CATEGORIES", thisCategory, sError)
    End If
    If thisComputer <> "" Then
      wscript.echo "gobjNtEvents.SetFilter(""COMPUTERS"", "& thisComputer &", sError)"
      'lError = gobjNtEvents.SetFilter("COMPUTERS", thisComputer, sError)
    End If
    If thisSources <> "" Then
      wscript.echo "gobjNtEvents.SetFilter(""SOURCES"", "& thisSources &", sError)"
      'lError = gobjNtEvents.SetFilter("SOURCES", thisSources, sError)
    End If
    If thisUser <> "" Then
      wscript.echo "gobjNtEvents.SetFilter(""USERS"", "& thisUser &", sError)"
      'lError = gobjNtEvents.SetFilter("USERS", thisUser, sError)
    End If

    If thisDescription <> "" Then
      wscript.echo "gobjNtEvents.SetFilter(""MESSAGE"", "& thisDescription &", sError)"
      'lError = gobjNtEvents.SetFilter("MESSAGE", thisDescription, sError)
    End If

    If thisCaseSensitive = "n" Then
      wscript.echo "gobjNtEvents.SetFilter(""CASE SENSITIVE"", FALSE, sError)"
      'lError = gobjNtEvents.SetFilter("CASE SENSITIVE", "FALSE", sError)
    Else
      wscript.echo "gobjNtEvents.SetFilter(""CASE SENSITIVE"", TRUE, sError)"
      'lError = gobjNtEvents.SetFilter("CASE SENSITIVE", "TRUE", sError)
    End If

    ' New filter type in WinOS 8.1
    If gbLegacyAsyncVer = False Then
            If thisKeywords <> "" Then
              wscript.echo "gobjNtEvents.SetFilter(""KEYWORDS"", "& thisKeywords &", sError)"
              'lError = gobjNtEvents.SetFilter("KEYWORDS", thisKeywords, sError)
            End If
    End If

    ' Always call SetFilter for the LOGS parameter - if empty, it will
    ' allow monitoring all logs, but the logs monitored will only be those
    ' that can be queried via the registry as the number of custom event logs is immense,
    ' causing performance issues

      wscript.echo "gobjNtEvents.SetFilter(""LOGS"", "& thisLogs &", sError)"
      'lError = gobjNtEvents.SetFilter("LOGS", Logs, sError)
  If (Err.Number <> 0) Then
        wscript.echo "ErrNo="& Err.Number & vbCrLf & Err.Description
  End If
      wscript.echo "--------------------------------------------"
    Err.Clear
End sub

'###############################################
'# NAME: SettingFromFile
'#
'# DESCRIPTION:
'#
'# RETURN VALUE:
'###############################################
Sub SettingFromFile()
  'NQExt.QTrace "SettingFromFile"
  'wscript.echo "SettingFromFile"
    On Error Resume Next
      Dim oFS, oText, sLine, bContinue,RET_ERROR,gRetVal,gErrorMsg
      bContinue = True
      Set oFS = CreateObject("Scripting.FileSystemObject")
      If (Err.Number <> 0) Then
          bContinue = False
          gRetVal = RET_ERROR
          gErrorMsg = "Error: CreateObject Scripting.FileSystemObject. ErrNo="& Err.Number & vbCrLf & Err.Description
          'NQExt.QTrace "SettingFromFile: oFS " & gErrorMsg
          wscript.echo "SettingFromFile : " & gErrorMsg
      End If
      If (bContinue = True) Then
          bContinue = oFS.FileExists(Event_Filter_File)
          If (Err.Number <> 0 Or bContinue = False) Then
              bContinue = False
              gRetVal = RET_ERROR
              gErrorMsg = "The file that you specified ( " & Event_Filter_File & " ) does not exist or does not have proper access permissions."
              'NQExt.QTrace "SettingFromFile: FileExists:" & gErrorMsg
              wscript.echo "SettingFromFile : " & gErrorMsg
          End If
              
			  wscript.echo "SettingFromFile : FileExists " & Event_Filter_File & Err.Number  & bContinue
      End If
	  
      If (bContinue = True) Then
        wscript.echo "SettingFromFile : OpenTextFile" & Event_Filter_File
          Set oText = oFS.OpenTextFile(Event_Filter_File, ForReading)
          If ((Err.Number <> 0) Or (oText Is Nothing)) Then
              bContinue = False
              gRetVal = RET_ERROR
              gErrorMsg = "Error: Could not open file (" & Event_Filter_File & "). ErrNo=" & Err.Number & vbCrLf & Err.Description
              'NQExt.QTrace "SettingFromFile : OpenTextFile: " & gErrorMsg
              'wscript.echo "SettingFromFile : OpenTextFile" & gErrorMsg
          End If
		  wscript.echo "SettingFromFile : OpenTextFile ok"
      End If

      If (bContinue = True) Then
		  wscript.echo "SettingFromFile : oText.AtEndOfStream " & oText.AtEndOfStream
          While oText.AtEndOfStream = False
		  wscript.echo "SettingFromFile : oText.ReadLine" & oText.ReadLine
              sLine = oText.ReadLine
              If sLine <> "" Then
                AddSettingToList sLine
                wscript.echo "SettingFromFile : settingList" & settingList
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
    On Error Resume Next
    'wscript.echo "AddSettingToList: Start"
    currentSetting = trim(currentSetting)
    'wscript.echo "AddSettingToList: " & currentSetting
    If Instr( 1, currentSetting, "#") = 1 or len(currentSetting) = 0 then
      'wscript.echo "AddSettingToList: ignore => " & currentSetting
      Exit sub
    End If
    'wscript.echo "AddSettingToList: Match line"
    settingList = settingList & currentSetting & vbCrLf
    NQExt.QTrace "AddSettingToList: current settingList " & settingList
    'wscript.echo "AddSettingToList: settingList " & settingList
  Err.Clear
End Sub 'AddSettingToList

wscript.quit

Dim sList
Dim sDiscType

wscript.echo "Test"

'###############################################
'# NAME: DevicesFromFile
'#
'# DESCRIPTION:
'#
'# RETURN VALUE:
'###############################################
Sub DevicesFromFile(ByRef sList, ByRef sDiscType)
  NQExt.QTrace "DevicesFromFile"

  On Error Resume Next

  Dim oFS, oText, sLine

  bContinue = True

  Set oFS = CreateObject("Scripting.FileSystemObject")

  If (Err.Number <> 0) Then
      bContinue = False
      gRetVal = RET_ERROR
      gErrorMsg = "Error: CreateObject Scripting.FileSystemObject. ErrNo="& Err.Number & vbCrLf & Err.Description
  End If

  If (bContinue = True) Then

      bContinue = ofs.FileExists(DEVICE_LIST_FILE)

      If (Err.Number <> 0 Or bContinue = False) Then
          bContinue = False
          gRetVal = RET_ERROR
          gErrorMsg = "The file that you specified ( " & DEVICE_LIST_FILE & " ) does not exist or does not have proper access permissions."
      End If

  End If

  If (bContinue = True) Then

      Set oText = ofs.OpenTextFile(DEVICE_LIST_FILE, ForReading)
      If ((Err.Number <> 0) Or (oText Is Nothing)) Then
          bContinue = False
          gRetVal = RET_ERROR
          gErrorMsg = "Error: Could not open file (" & DEVICE_LIST_FILE & "). ErrNo=" & Err.Number & vbCrLf & Err.Description
      End If

  End If

  If (bContinue = True) Then

      While oText.AtEndOfStream = False
          sLine = oText.ReadLine
          If sLine <> "" Then

          AddDeviceToList sList, sDiscType, sLine, "file"
          End If
      Wend
      oText.Close
      Set oText = Nothing

  End If

  Set oFS = Nothing

End Sub 'DevicesFromFile

'##############################################
'# NAME: AddDeviceToList
'#
'# DESCRIPTION:
'#
'# RETURN VALUE: none
'##############################################
Sub AddDeviceToList(ByRef sList, _
                  ByRef sDiscType, _
                  currentDevice, _
                  discType)
'    NQExt.QTrace "AddDeviceToList" & currentDevice

  currentDevice = Trim(currentDevice)
  If currentDevice <> "" Then
      '# Add to the list
      If sList = "" Then
          sList = currentDevice
          sDiscType = discType
      Else
          sList = sList & Delim & currentDevice
          sDiscType = sDiscType & Delim & discType
      End If
  End If
End Sub



Function NeoTest()

  If (PRM_MsgPhoneFile <> "") Then
  					If (FileExist(PRM_MsgPhoneFile)) Then
  						'Read file
  						Dim fsr, fr, cbuf, Rstring
  						Set fsr = CreateObject("Scripting.FileSystemObject")	'Source File
  						Set fr = fsr.OpenTextFile(PRM_MsgPhoneFile, 1, True)	'ForReading = 1

  						cbuf = ""
  						Do While fr.AtEndOfStream <> True
  								Rstring = fr.ReadLine
  								If cbuf <> "" Then
  									cbuf = cbuf + "," + Rstring
  								Else
  									cbuf = Rstring
  								End If
  						Loop
  						fr.Close
  						Set fsr = Nothing

  						' remove the tailing commas if any
  						While (right(cbuf,1) = ",")
  							cbuf = Mid(cbuf, 1, Len(cbuf)-1)
  						Wend

  						If CPRM_MsgPhone = "" Then
  							CPRM_MsgPhone = cbuf
  						Else
  							CPRM_MsgPhone = CPRM_MsgPhone + "," + cbuf
  						End If
  					Else
  						DoEvent "y", "Ignore invalid phone list filename " & PRM_MsgPhoneFile, "", PRM_SeverityFail, "AKP_COMPLETE", ""
  						'Exit Function
  					End If
  				End If

  				'Neo: get number of phone.
  				tmSrvs = Split(CPRM_MsgPhone,",")

End Function
