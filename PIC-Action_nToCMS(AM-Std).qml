<PROLOGUE>
<![CDATA[

]]>
</PROLOGUE>


<KSID>
  <Type>Action</Type>
  <Name>PIC-Action_nToCMS(AM-Std)</Name>
  <Desc>Runs a syslog command. (v9.18.703.2)</Desc>
  <Version>
    <AppManID>9.18.703.2</AppManID>
    <KSVerID>1.9</KSVerID>
  </Version>
  <NeedPWD>0</NeedPWD>
  <AdminOnly>0</AdminOnly>
  <UnixOnly>0</UnixOnly>
  <DataSrcID>0</DataSrcID>
  <Platform>-1</Platform>
  <OptionExplicit>0</OptionExplicit>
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
  <Desc>Runs a syslog command (no user input is allowed). You can include arguments in the syslog string. (SH ver:  v9.18.703.2)</Desc>
  <Param name="FDR_EventNotification">
    <Desc>Event Notification</Desc>
    <ReqInput>0</ReqInput>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_SeverityFail">
    <Desc>Event severity -- Action failure</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>35</Value>
    <Unit>Severity</Unit>
    <ReqInput>1</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FDR_EventNotification</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="FDR_SeverityConfiguration">
    <Desc>Severity Configuration</Desc>
    <ReqInput>0</ReqInput>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_SeverityMinimum">
    <Desc>Minimum event severity for Action</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>1</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FDR_SeverityConfiguration</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_SeverityMaximum">
    <Desc>Maximum event severity for Action</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>10</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FDR_SeverityConfiguration</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="nFDR_SysLog">
    <Desc>Syslog configure</Desc>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="nPRM_sysDebug">
    <Desc>Enable debug mode?</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>10</Size>
    <Value>Enable</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN()</I_Type>
    <Parent>nFDR_SysLog</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="nPRM_sysServer">
    <Desc>Syslog server? (protocol://server:port)</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>5000</Size>
    <Value>TCP://172.16.89.10:514,TCP://172.16.88.197:514</Value>
    <ReqInput>1</ReqInput>
    <Parent>nFDR_SysLog</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="nPRM_sysProtocol">
    <Desc>Syslog server protocol type? (TCP / UDP)</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>3</Size>
    <Value>UDP</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_HIDDEN()</I_Type>
    <Parent>nFDR_SysLog</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="nPRM_sysPort">
    <Desc>Syslog server port number? (1 ~ 65535)</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>65535</Max>
    <Value>514</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_HIDDEN()</I_Type>
    <Parent>nFDR_SysLog</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="nPRM_sysPrior">
    <Desc>syslog message priority? </Desc>
    <Type>String</Type>
    <Size>25</Size>
    <Value>Alert</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_COMBOBOX("Emergency","Alert","Critical","Error","Warning","Notice","Informational","Debug")</I_Type>
    <Parent>nFDR_SysLog</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="nPRM_sysMsg">
    <Desc>Syslog message?</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>8000</Size>
    <Value>$Time$ | $Severity$ | $MachineName$ | $KSName$ | (AppManager-Lab)  ($JobID$) ($EventID$) ($ShortMsg$)</Value>
    <ReqInput>1</ReqInput>
    <Parent>nFDR_SysLog</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="FDR_Action">
    <Desc>Action</Desc>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_DOSCommand">
    <Desc>Non-interactive DOS command</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>256</Size>
    <Value>FSsyslogClient.exe</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_HIDDEN()</I_Type>
    <Parent>FDR_Action</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter>DOScmd</OldParameter>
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
  <Param name="FDR_Log">
    <Desc>Log Setting</Desc>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_LogFolder">
    <Desc>Log Folder </Desc>
    <Value>C:\temp\Action_SyslogLog</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_FOLDER_SELECT</I_Type>
    <Parent>FDR_Log</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_Retry">
    <Desc>Retry when command Fail</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>10</Max>
    <Value>2</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FDR_Action</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_Delay">
    <Desc>Wait Between send command</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>60</Max>
    <Value>3</Value>
    <Unit>sec</Unit>
    <ReqInput>1</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FDR_Action</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
</Parameter>

<ActionDef></ActionDef>

<AdvanceConfig></AdvanceConfig>

<ScriptDef>
  <Script language="VBScript">
<![CDATA['### Please do not remove the following comments.
'### Version string added by setQMLVersion.exe during build process.
'### Copyright (c) Foreshow Corp.  All rights reserved. 1995 ~ 2017
'### 
'### Filename:  PICAction_SysLogSender.qml
'### Branch:    9.x
'### Version: 	v9.18.703.2
'### 
'### Modified date: 2018/07 by Slowhand
'### Fix 732 Error Log File lock to write
'### Fix MC encountered script exception [Line: 908]'UBound'
'### Modified date: 2018/03 by Slowhand
'### multi sysLog server
'### add Log Message KSname+JobID_date.log
'### retry(resend)
'### Last modified date: 2017/12/20 released
'### Designer by Neo.Hung(Foreshow Corp.)
'### Note: 1. Use FSsyslogClient.exe command to send a syslog message.
'###	   2. Enable TCP/UDP select.
'###	   3. Error controll
'###	   4. Add send multi-syslog. (sh)
'###	   5. Enable action log save. (sh)
'###	   6. Modified syslog server format. ex: tcp://localhost:514,udp://syslogsrv1:524
'###
'### FSsyslogClient ref:
'### /// <param name="debugMode">disable = 0, enable= 1</param>
'### /// <param name="syslogServerAddress"></param>
'### /// <param name="port">TCP</param> "TCP or UDP" <- new
'### /// <param name="port">514</param>
'### /// <param name="priority">Emergency = 0, Alert = 1, Critical = 2, Error = 3, Warning = 4, Notice = 5, Informational = 6, Debug = 7,</param>
'### /// <param name="body">message</param>

'https://msdn.microsoft.com/en-us/library/314cz14s(v=vs.84).aspx
Const ForReading = 1, ForWriting = 2, ForAppending = 8
Const TristateUseDefault = -2, TristateTrue = -1, TristateFalse = 0
Const clngInfinite = &HFFFFFFFF&
Const clngTwoMinutes = 120000
Const clngErrorCodeSuccess = 0
Const cstrTic = "'"
Const cstrQuo = """"
Const cintTraceLevel = 0         ' Set to 1 for global ks tracing to the mctrace.log

'N: syslog parm
Dim nP_sDebug	' int
Dim nP_sIP		' String
Dim nP_sPro		' String
Dim nP_sPor		' String
Dim nP_sPri		' String

Dim logMessage

'##########################################################################################
'N: Pre process syslog para

Sub ProcSyslog
	'<param name="debugMode">
		Select Case nPRM_sysDebug
		Case "Enable"
			nP_sDebug = "1"
		Case Else
			nP_sDebug = "0"
		End Select	
	'<param name="syslogServerAddress">
		nP_sIP = cstr(nPRM_sysIP)
	'<param name="port">
		nP_sPro = cstr(nPRM_sysProtocol)	
	'<param name="port">
		nP_sPor = cstr(nPRM_sysPort)
	'<param name="priority">
		Select Case nPRM_sysPrior
		Case "Emergency"
			nP_sPri = "0"
		Case "Alert"
			nP_sPri = "1"
		Case "Critical"
			nP_sPri = "2"			
		Case "Error"
			nP_sPri = "3"
		Case "Warning"
			nP_sPri = "4"
		Case "Notice"
			nP_sPri = "5"		
		Case "Informational"
			nP_sPri = "6"														
		Case Else
			nP_sPri = "7"
		End Select	
End Sub
'##########################################################################################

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


Function ConvertYNtoBool(strYN)
Select Case LCase(strYN)
    Case "y"
        ConvertYNtoBool = True
    Case Else
        ConvertYNtoBool = False
End Select
End Function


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

	  'Neo add error control 
	  On Error Resume next
	  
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

	  'N: modified
      'If Len(PRM_DOSCommand) = 0 Then
      If Len(nPRM_sysMsg) = 0 Then
              DoEvent "y", "Action Failure: No message was specified", "You must specify a valid message to send.", PRM_SeverityFail, "AKP_NULL", ""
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

Function Console(strCmd)
'https://gist.github.com/simply-coded/a06d1adc4c6c96e1282bcb9be6e55ed7
'@description: Run command prompt command and get its output.
'@author: Jeremy England ( SimplyCoded ) 
'SaveLog "Console:" & strCmd   
  Dim Wss, Cmd, Return, Output
  Set Wss = CreateObject("WScript.Shell")
  Set Cmd = Wss.Exec("cmd.exe")
  Cmd.StdIn.WriteLine strCmd & " 2>&1"
  Cmd.StdIn.Close
  While InStr(Cmd.StdOut.ReadLine, ">" & strCmd) = 0 : Wend
  Do : Output = Cmd.StdOut.ReadLine
    If Cmd.StdOut.AtEndOfStream Then 
		Exit Do 
    Else 
		If len(Output)> 0 Then 
			Output = Output & ";"  
		End If
		Return = Return & Output  '& vbLf
	End If
  Loop
 ' SaveLog "Return:[" & Return &"]" 
  Console = Return 'Trimlinebreak(Return)
End Function

Function Trimlinebreak(str)
 If Len(str) <> 0 Then
        If Right(str, 2) = vbCrLf Or Right(str, 2) = vbNewLine Then 
            str = Left(str, Len(str) - 2)
        End If
		If Right(str, 1) = vbLf or Right(str, 1) = vbCr Then 
			str = Left(str, Len(str) - 1)
		End If
 End If
	Trimlinebreak = str
 End Function
	


Sub Delay( seconds )
	Dim wshShell, strCmd
	Set wshShell = CreateObject( "WScript.Shell" )

'SaveLog "Delay:" & seconds   

	strCmd = wshShell.ExpandEnvironmentStrings( "%COMSPEC% /C (TIMEOUT.EXE /T " & seconds & " /NOBREAK)" )
	wshShell.Run strCmd, 0, 1
	Set wshShell = Nothing
End Sub

Function SaveLog(message)

	If(Len(PRM_LogFolder) >0) Then
		
		logFilename = PRM_LogFolder & "\" _
						& KPName _
						& "_" & JobID _
						& "_" & Year(Now()) & Right("00" & Month(Now()),2) & Right("00" & Day(Now()),2) _
						& ".log"
	'	 DoEvent "y", "logFilename: "& logFileName , "", 40, "AKP_COMPLETE", ""
		On Error Resume Next
		 
			Set objFSO=CreateObject("Scripting.FileSystemObject")
		
	
			Set objFile = objFSO.OpenTextFile(logFilename, ForAppending,True,TristateTrue)
			objFile.Write message & Vbcrlf
			objFile.Close   
			
		If Err.Number <> 0 Then
			  shortmsg = "savelog to " & logFilename & " Error: "
			  detailmsg = Err.Description & vbCrlf & _
			  			  "message to write " & vbCrlf & _
			  			  "--------------------------------------"  & vbCrlf & _
			  			   message
				'MyCreateEvent 40, shortmsg, detailmsg ,strobj
				DoEvent 	"y", shortmsg  , detailmsg, 40, "AKP_COMPLETE", ""
				
			  Err.Clear
			  'responsetime = objRegEx.Replace(line,"$5")
		End If
				
			
			 
	End If
End Function

Function SendSysLog(command, retry)
    
'KSname: KPName
'JobID: JobID
'Cmd: strCommand
	


	CurrentDate = Year(Now()) &"-"& Right("00" & Month(Now()),2) &"-"& Right("00" & Day(Now()),2)
	CurrentTime = CurrentDate & " "& Right("00" & Hour(Now()), 2) &":"& Right("00" &Minute(Now()),2) &":"& Right("00" & Second(Now()),2) 
	
	logString = CurrentTime _
      				& " ^^KS: "& KPName _
      				& " ^^Cmd: "&  command _
      				& " ^^ Result: "
      				

 	stdout = Console(command)
	'SaveLog "["& stdout &"] Len: " & Len(stdout)
	
	 If Len(stdout) > 0  Then
			
                  DoEvent "y", "Action Failure: Failed to execute syslog command", "Command: " & vbCrlf & _
                                  command & vbCrLf & vbCrLf & _
                                  "Error Message:" & vbCrLf & _
                                  stdout, PRM_SeverityFail, "AKP_NULL", ""
                  'DoEvent "y", "Action completed with errors: "& stdout, "", 40, "AKP_COMPLETE", ""
              
      
         	logString = logString & "("& retry &")" &  " Error: " & stdout
         	logMessage = logMessage & vbCrlf & logString
         	
			'SaveLog logString
              SendSysLog = False
  	 Else
  		    'DoEvent 	"y", strCommand,"", 30, "AKP_COMPLETE", ""
          	'DoEvent "y", cstrQuo & command & cstrQuo & " completed successfully", "", 40, "AKP_COMPLETE", ""
            logString = logString & "("& retry &")" & "Success" 
            logMessage = logMessage & vbCrlf & logString
            
            'SaveLog logString
            
        	SendSysLog = True
     End If    
End Function

Sub Main()

	logMessage = ""

      Dim strInitializeMessage
      Dim strErrorMessage
      Dim strCommand
      Set rdDataInColumn = New typeXMLRowData
      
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
	
	'N: Process syslog parm
	ProcSyslog
	
	
	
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
              'N: modified
              'strCommand = FormatCommand(PRM_DOSCommand, rdDataInColumn)
              strCommand = FormatCommand(nPRM_sysMsg, rdDataInColumn)
              strCommand = Replace(strCommand, vbCrLf, " ")
              strCommand = Replace(strCommand, vbCr, " ")
              strCommand = Replace(strCommand, vbLf, " ")
              strCommand = Replace(strCommand, vbFormFeed, " ")
			   'N: Process strCommand
			   
			  
			sysServers = Split(nPRM_sysServer ,",")
			actionDetail = ""
			success = 0
			
			For i=0 To Ubound(sysServers)
				sIP = ""
				sPor = "514"
				sPro = "TCP"
				
				isSent = False
				
				serverArray = Split( sysServers(i) , ":")
				serverArrayBound = UBound(serverArray)
				Select Case serverArrayBound
					Case 0
						sIP = serverArray(0)
					Case 1
						If(InStr(format,"//")) Then
							sPro = serverArray(0)
							sIP =   Replace(serverArray(1), "//","")
						Else
							sIP =  serverArray(0)
							sPor = serverArray(1)
						End If
						
					Case 2
						sPro = serverArray(0)
						sIP =  Replace(serverArray(1), "//","")
						sPor = serverArray(2)
				End Select
				If ( Len(sIP) > 0 ) Then
				  command =	"FSsyslogClient.exe " & cstrQuo & _ 
	      						"1"	& cstrQuo & " " & cstrQuo & _ 
				      			sIP		& cstrQuo & " " & cstrQuo & _ 
				      			sPor		& cstrQuo & " " & cstrQuo & _ 
				      			sPro		& cstrQuo & " " & cstrQuo & _ 
				      			nP_sPri		& cstrQuo & " " & cstrQuo & _ 
				      			strCommand  & cstrQuo
				      			
				  For r = 0 To PRM_Retry
				  
				  	If( SendSysLog(command, r) ) Then
				  	'Default Delay 1s
				  		isSent = True
					  	Delay 1
				  		 Exit For
				  	End If
				  	Delay PRM_Delay
				  Next
			   End If
			   
			   If isSent = True Then
			   
				  	success = success + 1
				  	actionDetail = actionDetail & sysServers(i) & "[OK];"&Vbcrlf
				Else
					actionDetail = actionDetail & sysServers(i) & "[Err];"&Vbcrlf
				End If

			Next
			
			
	      'N: message test
	     'DoEvent 	"y", strCommand,"", 30, "AKP_COMPLETE", ""
	     On Error Resume Next
	     
	       total = Ubound(sysServers)+1
	       
	       If Err.Number <> 0 Then
				  shortmsg = "sysServers Error " & nPRM_sysServer
				  detailmsg = Err.Description & vbCrlf & _
				  			  "Ubound(sysServers) " & vbCrlf & _
				  			  "--------------------------------------"  & vbCrlf & _
				  			   Ubound(sysServers)
				  			   
					'MyCreateEvent 40, shortmsg, detailmsg ,strobj
					DoEvent 	"y", shortmsg  , detailmsg, 40, "AKP_COMPLETE", ""
					
				  Err.Clear
				  'responsetime = objRegEx.Replace(line,"$5")
				  total = 1
			End If
					
					
	       If success = total Then
	
			   DoEvent 	"y", "Sent to [" & success & "/" & total & "] completed." ,"", 40, "AKP_COMPLETE", ""
		   Else
			   DoEvent 	"y", "Sent to [" & success & "/" & total & "] completed. " & actionDetail ,"", 40, "AKP_COMPLETE", ""	   
		   End If			
		   If len(logMessage) > 0 Then
		   		SaveLog logMessage
		   End If
		   
      Else
              NQTrace "Main: Initialization failed - message is: " & strInitializeMessage
              'DoEvent "y", strInitializeMessage, "", 40, "AKP_COMPLETE", ""
      End If

	   
      NQTrace "Main: Exit"
End Sub
]]>
</Script>
</ScriptDef>

