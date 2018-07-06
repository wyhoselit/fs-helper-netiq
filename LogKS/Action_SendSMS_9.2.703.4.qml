<PROLOGUE>
<![CDATA[

]]>
</PROLOGUE>


<KSID>
  <Type>Action</Type>
  <Name>Action_DosCommand</Name>
  <Desc>執行發送手機簡訊(smstest)警示. (Ver: 9.2.703.2 by N.H)</Desc>
  <Version>
    <AppManID>9.2.703.2</AppManID>
    <KSVerID>1.1</KSVerID>
  </Version>
  <NeedPWD>0</NeedPWD>
  <AdminOnly>1</AdminOnly>
  <UnixOnly>0</UnixOnly>
  <DataSrcID>0</DataSrcID>
  <Platform>-1</Platform>
  <OptionExplicit>0</OptionExplicit>
</KSID>

<ObjType fullpath="0" dropfolderlist="0" styleversion="3">
  <Type name="NT_MachineFolder"></Type>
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
  <Desc>當事件警示發生時,執行簡訊機制功能,發送簡訊至指定的手機上. (Ver: 9.2.703.2 by N.H)</Desc>
  <Param name="FDR_EventNotification">
    <Desc>事件警示設定(這個程式執行成功或失敗警示)</Desc>
    <ReqInput>0</ReqInput>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_SeverityWarning">
    <Desc>事件等級 - 警告</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>35</Value>
    <Unit>等級</Unit>
    <ReqInput>1</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FDR_EventNotification</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_SeverityFail">
    <Desc>事件等級 - 錯誤</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>5</Value>
    <Unit>等級</Unit>
    <ReqInput>1</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FDR_EventNotification</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="FDR_SeverityConfiguration">
    <Desc>事件等級設定(何種等級這個程式將會被執行)</Desc>
    <ReqInput>0</ReqInput>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_SeverityMinimum">
    <Desc>執行這個程式 - 最低警示等級</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>1</Value>
    <Unit>等級</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FDR_SeverityConfiguration</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_SeverityMaximum">
    <Desc>執行這個程式 - 最高警示等級</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>40</Value>
    <Unit>等級</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FDR_SeverityConfiguration</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="FDR_Action">
    <Desc>簡訊執行設定</Desc>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_MsgSrv">
    <Desc>簡訊伺服器主機位址: (ex: 203.66.172.133)</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>128</Size>
    <Value>203.66.172.133</Value>
    <ReqInput>1</ReqInput>
    <Parent>FDR_Action</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_MsgID">
    <Desc>登入帳號 : </Desc>
    <Delim>,</Delim>
    <Value>10632</Value>
    <ReqInput>0</ReqInput>
    <Parent>FDR_Action</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_MsgPasswd">
    <Desc>登入密碼 : </Desc>
    <Delim>,</Delim>
    <Value>10632</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_EDIT(1)</I_Type>
    <Parent>FDR_Action</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_MsgPhone">
    <Desc>手機號碼(使用','分開手機號碼) : </Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>4096</Size>
    <Value>0921619630</Value>
    <ReqInput>0</ReqInput>
    <Parent>FDR_Action</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_MsgPhoneFile">
    <Desc>輸入檔案路徑及名稱,包含手機列表清單,使用逗號隔開.(Ex:C:\PhoneList.txt)</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>2048</Size>
    <ReqInput>0</ReqInput>
    <Parent>FDR_Action</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_MsgMessage">
    <Desc>簡訊內容 : </Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>8192</Size>
    <Value>NetIQ Alert! ($MachineName$) $ShortMsg$</Value>
    <ReqInput>0</ReqInput>
    <Parent>FDR_Action</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_NormalExitCode">
    <Desc>Normal/Expected exit code</Desc>
    <Type>Integer</Type>
    <Value>0</Value>
    <Unit>Exit Code</Unit>
    <ReqInput>1</ReqInput>
    <I_Type>I_HIDDEN()</I_Type>
    <Parent>FDR_Action</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_TestOnly">
    <Desc>Test command line syntax?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>n</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_Action</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_SeverityTest">
    <Desc>Severity - Test command</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>35</Value>
    <Unit>等級</Unit>
    <ReqInput>1</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>PRM_TestOnly</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_SMScmdPath">
    <Desc>SMStest command and path: (ex: c:\temp\snstest.exe)</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>2048</Size>
    <Range></Range>
    <Unit></Unit>
    <Value>c:\snstest.exe</Value>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent>FDR_Action</Parent>
    <Folder>1</Folder>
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
'### Source VERSION: 8.1.82.0

'### Copyright (c) 1995 - 2018 Foreshow Corp. All rights reserved.
'###
'### Filename:  Action_MutilSendSMS.qml
'### Branch:    9.2.703.2
'### $Revision: #3 $
'### KS modify by Neo.Hung(Foreshow Corp.)


Const clngInfinite = &HFFFFFFFF&
Const clngTwoMinutes = 120000
Const clngErrorCodeSuccess = 0
Const cstrTic = "'"
Const cstrQuo = """"
Const cintTraceLevel = 0         ' Set to 1 for global ks tracing to the mctrace.log


Class typeXMLRowData
  Private internal_strData
  Private internal_strStyle
  Private internal_LowerBound
  Private internal_UpperBound

  Private Sub Class_Initialize()
      ReDim internal_strData(0)
      ReDim internal_strStyle(0)
  End Sub

  Public Property Get strData(I)
      If I <= UBound(internal_strData) Then
          strData = internal_strData(I)
      Else
          strData = ""
      End If
  End Property

  Public Property Let strData(I, strString)
      If I > UBound(internal_strData) Then
          ReDim Preserve internal_strData(I)
          internal_UpperBound = I
      End If

      internal_strData(I) = strString
  End Property

  Public Property Get strStyle(I)
      If I <= UBound(internal_strStyle) Then
          strStyle = internal_strStyle(I)
      Else
          strStyle = ""
      End If
  End Property

  Public Property Let strStyle(I, strString)
      If I > UBound(internal_strStyle) Then
          ReDim Preserve internal_strStyle(I)
      End If

      internal_strStyle(I) = strString
  End Property

  Public Property Get LowerBound
      LowerBound = internal_LowerBound
  End Property

  Public Property Let LowerBound(I)
      internal_LowerBound = I
  End Property

  Public Property Get UpperBound
      UpperBound = internal_UpperBound
  End Property

  Public Property Let UpperBound(I)
      internal_UpperBound = I
  End Property
End Class


Dim gstrMachineName ' String
Dim gbIsMCAction ' Boolean 

'Neo add. (20180702)
Dim PRM_DOSCommand	'As String

Function ConvertYNtoBool(strYN)
Select Case LCase(strYN)
    Case "y"
        ConvertYNtoBool = True
    Case Else
        ConvertYNtoBool = False
End Select
End Function

'Neo: Check file exist.
Function FileExist(ByVal verifyFile)
	DIM fso    
	Set fso = CreateObject("Scripting.FileSystemObject")
	
	If (fso.FileExists(verifyFile)) Then
	  FileExist = True
	Else
	  FileExist = False
	End If	
End function

' Turn on QTrace debugging on KS level
Sub NQTrace(strMessage)

      If cintTraceLevel > 0 Then
              If Len(strMessage) < 150 Then
                      NQExt.QTrace "Action_DosCommand: " & strMessage & "                                          "
              Else
                      NQExt.QTrace "Action_DosCommand: " & strMessage & "                 "
              End If
      End If
End Sub


Sub DoEvent(Byref strDoEvent, strShortMessage, strDetailMessage, intSev, strAction, Byval strResourceName)
  If ConvertYNtoBool(strDoEvent) Then
      NQExt.CreateEvent intSev, strShortMessage, strAction, strResourceName, 0.0, strDetailMessage, "", 0, 0, 1
  End If
End Sub


Function AppendString(strToAppend, strToString, strDelimiter)

  ' If there is nothing to append, simply do not append anything...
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

Function PreProcessForXML(strMessage)
  Dim strNewMessage
  Dim lngRetCode
      NQTrace "PreProcessForXML: Enter"

      NQTrace "PreProcessForXML: Converting XML to plain text: " & CStr(strMessage)
      lngRetCode = NQExt.EventXMLToPlainText(strMessage, strNewMessage)
      NQTrace "PreProcessForXML: EventXMLToPlainText returned: " & CStr(lngRetCode)

      Select Case lngRetCode
      Case 0
          PreProcessForXML = strNewMessage
      Case -1 'Malformed XML Doc
          DoEvent "y", "Converting XML to plain text failed.", "The XML is a malformed XML document.", PRM_SeverityFail, "AKP_NULL", ""
          PreProcessForXML = strMessage
      Case -2 'Not event XML Doc
          PreProcessForXML = strMessage
      Case -3
          DoEvent "y", "Converting XML to plain text failed.", "XML translation failed with unknown reason.", PRM_SeverityFail, "AKP_NULL", ""
          PreProcessForXML = strMessage
      Case Else
          PreProcessForXML = strMessage
      End Select
      NQTrace "PreProcessForXML: Exit"
End Function


Function Collapse(ByVal strInput)
     Dim I
     Dim strItem
     Dim strText

     NQTrace "Collapse: strInput = " & CStr(strInput)
     strInput = CStr(Trim(strInput))
     NQTrace "Collapse: strInput [after trim] = " & CStr(strInput)

     For I = 1 To NQExt.ItemCount(strInput, " ")
            strItem = NQExt.Item(strInput, I, " ")
            If strItem <> "" Then
                   If strText = "" Then
                           strText = strItem
                   Else
                           strText = strText & " " & strItem
                   End If
            End If

     Next

     NQTrace "Collapse: Exit and returning collapsed string = " & strText

     Collapse = strText
End Function



Sub GetWordNumberFromInsertionString(strString, Byref lngFirstWord, Byref lngLastWord)
  Dim lngPos
  Dim lngPos2
  Dim strNumeric
  Dim strFirstNumber
  Dim strLastNumber

  lngPos = InStr(1, strString, "[")
  lngFirstWord = 0
  lngLastWord = 0

  If lngPos > 0 Then
      lngPos2 = InStr(lngPos, strString, "]") - 1
      strNumeric = Mid(strString, lngPos + 1, lngPos2 - lngPos)

      If InStr(1, strNumeric, "*") > 0 Then
          If Mid(strNumeric, 1, 1) = "*" Then
              lngFirstWord = 1
              lngLastWord = Mid(strNumeric, 2, Len(strNumeric) - 1)
          Elseif Mid(strNumeric, Len(strNumeric), 1) = "*" Then
              lngFirstWord = Mid(strNumeric, 1, Len(strNumeric) - 1)
              lngLastWord = 0
          End If
      Else
          If InStr(1, strNumeric, "-") > 0 Then
              strFirstNumber = NQExt.Item(strNumeric, 1, "-")
              strLastNumber = NQExt.Item(strNumeric, 2, "-")
          Else
              strFirstNumber = strNumeric
              strLastNumber = strNumeric
          End If

          If IsNumeric(strFirstNumber) Then
              lngFirstWord = CLng(strFirstNumber)
          End If

          If IsNumeric(strLastNumber) Then
              lngLastWord = CLng(strLastNumber)
          End If
      End If
  End If
End Sub


Function RemoveCtrlChars(ByVal strMessage)

  Dim strTemp

  strTemp = CStr(strMessage)

  NQTrace "RemoveCtrlChars: Enter with input string = " & strTemp

  strTemp = Replace(strTemp, vbCrLf, " ")
  strTemp = Replace(strTemp, vbCr, " ")
  strTemp = Replace(strTemp, vbLf, " ")
  strTemp = Replace(strTemp, vbFormFeed, " ")
  strTemp = Replace(strTemp, vbTab, " ")

  strTemp = Collapse(strTemp)

  NQTrace "RemoveCtrlChars: Exit and returning string = " & strTemp
  RemoveCtrlChars = strTemp

End Function


Function ProperlyFormattedInsertionString(strString, Byref strInsertionString, Byref strLeader, Byref strTrailer)

      Dim lngDollar1
      Dim lngDollar2
      Dim lngSubString1
      Dim lngSubString2

      lngDollar1 = InStr(1, strString, "$")

      If lngDollar1 > 0 Then
          lngDollar2 = InStr(lngDollar1 + 1, strString, "$")

          If lngDollar2 > lngDollar1 Then
              strInsertionString = Mid(strString, lngDollar1 + 1, lngDollar2 - lngDollar1 - 1)
              ProperlyFormattedInsertionString = True

              If lngDollar1 > 1 Then
                  strLeader = Mid(strString, 1, lngDollar1 - 1)
              End If

              If lngDollar2 < Len(strString) Then
                  strTrailer = Mid(strString, lngDollar2 + 1, Len(strString))

                  lngSubString1 = InStr(1, strTrailer, "[")
                  If lngSubString1 > 0 Then
                      lngSubString2 = InStr(lngSubString1 + 1, strTrailer, "]")

                      If lngSubString2 > lngSubString1 Then
                          strTrailer = Mid(strString, lngDollar2 + lngSubString2 + 1, Len(strString))
                      End If
                  End If
              End If
          End If
      Else
          ProperlyFormattedInsertionString = False
      End If
      
End Function


Function MakeSubstitutions(strInsertionString, Byref strToSubstitute, arystrSubstituteWith())
      Dim lngInsertFirstWord
      Dim lngInsertLastWord
      Dim strStringToInsert
      Dim I
      Dim strTemp

      NQTrace "MakeSubstitutions: Enter"

      If Len(strToSubstitute) > 0 Then
          strStringToInsert = ""

          GetWordNumberFromInsertionString strInsertionString, lngInsertFirstWord, lngInsertLastWord

          If Not (lngInsertFirstWord = 0) Or Not (lngInsertLastWord = 0) Then

              If lngInsertFirstWord = lngInsertLastWord Then
                  strStringToInsert = arystrSubstituteWith(lngInsertFirstWord - 1)
              Else
                  If lngInsertLastWord = 0 Then
                      lngInsertLastWord = UBound(arystrSubstituteWith) + 1
                  End If

                  For I = (lngInsertFirstWord - 1) To (lngInsertLastWord - 1)
                      If Not I < LBound(arystrSubstituteWith) And Not I > UBound(arystrSubstituteWith) Then
                          strStringToInsert = AppendString(strStringToInsert, arystrSubstituteWith(I), " ")
                      End If
                  Next
              end if

              strTemp = strStringToInsert
          Else
              strTemp = strToSubstitute
          End If
      Else
          strTemp = strToSubstitute
      End If

      MakeSubstitutions = strTemp
      
      NQTrace "MakeSubstitutions: Exit"
End Function


Function ProcessShortMessage(strFilter, arySubstitutes)
      Dim arystrDetailMsg
      Dim arystrShortMsg
      Dim arystrFilter
      Dim strInsertionString
      Dim I
      Dim strTemp
      Dim strLeader
      Dim strTrailer
      Dim strDetailMsg
      Dim strShortMsg

      NQTrace "ProcessShortMessage: Enter"

      NQTrace "ProcessShortMessage: (Short) arySubstitutes.strData(8) = " & arySubstitutes.strData(8)
      NQTrace "ProcessShortMessage: (Detail) arySubstitutes.strData(7) = " & arySubstitutes.strData(7)

      ' ENG295735: Remove formatting characters from messages before proceeding with split
      strDetailMsg = RemoveCtrlChars(arySubstitutes.strData(7))
      strShortMsg = RemoveCtrlChars(arySubstitutes.strData(8))
          
      ' Must get the number of items in each string that are space-delimited then set
      ' the number of dimensions (upper bound) of each array, before using it
      arystrDetailMsg = Split(CStr(strDetailMsg), " ", -1, 1)
          
      arystrShortMsg = Split(CStr(strShortMsg), " ", -1, 1)

      arystrFilter = Split(strFilter, " ", -1, 1)

      For I = 0 To UBound(arystrFilter)
          strLeader = ""
          strTrailer = ""

          NQTrace "ProcessShortMessage: Starting substitutions for " & CStr(arystrFilter(I))
          If ProperlyFormattedInsertionString(arystrFilter(I), strInsertionString, strLeader, strTrailer) Then
              NQTrace "ProcessShortMessage: Executing token replacement for - " & CStr(strInsertionString)
              Select Case LCase(strInsertionString)
                  Case "time"
                      arystrFilter(I) = strLeader & arySubstitutes.strData(0) & strTrailer
                  Case "jobid"
                      arystrFilter(I) = strLeader & arySubstitutes.strData(1) & strTrailer
                  Case "machinename"
                      arystrFilter(I) = strLeader & arySubstitutes.strData(2) & strTrailer
                  Case "severity"
                      arystrFilter(I) = strLeader & arySubstitutes.strData(3) & strTrailer
                  Case "ksname"
                      arystrFilter(I) = strLeader & arySubstitutes.strData(4) & strTrailer
                  Case "objectname"
                      arystrFilter(I) = strLeader & arySubstitutes.strData(5) & strTrailer

                  Case "eventid"
                      If gbIsMCAction = True Then
                          arystrFilter(I) = strLeader & "[EventID not available for MC action]" & strTrailer
                      Else
                          arystrFilter(I) = strLeader & arySubstitutes.strData(6) & strTrailer
                      End If

                  case "detailmsg"

                      If LCase(arystrFilter(I)) = "$detailmsg$" Then
                          ' ENG298688: If $DetailMsg$ used without word tokens to parse, dont' use string from above
                          ' with control chars removed
                          arystrFilter(I) = strLeader & arySubstitutes.strData(7) & strTrailer
                      Else
                          arystrFilter(I) = strLeader & MakeSubstitutions(arystrFilter(I), strDetailMsg, arystrDetailMsg) & strTrailer
                      End If

                  Case "shortmsg"
                      arystrFilter(I) = strLeader & MakeSubstitutions(arystrFilter(I), strShortMsg, arystrShortMsg) & strTrailer

                  Case "lf"   ' Allow line feeds
                          arystrFilter(I) = strLeader & vbLf & strTrailer
                  Case "cr"   ' Allow carriage returns
                          arystrFilter(I) = strLeader & vbCr & strTrailer
                  Case "crlf" ' Allow CRLFs
                          arystrFilter(I) = strLeader & vbCrLf & strTrailer
                  Case "tab"  ' Allow tabs
                          arystrFilter(I) = strLeader & "    " & strTrailer   ' Tab does not seem to work, so just pad it             
              End Select
          End If
      Next

      For I = 0 To UBound(arystrFilter)
          strTemp = AppendString(strTemp, arystrFilter(I), " ")
      Next

      ProcessShortMessage = strTemp

      
      NQTrace "ProcessShortMessage: Exit"
End Function



Function FormatCommand(strCommand, ByRef rdDataInColumn())
      FormatCommand = ProcessShortMessage(strCommand, rdDataInColumn)
End Function

'Neo memo: core run command
Function RunCommand(strCommandString, ByRef strErrorMessage)
      Dim strCommand
      Dim lngReturn
      Dim exitCode

      NQTrace "RunCommand: Enter"
      
      ' ENG201392 - Action_DosCommand: Action Failure: Converting XML to plain text failed.
      strCommand = "cmd /c " & """" & strCommandString & """"
      NQTrace "RunCommand: Executing command = " & strCommand
      lngReturn  = NQWinExt.nqCreateProcess("", CStr(strCommand), 0, CStr(""), clngTwoMinutes, exitCode)
      lngExitCode = CLng(exitCode)
      
      NQTrace "RunCommand: Return code = " & CStr(lngReturn) & ", and exit code = " & CStr(lngExitCode)

      If lngReturn  = 0 Then
              If lngExitCode = PRM_NormalExitCode Then
                      NQTrace "RunCommand: Exit code from command execution matched normal exit code set in KS of " & PRM_NormalExitCode
                      RunCommand = True
              Else
                      NQTrace "RunCommand: Error - command failed as exit code from command execution does NOT match normal exit code set in KS of " & PRM_NormalExitCode
                      strErrorMessage = "Command Failed: An unexpected exit code of " & CStr(lngExitCode) & " was returned"
                      RunCommand = False
              End If
      Else
              NQTrace "RunCommand: Error - execution of the command failed with an error code of " & CStr(lngReturn)
              strErrorMessage = "An attempt to execute the command failed with an error code of " & CStr(lngReturn)
              RunCommand = False
      End If

      NQTrace "RunCommand: Exit"
      
End Function


Function Initialize(Byref strInitializeMessage)
      Dim bInitializeFailed
      Dim strErrorMessage

      bInitializeFailed = False

      If Not NQExt.IsActionAllow(2, 0, strErrorMessage) Then
              DoEvent "y", "Action Failure: Action is not allowed", strErrorMessage, PRM_SeverityFail, "AKP_NULL", ""
              strInitializeMessage = "Action cannot be executed."
              bInitializeFailed = True
      End If

      If Len(PRM_DOSCommand) = 0 Then
              DoEvent "y", "Action Failure: No command to execute was specified", "You must specify a valid command to execute.", PRM_SeverityFail, "AKP_NULL", ""
              strInitializeMessage = "Action cannot be executed."
              bInitializeFailed = True
      End If

      gstrMachineName = NQExt.GetMachName()

      If NQExt.IsMCAction() And (UCase(MachineName) = UCase(gstrMachineName)) Then
              gbIsMCAction = True
      End If


      NQTrace "Initialize: Severity = " & Severity
      NQTrace "Initialize: PRM_SeverityMinimum = " & PRM_SeverityMinimum
      NQTrace "Initialize: PRM_SeverityMaximum = " & PRM_SeverityMaximum
      If (CInt(Severity) < CInt(PRM_SeverityMinimum)) Or (CInt(Severity) > CInt(PRM_SeverityMaximum)) Then
              strInitializeMessage = "Action will not execute due to event severity restriction"
              bInitializeFailed = True
      End If

      If bInitializeFailed Or Not Err.Number = 0 Then
              If Not Err.Number = 0 Then
                      strInitializeMessage    = Err.Description
              End If

              Initialize = False
      Else
              Initialize = True
      End If

End Function


Sub Main()

      Dim strInitializeMessage
      Dim strErrorMessage
      Dim strCommand
      Set rdDataInColumn = New typeXMLRowData
      
      '### Neo add. (20180702)
		Dim CPRM_MsgPhone	'As String
		Dim strSendCommand	'As String          	
      	Dim numItems
      	Dim i
      	Dim tmSrvs
      	
      NQTrace "Main: Enter"

      'The following information is supplied by the monitoring script:
              'JobID
              'EventID (if it is a management server action)
              'SiteID
              'RepositoryServer
              'RepositoryName
              'Severity
              'MachineName
              'ObjList
              'KPName
              'EventMsg
              'AgentMsg

	  
	  '### Neo Modify 
	  'case 1: PRM_DOSCommand = "cmd /c c:\snstest 203.66.172.133 " & PRM_MsgID & " " & PRM_MsgPasswd & " " & PRM_MsgPhone & " " & PRM_MsgMessage
	  'case 2: PRM_DOSCommand = " c:\snstest 203.66.172.133 " & PRM_MsgID & " " & PRM_MsgPasswd & " :MsgPhone " & PRM_MsgMessage
	  If PRM_SMScmdPath <> "" Then	  
	  	PRM_DOSCommand = " " & PRM_SMScmdPath & " " & PRM_MsgSrv & " " & PRM_MsgID & " " & PRM_MsgPasswd & " :MsgPhone " & PRM_MsgMessage  	
	  Else
	  	PRM_DOSCommand = " c:\snstest " & PRM_MsgSrv & " " & PRM_MsgID & " " & PRM_MsgPasswd & " :MsgPhone " & PRM_MsgMessage
	  End If

      If Initialize(strInitializeMessage) Then

              rdDataInColumn.strData(0) = FormatDateTime(Now(), vbGeneralDate)
              rdDataInColumn.strData(1) = JobID
              rdDataInColumn.strData(2) = UCase(MachineName)
              rdDataInColumn.strData(3) = CStr(Severity)
              rdDataInColumn.strData(4) = KPName
              
              NQTrace "Main: ObjList = " & CStr(ObjList)
              If NQExt.ItemCount(ObjList, ":") >= 2 Then
                      ' ENG270777: Return the 2nd object item and remainder of object list
                      rdDataInColumn.strData(5) = Mid(ObjList, InStr(ObjList, ":") + 1)
                      NQTrace "Main: Object = " & Mid(ObjList, InStr(ObjList, ":") + 1)
              Else
                      rdDataInColumn.strData(5) = ObjList
                      NQTrace "Main: Object = " & ObjList
              End If

              If Not gbIsMCAction Then
                      rdDataInColumn.strData(6) = EventID
              End If

              rdDataInColumn.strData(7) = Replace(Replace(Replace(PreProcessForXML(AgentMsg), cstrQuo, cstrTic), vbLf, vbFormFeed), vbCr, "")
              rdDataInColumn.strData(8) = EventMsg
              strCommand = FormatCommand(PRM_DOSCommand, rdDataInColumn)
              strCommand = Replace(strCommand, vbCrLf, " ")
              strCommand = Replace(strCommand, vbCr, " ")
              strCommand = Replace(strCommand, vbLf, " ")
              strCommand = Replace(strCommand, vbFormFeed, " ")


			  '### Neo Add. (20180702)
				If PRM_MsgPhone = "" And PRM_MsgPhoneFile = "" Then
					DoEvent "y", "No phone number specified.", "", PRM_SeverityFail, "AKP_COMPLETE", ""
					Exit Sub
				End If

				CPRM_MsgPhone = PRM_MsgPhone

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
						Exit Sub				
					End If
				End If
				
				'Neo: get number of phone.
				tmSrvs = Split(CPRM_MsgPhone,",")
				
				If (ubound(tmSrvs)+1 = 0) Then
					DoEvent "y", "No phone number specified.", "", PRM_SeverityFail, "AKP_COMPLETE", ""	
					Exit Sub	
				End If

				'Neo: Loop to send SMS command.
				For i = 0 To UBound(tmSrvs)
					If tmSrvs(i) <> "" Then
						strSendCommand = Replace(strCommand, ":MsgPhone", tmSrvs(i))
						
						'Neo: test sms command only without send sms.
						If ConvertYNToBool(PRM_TestOnly) Then
							DoEvent "y", "動作結果: 命令測試成功 (檢視詳細訊息)", "執行命令" & ebCrLf & _
									strSendCommand, PRM_SeverityTest, "AKP_NULL", ""
							DoEvent "y", "執行完成", "", 40, "AKP_COMPLETE", ""
						Else
							If RunCommand(strSendCommand, strErrorMessage) Then
								DoEvent "y", cstrQuo & "(" & cstr(i+1) & "/" & cstr(UBound(tmSrvs)+1) & ")簡訊發送已執行完成" & cstrQuo & "" , "", 40, "AKP_COMPLETE", ""
							Else
								DoEvent "y", "動作失敗: 執行發送簡訊動作失敗", "執行命令:" & ebCrLf & _
										strSendCommand & ebCrLf & ebCrLf & _
										"錯誤訊息:" & ebCrLf & _
										strErrorMessage, PRM_SeverityFail, "AKP_NULL", ""
								DoEvent "y", "動作已完成 with errors", "", 40, "AKP_COMPLETE", ""
							End If
						End If
									
					End If
				Next
      Else
              NQTrace "Main: Initialization failed - message is: " & strInitializeMessage
              DoEvent "y", strInitializeMessage, "", PRM_SeverityFail, "AKP_COMPLETE", ""
      End If

      
      NQTrace "Main: Exit"
End Sub
]]>
</Script>
</ScriptDef>

