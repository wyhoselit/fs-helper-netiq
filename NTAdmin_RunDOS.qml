<KSID>
  <Type>Regular</Type>
  <Name>NTAdmin_RunDOS</Name>
  <Desc>Runs a non-interactive DOS command.</Desc>
  <Version>
    <AppManID>8.1.82.0</AppManID>
    <KSVerID>1.1</KSVerID>
  </Version>
  <NeedPWD>0</NeedPWD>
  <AdminOnly>1</AdminOnly>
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
      <Minute>0</Minute>
      <Second>1800</Second>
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
  <Desc>Runs a non-interactive DOS command. This Knowledge Script raises an event if an unexpected exit code is raised. Click Help for more information.</Desc>
  <Param name="FDR_EventNotification">
    <Desc>Event Notification</Desc>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_EventNormalExitCode">
    <Desc>Create event if command executes successfully?</Desc>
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
  <Param name="PRM_SeverityNormalExitCode">
    <Desc>Severity - Command executed successfully</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>25</Value>
    <Unit>Severity</Unit>
    <ReqInput>1</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>PRM_EventNormalExitCode</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter>NormalExitSeverity</OldParameter>
  </Param>
  <Param name="PRM_EventCommandFailed">
    <Desc>Create event if process failed to execute?</Desc>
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
  <Param name="PRM_SeverityCommandFailed">
    <Desc>Severity - Command failed to execute</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>5</Value>
    <Unit>Severity</Unit>
    <ReqInput>1</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>PRM_EventCommandFailed</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter>SEV_MatchExit</OldParameter>
  </Param>
  <Param name="PRM_SeverityFail">
    <Desc>Severity - Job failure</Desc>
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
  </Param>
  <Param name="FDR_DataCollection">
    <Desc>Data Collection</Desc>
    <ReqInput>0</ReqInput>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_DataExitCode">
    <Desc>Collect exit code data?</Desc>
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
  <Param name="FDR_Administration">
    <Desc>Administration</Desc>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_NormalExitCode">
    <Desc>Normal/Expected exit code</Desc>
    <Type>Integer</Type>
    <Value>0</Value>
    <Unit>Exit Code</Unit>
    <ReqInput>1</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FDR_Administration</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter>MatchExit</OldParameter>
  </Param>
  <Param name="PRM_Command">
    <Desc>Command or full path to script file</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>8000</Size>
    <Value>c:\temp\myscript.bat</Value>
    <ReqInput>1</ReqInput>
    <Parent>FDR_Administration</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter>DOScmd</OldParameter>
  </Param>
  <Param name="PRM_FileOutput">
    <Desc>Full path to command output file</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>500</Size>
    <ReqInput>0</ReqInput>
    <I_Type>I_FILE_SELECT()</I_Type>
    <Parent>FDR_Administration</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter>FileOut</OldParameter>
  </Param>
  <Param name="PRM_FileErrorOutput">
    <Desc>Full path to error output file</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>500</Size>
    <ReqInput>0</ReqInput>
    <I_Type>I_FILE_SELECT()</I_Type>
    <Parent>FDR_Administration</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter>FileErrOut</OldParameter>
  </Param>
  <Param name="PRM_AppendOutputFile">
    <Desc>Append to output files?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>ynYN</Range>
    <Value>y</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_Administration</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter>DO_APPEND</OldParameter>
  </Param>
  <Param name="PRM_WaitTime">
    <Desc>Time to wait for process to complete</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>1000000</Max>
    <Value>10</Value>
    <Unit>Seconds</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FDR_Administration</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter>WaitTime</OldParameter>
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
'### Copyright (c) 2016 NetIQ Corporation. All rights reserved.
'### VERSION: 8.1.82.0



Const cstrKSType                                                = "Command Execution"
Const cstrKSName                                                = "NTAdmin_RunDOS"
Const cstrApplicationName                               = "NT"
Const cstrACType                                                = "NTAdmin"
Const cstrDataLegend                                    = "Command execution results"
Const cstrUnitNumber                                    = "^^#"
Const cstrGUID                                                  = "{C460F059-E347-407c-9B67-ADA1439B66B8}"
Const cstrTic                                                   = "'"
Const cstrQuo                                                   = """"
Const cstrNTMachineFolder                               = "NT_MachineFolder = "
Const cintTraceLevel = 0                               ' Set to 1 for global ks tracing to the mctrace.log
Const clngForReading                                    = 1
Const clngForWriting                                    = 2
Const clngForAppending                                  = 8
 
Const vbNormal                                                  = 0
Const vbReadOnly                                                = 1
Const vbHidden                                                  = 2
Const vbSystem                                                  = 4
Const vbVolume                                                  = 8
Const vbDirectory                                               = 16
Const vbArchive                                                 = 32
Const vbAlias                                                   = 1024
Const vbCompressed                                              = 2048

'Constants for Formatting the Error Messages returned by Execute Command
Const FORMAT_MESSAGE_ALLOCATE_BUFFER    = &H100
Const FORMAT_MESSAGE_ARGUMENT_ARRAY     = &H2000
Const FORMAT_MESSAGE_FROM_HMODULE               = &H800
Const FORMAT_MESSAGE_FROM_STRING                = &H400
Const FORMAT_MESSAGE_FROM_SYSTEM                = &H1000
Const FORMAT_MESSAGE_IGNORE_INSERTS     = &H200
Const FORMAT_MESSAGE_MAX_WIDTH_MASK     = &HFF
Const LANG_USER_DEFAULT                                 = &H400&

Const ARG_OUTPUT = 1
const ARG_INPUT = 0

Class typeXMLRowData
      Private local_strStyle
      Private local_strData
      Private internal_LowerBound
      Private internal_UpperBound
      
      Private Sub Class_Initialize()
              ReDim local_strStyle(0)
              ReDim local_strData(0)
      End Sub

      Public Property Get strStyle(index)
              If index <= UBound(local_strStyle) Then
                      strStyle = local_strStyle(index)
              Else
                      strStyle = ""
              End If
      End Property

      Public Property Let strStyle(index, pstrString)
              If index > UBound(local_strStyle) Then
                      ReDim Preserve local_strStyle(index)
              End If

              local_strStyle(index) = strString
      End Property
      
      Public Property Get strData(index)
              If index <= UBound(local_strData) Then
                      strData = local_strData(index)
              Else
                      strData = ""
              End If
      End Property
      
      Public Property Let strData(index, pstrString)
              If index > UBound(local_strData) Then
                      Redim Preserve local_strData(index)
                      internal_UpperBound = index
              End If
      
              local_strData(index) = pstrString
      End Property
      
      Public Property Get LowerBound
              LowerBound = internal_LowerBound
      End Property

      Public Property Let LowerBound(index)
              internal_LowerBound = index
      End Property

      Public Property Get UpperBound
              UpperBound = internal_UpperBound
      End Property

      Public Property Let UpperBound(index)
              internal_UpperBound = index
      End Property
End Class

Class typeNQCommon
      Private local_DataTypeRaw
      Private local_ACName
      Private local_ACValue

      Private Sub Class_Initialize()
              local_DataTypeRaw = ""
              local_ACName = ""
              local_ACValue = ""
      End Sub
                                                               
      Public Property Get DataTypeRaw()
              DataTypeRaw = local_DataTypeRaw
      End Property
      
      Public Property Let DataTypeRaw(pstrString)
              local_DataTypeRaw = pstrString
      End Property

      Public Property Get ACName()
              ACName = local_ACName
      End Property
      
      Public Property Let ACName(pstrString)
              local_ACName = pstrString
      End Property

      Public Property Get ACValue()
              ACValue = local_ACValue
      End Property
      
      Public Property Let ACValue(pstrString)
              local_ACValue = pstrString
      End Property
End Class

Dim gstrNQCommon
Dim gobjWin32
Dim gbInitializeFail
Dim gbDeleteFileAfterEvent
Dim gbIsDetailMsgInFile
'ENG209718 - NTAdmin_RunDos doesn't escape the special XML characters
Dim gobjFs
Set gstrNQCommon                                = New typeNQCommon

' Turn on QTrace debugging on KS level
Sub NQTrace(strMessage)
      If cintTraceLevel > 0 Then
              If Len(strMessage) < 150 Then
                      NQExt.QTrace "NTAdmin_RunDOS: " & strMessage & "                                          "
              Else
                      NQExt.QTrace "NTAdmin_RunDOS: " & strMessage & "                 "
              End If
      End If
End Sub

Function GetXMLBeginTag()  
      GetXMLBeginTag = "<?xml version='1.0'?>"
End Function

Function ConvertYNtoBool(strYN)  
  Select Case LCase(strYN)
      Case "y"
          ConvertYNtoBool = True
      Case Else
          ConvertYNtoBool = False
  End Select
End Function

Function ConvertBoolToString(bool, strTrue, strFalse)  
  Select Case bool
      Case True
          ConvertBoolToString = CStr(strTrue)
      Case False
          ConvertBoolToString = CStr(strFalse)
  End Select
End Function

Function ConvertBoolToLong(bool, lngTrue, lngFalse)  
  Select Case bool
      Case True
          ConvertBoolToLong = CLng(lngTrue)
      Case False
          ConvertBoolToLong = CLng(lngFalse)
  End Select
End Function

Function DeleteFile(Byval strFileName, Byref strErrorMessage)  
      Dim objFSO
      Dim objFile

      On Error Resume Next
      NQTrace "DeleteFile: Enter"
      Set objFSO = CreateObject("Scripting.FileSystemObject")
      If Err.Number <> 0 Or objFSO Is Nothing Then
              NQTrace "DeleteFile: Error attempting to create handle to FileSystemObject class"
              On Error Goto 0
              Exit Function
      End If
      NQTrace "DeleteFile: Attempting to delete the file: " & strFileName

      DeleteFile              = True
      If objFSO.FileExists(strFileName) Then
              Set objFile             = objFSO.GetFile(strFileName)

              If (objFile.Attributes And vbReadOnly) = vbReadOnly Then
                      objFile.Attributes = objFile.Attributes - vbReadOnly
              End If

              Set objFile = Nothing
              objFSO.DeleteFile strFileName
              If Not Err.Number = 0 Then
                      strErrorMessage = Err.Description
                      DeleteFile              = False
                      NQTrace "DeleteFile: Error deleting the file: " & strFileName & ".  Error Message: " & strErrorMessage
              End If
              Set objFSO = Nothing
      End If

      On Error Goto 0
      NQTrace "DeleteFile: Exit"
End Function

Function GetDynamicLegendXML(strKSName, strApplication, strACType, strObjectName, strObjectInfo, _
      strFullPathObjectName, strFullPathDelim, strDescription, strUnit)  

      Dim strTemp
      NQTrace "GetDynamicLegendXML: Enter"

      strTemp = "<?xml version=""1.0""?>"                                                                                                                             & _
                              "<APPMANAGER>"                                                                                                                                          & _
                                      "<LEGENDDETAIL>"                                                                                                                                & _
                                              "<ORIGINKSNAME>"                & strKSName                             & "</ORIGINKSNAME>"                     & _
                                              "<APPLICATION>"                 & strApplication                & "</APPLICATION>"                      & _
                                              "<ACTYPE>"                              & strACType                             & "</ACTYPE>"                           & _
                                              "<DESCRIPTION>"                 & strDescription                & "</DESCRIPTION>"                      & _
                                              "<OBJECTINFO>"                  & strObjectInfo                 & "</OBJECTINFO>"                       & _
                                              "<OBJECTNAME>"                  & strObjectName                 & "</OBJECTNAME>"                       & _
                                              "<FULLPATHOBJECTNAME>"  & strFullPathObjectName & "</FULLPATHOBJECTNAME>"       & _
                                              "<FULLPATHDELIM>"               & strFullPathDelim              & "</FULLPATHDELIM>"            & _
                                              "<UNIT>"                                & strUnit                               & "</UNIT>"                                     & _
                                      "</LEGENDDETAIL>"                                                                                                                               & _
                              "</APPMANAGER>"

      NQTrace "GetDynamicLegendXML: XML Contents: " & strTemp
      GetDynamicLegendXML = strTemp
      NQTrace "GetDynamicLegendXML: Exit"
End Function

Sub DoEvent(Byref strDoEvent, strEventType, strShortMessage, strDetailMessage, intSev, strAction, strResourceName,  bDeleteFile)
  Dim lngMessageType
  Dim strSeparator
  Dim lngDeleteFile
      Dim strErrorMessage
      Dim objFSO
      NQTrace "DoEvent: Enter"

      If ConvertYNtoBool(strDoEvent) Then
              lngMessageType  = 0
              lngDeleteFile   = 0

              On Error Resume Next
              Set objFSO = CreateObject("Scripting.FileSystemObject")
              If Err.Number <> 0 Or objFSO Is Nothing Then
                      NQTrace "DoEvent: Error attempting to create handle to FileSystemObject class"
                      'treating it as file not exists.....
              Else
                      If True = gbIsDetailMsgInFile Then
                              If objFSO.FileExists(strDetailMessage) Then
                                      If Not Err.Number = 0 Then
                                              NQTrace "DoEvent: Warning - file does not exist (assuming string text instead): " & strDetailMessage
                              Else
                                      lngMessageType          = 1
      
                                      If CBool(bDeleteFile) Then
                                              lngDeleteFile   = 1
                                      End If
                                      End If
                              End If
                              Set objFSO = Nothing
                      End If
              End If
              On Error Goto 0

              If Len(strEventType) = 0 Then
                      strSeparator = ""
              Else
                      strSeparator = ": "
              End If

              NQext.CreateEvent intSev, strEventType & strSeparator & strShortMessage, strAction, strResourceName, 0.0, strDetailMessage, "", 0, lngMessageType, lngDeleteFile

              NQext.NQSleep(100)
              If lngDeleteFile = 1 Then
                      If Not DeleteFile(strDetailMessage, strErrorMessage) Then
                              NQTrace "DoEvent: WARNING - The temporary file " & cstrQuo & strDetailMessage & cstrQuo & " could not be deleted.  The error message returned is: " & strErrorMessage & "."
                      End If
              End If
      End If
      NQTrace "DoEvent: Exit"
End Sub

Function GetSchemaXML(strDetailMessage)
      Dim strXML 
      Dim strLine 
      Dim lngPosBeginning 
      Dim lngPosEnd 
      Dim bMessageInFile 
      Dim objFSO
      Dim objFile
      Dim strTmpXML

      NQTrace "GetSchemaXML: Enter"
      On Error Resume Next

      strXML          = ""
      strTmpXML       = ""
      Set objFSO      = CreateObject("Scripting.FileSystemObject")
      If Err.Number <> 0 Or objFSO Is Nothing Then
              NQTrace "GetSchemaXML: Error attempting to create handle to FileSystemObject class"
              'treating it as file not exists.....
              bMessageInFile = False
      Else
              If True = gbIsDetailMsgInFile Then
                      If objFSO.FileExists(strDetailMessage) Then
                              If Not Err.Number = 0 Then
                                      NQTrace "GetSchemaXML: Warning - file does not exist (assuming string text instead): " & strDetailMessage
                                      bMessageInFile = False
                              Else
                                      bMessageInFile = True
                              End If
                      End If
              End If
      End If

      If bMessageInFile Then
              Set objFile = objFSO.OpenTextFile(strDetailMessage, clngForReading)
              If Err.Number = 0 Then
                      Do While objFile.AtEndOfStream <> True
                              If Err.Number = 0 Then
                                      strLine = objFile.ReadLine
                  NQTrace "GetSchemaXML: Line = " & strLine
                  strTmpXML = AppendString(strTmpXML, strLine, "")
                              Else
                                      Exit Do
                              End If 
                      Loop
                      objFile.Close
                      NQTrace "StripSchemaFromXML: Schema Value from XML considering string text from File -- " & strTmpXML
              Else
                      If False = gbIsDetailMsgInFile Then
                              NQTrace "GetSchemaXML: Warning - File could not be opened assuming string text instead. Error Description = " & Err.Description
                              strTmpXML = strDetailMessage
                      Else
                              strTmpXML = ""
                      End If
              End If  
      Else
              strTmpXML = strDetailMessage
      End If

      If Len(strTmpXML) > 0 Then
              lngPosEnd               = InStr(strTmpXML,"</CDEF>")
              strXML                  = AppendString(strXML, Mid(strTmpXML,1,lngPosEnd + 6), "")
              lngPosBeginning = lngPosEnd + 6
              lngPosBeginning = InStr(lngPosBeginning, strTmpXML, "</TABLE>")
              strXML                  = AppendString(strXML, Mid(strTmpXML,lngPosBeginning), "")
      End If

      NQTrace "GetSchemaXML: strXML = " & strXML
      GetSchemaXML = strXML

      On Error Goto 0
      Set objFile = Nothing
      Set objFSO  = Nothing
      NQTrace "GetSchemaXML: Exit"
End Function

Const BITS_TO_A_BYTE                    = 8
Const BYTES_TO_A_WORD                   = 4
Const BITS_TO_A_WORD                    = 32

Dim m_lOnBits(30)
Dim m_l2Power(30)

Function LShift(lValue, iShiftBits)  
  If iShiftBits = 0 Then
      LShift          = lValue
      Exit Function
  ElseIf iShiftBits = 31 Then
      If lValue And 1 Then
          LShift      = &H80000000
      Else
          LShift      = 0
      End If
      Exit Function
  ElseIf iShiftBits < 0 Or iShiftBits > 31 Then
      Err.Raise 6
  End If

  If (lValue And m_l2Power(31 - iShiftBits)) Then
      LShift          = ((lValue And m_lOnBits(31 - (iShiftBits + 1))) * m_l2Power(iShiftBits)) Or &H80000000
  Else
      LShift          = ((lValue And m_lOnBits(31 - iShiftBits)) * m_l2Power(iShiftBits))
  End If
End Function

Function RShift(lValue, iShiftBits)  
      Dim lngLong

  If iShiftBits = 0 Then
      RShift          = lValue
      Exit Function
  ElseIf iShiftBits = 31 Then
      If lValue And &H80000000 Then
          RShift      = 1
      Else
          RShift      = 0
      End If
      Exit Function
  ElseIf iShiftBits < 0 Or iShiftBits > 31 Then
      Err.Raise 6
  End If

  lngLong                     = (lValue And &H7FFFFFFE) \ m_l2Power(iShiftBits)

  If (lValue And &H80000000) Then
      lngLong         = (lngLong Or (&H40000000 \ m_l2Power(iShiftBits - 1)))
  End If

      RShift = lngLong
End Function

Function RotateLeft(lValue, iShiftBits)  
  RotateLeft          = LShift(lValue, iShiftBits) Or RShift(lValue, (32 - iShiftBits))
End Function

Function AddUnsigned(lX, lY)  
  Dim lX4
  Dim lY4
  Dim lX8
  Dim lY8
  Dim lResult

  lX8                 = lX And &H80000000
  lY8                 = lY And &H80000000
  lX4                 = lX And &H40000000
  lY4                 = lY And &H40000000
  lResult             = (lX And &H3FFFFFFF) + (lY And &H3FFFFFFF)

  If lX4 And lY4 Then
      lResult         = lResult Xor &H80000000 Xor lX8 Xor lY8
  ElseIf lX4 Or lY4 Then
      If lResult And &H40000000 Then
          lResult     = lResult Xor &HC0000000 Xor lX8 Xor lY8
      Else
          lResult     = lResult Xor &H40000000 Xor lX8 Xor lY8
      End If
  Else
      lResult         = lResult Xor lX8 Xor lY8
  End If

  AddUnsigned         = lResult
End Function

Function F(x, y, z)  
  F = (x And y) Or ((Not x) And z)
End Function

Function G(x, y, z)
  G = (x And z) Or (y And (Not z))
End Function

Function H(x, y, z)
  H = (x Xor y Xor z)
End Function

Function I(x, y, z)
  I = (y Xor (x Or (Not z)))
End Function

Sub FF(a, b, c, d, x, s, ac)
  a = AddUnsigned(a, AddUnsigned(AddUnsigned(F(b, c, d), x), ac))
  a = RotateLeft(a, s)
  a = AddUnsigned(a, b)
End Sub

Sub GG(a  , b  , c  , d  , x  , s  , ac  )
  a = AddUnsigned(a, AddUnsigned(AddUnsigned(G(b, c, d), CLng(x)), ac))
  a = RotateLeft(a, s)
  a = AddUnsigned(a, b)
End Sub

Sub HH(a  , b  , c  , d  , x  , s  , ac  )
  a = AddUnsigned(a, AddUnsigned(AddUnsigned(H(b, c, d), CLng(x)), ac))
  a = RotateLeft(a, s)
  a = AddUnsigned(a, b)
End Sub

Sub II(a  , b  , c  , d  , x  , s  , ac  )
  a = AddUnsigned(a, AddUnsigned(AddUnsigned(I(b, c, d), CLng(x)), ac))
  a = RotateLeft(a, s)
  a = AddUnsigned(a, b)
End Sub

Sub ConvertToWordArray(sMessage, ByRef lWordArray())
  Dim lMessageLength
  Dim lNumberOfWords
  Dim lBytePosition
  Dim lByteCount
  Dim lWordCount

  Const MODULUS_BITS            = 512
  Const CONGRUENT_BITS          = 448

  lMessageLength              = Len(sMessage)
  lNumberOfWords              = (((lMessageLength + ((MODULUS_BITS - CONGRUENT_BITS) \ BITS_TO_A_BYTE)) \ (MODULUS_BITS \ BITS_TO_A_BYTE)) + 1) * (MODULUS_BITS \ BITS_TO_A_WORD)

  Redim lWordArray(lNumberOfWords - 1)

  lBytePosition               = 0
  lByteCount                  = 0

  Do Until lByteCount >= lMessageLength
      lWordCount                              = lByteCount \ BYTES_TO_A_WORD
      lBytePosition                   = (lByteCount Mod BYTES_TO_A_WORD) * BITS_TO_A_BYTE
      lWordArray(lWordCount)  = lWordArray(lWordCount) Or LShift(Asc(Mid(sMessage, lByteCount + 1, 1)), lBytePosition)
      lByteCount                              = lByteCount + 1
  Loop

  lWordCount                  = lByteCount \ BYTES_TO_A_WORD
  lBytePosition               = (lByteCount Mod BYTES_TO_A_WORD) * BITS_TO_A_BYTE

  lWordArray(lWordCount)      = lWordArray(lWordCount) Or LShift(&H80, lBytePosition)

  lWordArray(lNumberOfWords - 2) = LShift(lMessageLength, 3)
  lWordArray(lNumberOfWords - 1) = RShift(lMessageLength, 29)
End Sub

Function WordToHex(lValue)  
  Dim lByte
  Dim lCount 
      Dim strString

  For lCount = 0 To 3
      lByte = RShift(lValue, lCount * BITS_TO_A_BYTE) And m_lOnBits(BITS_TO_A_BYTE - 1)
      strString = strString & Right("0" & Hex(lByte), 2)
  Next

      WordToHex = strString
End Function

Public Function MD5(sMessage)
  Dim x()
  Dim k
  Dim AA
  Dim BB
  Dim CC
  Dim DD
  Dim a
  Dim b
  Dim c
  Dim d

  Const S11 = 7
  Const S12 = 12
  Const S13 = 17
  Const S14 = 22
  Const S21 = 5
  Const S22 = 9
  Const S23 = 14
  Const S24 = 20
  Const S31 = 4
  Const S32 = 11
  Const S33 = 16
  Const S34 = 23
  Const S41 = 6
  Const S42 = 10
  Const S43 = 15
  Const S44 = 21

  m_lOnBits(0) = 1
  m_lOnBits(1) = 3
  m_lOnBits(2) = 7
  m_lOnBits(3) = 15
  m_lOnBits(4) = 31
  m_lOnBits(5) = 63
  m_lOnBits(6) = 127
  m_lOnBits(7) = 255
  m_lOnBits(8) = 511
  m_lOnBits(9) = 1023
  m_lOnBits(10) = 2047
  m_lOnBits(11) = 4095
  m_lOnBits(12) = 8191
  m_lOnBits(13) = 16383
  m_lOnBits(14) = 32767
  m_lOnBits(15) = 65535
  m_lOnBits(16) = 131071
  m_lOnBits(17) = 262143
  m_lOnBits(18) = 524287
  m_lOnBits(19) = 1048575
  m_lOnBits(20) = 2097151
  m_lOnBits(21) = 4194303
  m_lOnBits(22) = 8388607
  m_lOnBits(23) = 16777215
  m_lOnBits(24) = 33554431
  m_lOnBits(25) = 67108863
  m_lOnBits(26) = 134217727
  m_lOnBits(27) = 268435455
  m_lOnBits(28) = 536870911
  m_lOnBits(29) = 1073741823
  m_lOnBits(30) = 2147483647

  m_l2Power(0) = 1
  m_l2Power(1) = 2
  m_l2Power(2) = 4
  m_l2Power(3) = 8
  m_l2Power(4) = 16
  m_l2Power(5) = 32
  m_l2Power(6) = 64
  m_l2Power(7) = 128
  m_l2Power(8) = 256
  m_l2Power(9) = 512
  m_l2Power(10) = 1024
  m_l2Power(11) = 2048
  m_l2Power(12) = 4096
  m_l2Power(13) = 8192
  m_l2Power(14) = 16384
  m_l2Power(15) = 32768
  m_l2Power(16) = 65536
  m_l2Power(17) = 131072
  m_l2Power(18) = 262144
  m_l2Power(19) = 524288
  m_l2Power(20) = 1048576
  m_l2Power(21) = 2097152
  m_l2Power(22) = 4194304
  m_l2Power(23) = 8388608
  m_l2Power(24) = 16777216
  m_l2Power(25) = 33554432
  m_l2Power(26) = 67108864
  m_l2Power(27) = 134217728
  m_l2Power(28) = 268435456
  m_l2Power(29) = 536870912
  m_l2Power(30) = 1073741824

  ConvertToWordArray sMessage, x

  a = &H67452301
  b = &HEFCDAB89
  c = &H98BADCFE
  d = &H10325476

  For k = 0 To UBound(x) Step 16
      AA = a
      BB = b
      CC = c
      DD = d

      FF a, b, c, d, x(k + 0),        S11, &HD76AA478
      FF d, a, b, c, x(k + 1),        S12, &HE8C7B756
      FF c, d, a, b, x(k + 2),        S13, &H242070DB
      FF b, c, d, a, x(k + 3),        S14, &HC1BDCEEE
      FF a, b, c, d, x(k + 4),        S11, &HF57C0FAF
      FF d, a, b, c, x(k + 5),        S12, &H4787C62A
      FF c, d, a, b, x(k + 6),        S13, &HA8304613
      FF b, c, d, a, x(k + 7),        S14, &HFD469501
      FF a, b, c, d, x(k + 8),        S11, &H698098D8
      FF d, a, b, c, x(k + 9),        S12, &H8B44F7AF
      FF c, d, a, b, x(k + 10),       S13, &HFFFF5BB1
      FF b, c, d, a, x(k + 11),       S14, &H895CD7BE
      FF a, b, c, d, x(k + 12),       S11, &H6B901122
      FF d, a, b, c, x(k + 13),       S12, &HFD987193
      FF c, d, a, b, x(k + 14),       S13, &HA679438E
      FF b, c, d, a, x(k + 15),       S14, &H49B40821

      GG a, b, c, d, x(k + 1),        S21, &HF61E2562
      GG d, a, b, c, x(k + 6),        S22, &HC040B340
      GG c, d, a, b, x(k + 11),       S23, &H265E5A51
      GG b, c, d, a, x(k + 0),        S24, &HE9B6C7AA
      GG a, b, c, d, x(k + 5),        S21, &HD62F105D
      GG d, a, b, c, x(k + 10),       S22, &H2441453
      GG c, d, a, b, x(k + 15),       S23, &HD8A1E681
      GG b, c, d, a, x(k + 4),        S24, &HE7D3FBC8
      GG a, b, c, d, x(k + 9),        S21, &H21E1CDE6
      GG d, a, b, c, x(k + 14),       S22, &HC33707D6
      GG c, d, a, b, x(k + 3),        S23, &HF4D50D87
      GG b, c, d, a, x(k + 8),        S24, &H455A14ED
      GG a, b, c, d, x(k + 13),       S21, &HA9E3E905
      GG d, a, b, c, x(k + 2),        S22, &HFCEFA3F8
      GG c, d, a, b, x(k + 7),        S23, &H676F02D9
      GG b, c, d, a, x(k + 12),       S24, &H8D2A4C8A

      HH a, b, c, d, x(k + 5),        S31, &HFFFA3942
      HH d, a, b, c, x(k + 8),        S32, &H8771F681
      HH c, d, a, b, x(k + 11),       S33, &H6D9D6122
      HH b, c, d, a, x(k + 14),       S34, &HFDE5380C
      HH a, b, c, d, x(k + 1),        S31, &HA4BEEA44
      HH d, a, b, c, x(k + 4),        S32, &H4BDECFA9
      HH c, d, a, b, x(k + 7),        S33, &HF6BB4B60
      HH b, c, d, a, x(k + 10),       S34, &HBEBFBC70
      HH a, b, c, d, x(k + 13),       S31, &H289B7EC6
      HH d, a, b, c, x(k + 0),        S32, &HEAA127FA
      HH c, d, a, b, x(k + 3),        S33, &HD4EF3085
      HH b, c, d, a, x(k + 6),        S34, &H4881D05
      HH a, b, c, d, x(k + 9),        S31, &HD9D4D039
      HH d, a, b, c, x(k + 12),       S32, &HE6DB99E5
      HH c, d, a, b, x(k + 15),       S33, &H1FA27CF8
      HH b, c, d, a, x(k + 2),        S34, &HC4AC5665

      II a, b, c, d, x(k + 0),        S41, &HF4292244
      II d, a, b, c, x(k + 7),        S42, &H432AFF97
      II c, d, a, b, x(k + 14),       S43, &HAB9423A7
      II b, c, d, a, x(k + 5),        S44, &HFC93A039
      II a, b, c, d, x(k + 12),       S41, &H655B59C3
      II d, a, b, c, x(k + 3),        S42, &H8F0CCC92
      II c, d, a, b, x(k + 10),       S43, &HFFEFF47D
      II b, c, d, a, x(k + 1),        S44, &H85845DD1
      II a, b, c, d, x(k + 8),        S41, &H6FA87E4F
      II d, a, b, c, x(k + 15),       S42, &HFE2CE6E0
      II c, d, a, b, x(k + 6),        S43, &HA3014314
      II b, c, d, a, x(k + 13),       S44, &H4E0811A1
      II a, b, c, d, x(k + 4),        S41, &HF7537E82
      II d, a, b, c, x(k + 11),       S42, &HBD3AF235
      II c, d, a, b, x(k + 2),        S43, &H2AD7D2BB
      II b, c, d, a, x(k + 9),        S44, &HEB86D391

      a = AddUnsigned(a, AA)
      b = AddUnsigned(b, BB)
      c = AddUnsigned(c, CC)
      d = AddUnsigned(d, DD)
  Next

  MD5 = LCase(WordToHex(a) & WordToHex(b) & WordToHex(c) & WordToHex(d))
End Function

Sub DoData(Byref strDoData  , strDataType  , strLegend  , strObjectInfo  , dblDataPoint  , strDescription  , strUnit  , _
      strDetailMessage  , strResourceName  )

  Dim strSeparator
      Dim strDynamicLegendXML
      Dim strXMLSchema
      Dim strStreamID
      Dim strErrorMessage
      Dim strRowsOnly
      
      NQTrace "DoData: Enter"

  If ConvertYNtoBool(strDoData) Then
              If Len(strDataType) = 0 Then
                      strSeparator                            = ""
              Else
                      strSeparator                            = " - "
              End If

              strDynamicLegendXML                     = GetDynamicLegendXML(cstrKSName, cstrApplicationName, cstrACType, strResourceName, strObjectInfo, "", "", strDescription, strUnit)
              strXMLSchema                                    = GetSchemaXML(strDetailMessage)
              strRowsOnly                                     = StripSchemaFromXML(strDetailMessage)
              strLegend                                               = strDataType & strSeparator & strLegend
      strStreamID                                             = MD5(strLegend)

              NQTrace "DoData: Value of strDynamicLegendXML: " & strDynamicLegendXML
              NQTrace "DoData: Value of strXMLSchema: " & strXMLSchema
              NQTrace "DoData: Value of strRowsOnly: " & strRowsOnly
              NQext.CreateData strStreamID, strLegend, strDynamicLegendXML, strResourceName, dblDataPoint, strRowsOnly, 0, strXMLSchema,,,, 1
              
              NQext.NQSleep(100)
  End If
      NQTrace "DoData: Exit"
End Sub

Function Replace(strString, strFind, strReplace)
      Dim lngPos
      Dim strNewString

      strNewString                                    = strString
      lngPos                                                  = InStr(1, strNewString, strFind)

      Do While lngPos > 0
              strNewString                            = Mid (strNewString, 1, lngPos - 1) & strReplace & Mid (strNewString, lngPos + Len(strFind))
              lngPos                                          = InStr(lngPos + Len(strReplace), strNewString, strFind)
      Loop

      Replace                                                 = strNewString
End Function


Function PrepareForXML(strInput)

      Dim strNewString
      
      strNewString = Replace(strInput, "&", "&amp;")
      strNewString = Replace(strInput, ">", "&gt;")
      strNewString = Replace(strInput, "<", "&lt;")
      strNewString = Replace(strInput, cstrTic, "&apos;")
      strNewString = Replace(strInput, cstrQuo, "&quot;")
      
      PrepareForXML = strNewString
      
End Function


Function GetRandomString(lngCharacters)  
      Dim strTemp
      Dim I
      Dim lngRandomNumber

      Randomize

      For I = 1 To lngCharacters
              lngRandomNumber = 0
              Do While Not (lngRandomNumber > 64 And lngRandomNumber < 91)
                      lngRandomNumber = CLng(Rnd(1) * 100)
              Loop
              strTemp = strTemp & Chr(lngRandomNumber)
      Next

      GetRandomString = strTemp
End Function



Function CreateAFile(Byref strFileName)
      Dim objFSO
      Dim objFile
      Dim objWSHShell
      Dim objWSHSysEnv
      Dim strTempFileName
      Dim strTempFilePath
      
      NQTrace "CreateAFile: Enter"
      On Error Resume Next

      Set objFSO                                      = CreateObject("Scripting.FileSystemObject")
      Set objWSHShell                         = CreateObject("WScript.Shell")
      Set objWSHSysEnv                        = objWSHShell.Environment("PROCESS")
      
      strTempFilePath                         = objWSHSysEnv("TEMP") & "\"

      ' ENG303190: Use job id along with GetTempName to create unique file per job, replace .tmp extension with .xml
      ' and then prepend the temp path location
      strTempFileName = NQExt.GetJobID() & "_"
      strTempFileName = strTempFileName & objFSO.GetTempName()
      strTempFileName = Replace(strTempFileName, ".tmp", ".xml")
      
      strTempFileName = strTempFilePath & strTempFileName
      Set objFile     = objFSO.CreateTextFile(strTempFileName)
      If Err.Number <> 0 Then
              NQTrace "CreateAFile: CreateTextFile call raised an error.  Error Number: " & CStr(Err.Number) & " . And Error Description: " & Err.Description
      End If

      objFile.Close
      NQTrace "CreateAFile: File Name to Create: " & strTempFileName & ". "
      If Err.Number = 0 Then
              strFileName                             = strTempFileName
              CreateAFile                             = True
      Else
              NQTrace "CreateAFile: objFile.Close() call raised an error. Error Number is : " & CStr(Err.Number) & " . And Error Description: " & Err.Description
              CreateAFile                             = False
      End If

      Set objFile                                     = Nothing
      Set objFSO                                      = Nothing
      Set objWSHShell                         = Nothing
      Set objWSHSysEnv                        = Nothing
      On Error Goto 0
      NQTrace "CreateAFile: Exit"
End Function

Sub AppendFile(strFileName, strMessage)
      Dim objFSO
      Dim objFile
      
      NQTrace "AppendFile: Enter"
      On Error Resume Next
      Set objFSO                                      = CreateObject("Scripting.FileSystemObject")
      Set objFile                                     = objFSO.OpenTextFile(strFileName, clngForAppending, False)
      objFile.Write                           strMessage
      objFile.Close
      NQTrace "AppendFile: String << " & strMessage & " >> appended to the file: " & strFileName
      
      Set objFile                                     = Nothing
      Set objFSO                                      = Nothing
      On Error Goto 0
      NQTrace "AppendFile: Exit"
End Sub

Function StripSchemaFromXML(strDetailMessage)
      Dim strXML
      Dim strLine
      Dim lngPosBeginning
      Dim lngPosEnd
      Dim lngXMLLen
      Dim bMessageInFile
      Dim objFSO
      Dim objFile
      Dim strTmpXML
      
      NQTrace "StripSchemaFromXML: Enter"
      On Error Resume Next

      strTmpXML       = ""
      strXML          = ""
      Set objFSO      = CreateObject("Scripting.FileSystemObject")
      If Err.Number <> 0 Or objFSO Is Nothing Then
              NQTrace "StripSchemaFromXML: Error attempting to create handle to FileSystemObject class"
              bMessageInFile = False
      Else
              If objFSO.FileExists(strDetailMessage) Then
                      If Not Err.Number = 0 Then
                              bMessageInFile = False
                      Else
                              bMessageInFile = True
                      End If
              End If
      End If

      If bMessageInFile Then
              Set objFile                                     = objFSO.OpenTextFile(strDetailMessage, clngForReading, False)
              If Err.Number = 0 Then
                      Do While objFile.AtEndOfStream <> True
                              If Err.Number = 0 Then
                                      strLine = objFile.ReadLine
                  NQTrace "StripSchemaFromXML: Line = " & strLine
                  strTmpXML = AppendString(strTmpXML, strLine, "")
                              Else
                                      Exit Do
                              End If 
                      Loop
                      objFile.Close
                      
                      NQTrace "StripSchemaFromXML: Schema Value from XML considering string text from File -- " & strTmpXML
              Else    'objFile could not be created......
                      NQTrace "StripSchemaFromXML: Warning - File could not be opened assuming string text instead. Error Description = " & Err.Description
                      'Unable to open the detail message file so just return the original file path\name
                      strTmpXML = strDetailMessage
                      NQTrace "StripSchemaFromXML: Schema Value from XML considering string text If Part -- " & strTmpXML
              End If
              Set objFile = Nothing
      Else
              NQTrace "StripSchemaFromXML: Warning - File does not exists, assuming string text instead.  DetailMessage: " & strDetailMessage

              strTmpXML = strDetailMessage
              NQTrace "StripSchemaFromXML: Schema Value from XML considering string text Else Part -- " & strTmpXML
      End If

      If Len(strTmpXML) > 0 Then
              strXML                  = ""
              lngXMLLen               = Len(strTmpXML)
              lngPosBeginning = InStr(strTmpXML,"<R>")
              lngPosEnd               = 1
              Do While lngPosBeginning > 0
                      lngPosEnd = InStr(lngPosBeginning, strTmpXML,"</R>")
                      If lngPosEnd > 0 Then
                              strXML = strXML + Mid(strTmpXML,lngPosBeginning,(lngPosEnd + 4) - lngPosBeginning)
                      End If
                      lngPosBeginning = lngPosEnd + 4
                      If lngPosBeginning > lngXMLLen Then
                              Exit Do
                      End if
                      lngPosBeginning = InStr(lngPosBeginning, strTmpXML, "<R>")
              Loop    'End of Loop << lngPosBeginning > 0 >>
      End If
      StripSchemaFromXML = strXML
      NQTrace "StripSchemaFromXML: Schema Value extracted from detail message -- " & strXML

      On Error Goto 0
      Set objFSO = Nothing
      NQTrace "StripSchemaFromXML: Exit"
End Function

Sub BuildXMLHeader(Byref strDetailMessage, bWriteXMLToFile)
      Dim strTemp
      Dim strFileName
      NQTrace "BuildXMLHeader: Enter"

      strTemp = "<?xml version='1.0'?>" & "<APPMANAGER>" & "<DATADETAIL>"

      If bWriteXMLToFile Then
              If CreateAFile(strFileName) Then
                      strDetailMessage = strFileName
                      AppendFile strDetailMessage, strTemp
                      gbIsDetailMsgInFile = True
                      NQTrace "BuildXMLHeader: CreateFile call is successful.  The FileName is: " & strDetailMessage
              Else
                      strDetailMessage = AppendString(strDetailMessage, strTemp, "")
                      NQTrace "BuildXMLHeader: CreateFile call is Failed.  The appended string is: " & strDetailMessage
              End If
      Else
              strDetailMessage = AppendString(strDetailMessage, strTemp, "")
      End If
      NQTrace "BuildXMLHeader: Exit with value of gbIsDetailMsgInFile: " & CStr(gbIsDetailMsgInFile)
End Sub

Sub CopyArrayToNewDim(Byval aryInput(), Byref aryOutput(), lngFirstDimension, lngSecondDimension)
      Dim I
      Dim J

      ReDim aryOutput(lngFirstDimension, lngSecondDimension)

      For I = 0 To UBound(aryInput, 1)
              For J = 0 To UBound(aryInput, 2)
                      aryOutput(I, J) = aryInput(I, J)
              Next
      Next
End Sub

'Sub AddXMLColumn(Byref arystrColumns(), Byval strColumnName, Byval strColumnAttribute)
'       CopyArrayToNewDim arystrColumns, arystrColumns, UBound(arystrColumns, 1) + 1, 1

'       arystrColumns(UBound(arystrColumns), 0) = strColumnName
'       arystrColumns(UBound(arystrColumns), 1) = strColumnAttribute
'End Sub

Sub AddXMLColumn(Byref arystrColumns(), Byval strColumnName, Byval strColumnAttribute)
      On Error Resume Next
      
      NQTrace "AddXMLColumn: Enter"
      NQTrace "AddXMLColumn: strColumnName: " & strColumnName & ". And strColumnAttribute: " & strColumnAttribute
      'Redim Preserve arystrColumns(UBound(arystrColumns) + 1, 1)
      CopyArrayToNewDim arystrColumns, arystrColumns, UBound(arystrColumns, 1) + 1, 1 
      
      If Not Err.Number = 0 Then
              Redim arystrColumns(1, 1) 
      End If
      On Error Goto 0
      
      arystrColumns(UBound(arystrColumns), 0) = strColumnName
      arystrColumns(UBound(arystrColumns), 1) = strColumnAttribute
      NQTrace "AddXMLColumn: Exit"
End Sub

Function BuildXMLColumnDefinition(arystrColumns())
  Dim strTemp 
  Dim I

      NQTrace "BuildXMLColumnDefinition: Enter"
      strTemp = vbCrLf & "<CDEF>"

      For I = LBound(arystrColumns, 1) To UBound(arystrColumns, 1)
              If Len(arystrColumns(I, 0)) > 0 Then
                  strTemp = strTemp & "<C" & CStr(I) & " NAME='" & arystrColumns(I, 0) & "' TYPE='String'"

                  If UCase(arystrColumns(I, 1)) = "ACNAME" Or UCase(arystrColumns(I, 1)) = "ACVALUE" Then
                              strTemp = strTemp & " " & arystrColumns(I, 1) & "=" & cstrTic & "True" & cstrTic
                  End If

                      strTemp = strTemp & "/>"
              End If
      Next

      NQTrace "BuildXMLColumnDefinition: Passing the column definition: << " & strTemp & " </CDEF> >>"
      BuildXMLColumnDefinition = strTemp & "</CDEF>"
      NQTrace "BuildXMLColumnDefinition: Exit"
End Function

Sub BuildXMLTableDefinition(strTitle, strGUID, strDescription, arystrColumns(), bFreeFormat, strDetailMessage, bWriteXMLToFile)
  Dim strTemp 
  Dim I

      NQTrace "BuildXMLTableDefinition: Enter"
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
              NQTrace "BuildXMLTableDefinition: Appending the string << " & strTemp & " >> to FILE: " & strDetailMessage
      Else
              strDetailMessage = AppendString(strDetailMessage, strTemp, "")
              NQTrace "BuildXMLTableDefinition: Appending the string << " & strTemp & " >> to DETAIL MESSAGE. The generated detail message is: " & strDetailMessage
      End If
      NQTrace "BuildXMLTableDefinition: Exit"
End Sub

Sub ClearRow(Byref arystrRows)
      Dim I

      For I = 0 To arystrRows.UpperBound
              arystrRows.strData(I)                   = vbNullstring
              arystrRows.strStyle(I)                  = vbNullstring
      Next
End Sub

Sub BuildXMLRow(Byref arystrFields(), strDetailMessage, bWriteXMLToFile,  strRowDataType)
  Dim strTemp 
  Dim I
  Dim strValue

      NQTrace "BuildXMLRow: Enter"
      strTemp = "<R>"

      For I = arystrFields.LowerBound To arystrFields.UpperBound
              If Len(arystrFields.strData(I)) > 0 Then
                      strValue        = arystrFields.strData(I)

                      'Need to look for illegal characters and replace them with legal ones
                      strValue        = Replace(strValue, "&", "&amp;")
                  If Len(Trim(strRowDataType)) > 0 Then
                              strRowDataType = " " & Trim(strRowDataType)
                      End If

                      strTemp = strTemp & "<C" & CStr(I) & " STYLE='" & arystrFields.strStyle(I) & "' " & strRowDataType & ">" & strValue & "</C" & CStr(I) & ">"
              End If
      Next

  strTemp = strTemp & "</R>"
      NQTrace "BuildXMLRow: Build Row -- " & strTemp

      If bWriteXMLToFile Then
              AppendFile strDetailMessage, strTemp
      Else
              strDetailMessage = AppendString(strDetailMessage, strTemp, "")
      End If

      ClearRow                        arystrFields
      NQTrace "BuildXMLRow: Exit"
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
              NQTrace "BuildXMLFooter: Detail Message generated: " & strDetailMessage
      End If
End Sub

Sub AddFooterRow(arystrRows, Byref strDetailMessage, Byval strStyle)
      Dim I

      For I = 0 To arystrRows.UpperBound
              arystrRows.strStyle(I)          = strStyle
      Next

      BuildXMLRow                                             arystrRows, strDetailMessage, gbIsDetailMsgInFile, ""
End Sub

Function AppendString(strToAppend, strToString, strDelimiter)  
      'If there is nothing to append, simply don't append anything...
      If Len(strToString) > 0 Then
              'Check to see whether a delimiter is appropriate, which depends on whether the strToAppend already has data in it or not...
              If Len(strToAppend) = 0 Then
                      AppendString = strToString
              Else
                      AppendString = strToAppend & strDelimiter & strToString
              End If
      Else
              AppendString = strToAppend
      End If
End Function

Function DisplayError(Byval lngInputCode)
      Dim strMessage
      Dim strReturnCode
      Dim lngReturnCode
      Dim dwLen
      Dim lngError
      Dim varArgs()
      Dim varFlags()
      
      Redim varArgs(6)
      Redim varFlags(6)

      NQTrace "DisplayError: Enter"

      varArgs(0)              = FORMAT_MESSAGE_FROM_SYSTEM Or FORMAT_MESSAGE_IGNORE_INSERTS Or FORMAT_MESSAGE_MAX_WIDTH_MASK
      varArgs(1)              = 0
      varArgs(2)              = lngInputCode
      varArgs(3)              = LANG_USER_DEFAULT
      varArgs(4)              = Space(256)
      varArgs(5)              = 256
      varArgs(6)              = 0

      varFlags(0)     = ARG_INPUT
      varFlags(1)     = ARG_INPUT
      varFlags(2)     = ARG_INPUT 
      varFlags(3)     = ARG_INPUT
      varFlags(4)     = ARG_OUTPUT
      varFlags(5)     = ARG_INPUT
      varFlags(6)     = ARG_INPUT
      strReturnCode   = Space (256)

      lngReturnCode                                   = gobjWin32.nqGenericAPI("Kernel32", "FormatMessageW", varArgs, varFlags, 0, lngError, dwLen)

      If lngReturnCode = 0 Then
              strMessage                                      = "FormatMessage Error: " & Left(varArgs(4), dwLen -1)
              strReturnCode                           = Left(varArgs(4), dwLen -1)
              NQTrace "DisplayError: strMessage -- " & strMessage
      End If

      strReturnCode                                   = Trim(strReturnCode)
      DisplayError                                    = strReturnCode
      NQTrace "DisplayError: strReturnCode -- " & strReturnCode
      NQTrace "DisplayError: Exit"
End Function

Function ExecuteCommand(strXMLFriendlyCmd, strCommand, Byref strDetailMessage, Byref lngExitCode,  lngExpectedExitCode)  
      Dim strTitle
      Dim strDescription
      Dim arystrColumns()
      Dim arystrRows
      Dim lngTimeout
      Dim lngReturn
      Dim exitCode
      
      Set arystrRows = New typeXMLRowData

      NQTrace "ExecuteCommand: Enter"
      NQTrace "ExecuteCommand: DOS command to execute: " & strCommand
      
      AddXMLColumn                                            arystrColumns, "Command String", gstrNQCommon.ACName
      AddXMLColumn                                            arystrColumns, "Exit Code", gstrNQCommon.ACValue
      AddXMLColumn                                            arystrColumns, "Explanation", ""
      strTitle                                                        = "Result of executing external process"
      strDescription                                          = strXMLFriendlyCmd
      BuildXMLHeader                                          strDetailMessage, True
      BuildXMLTableDefinition                         strTitle, cstrGUID, strDescription, arystrColumns, False, strDetailMessage, gbIsDetailMsgInFile
      lngTimeout                                                      = CLng(PRM_WaitTime) * 1000

      lngReturn = gobjWin32.nqCreateProcess("", strCommand, 0, "", lngTimeout, exitCode)
      lngExitCode = CLng(exitCode)
      NQTrace "ExecuteCommand: DOS command is executed. The Return code is: '" & CStr(lngReturn) & "' and the Exit code is: '" & CStr(lngExitCode) & "'"
      
      If lngTimeOut = 0 Then
              ' Ignoring exit code
              ExecuteCommand = True
              arystrRows.strData(2)                   = " "
      Else
              ' Need to look at return/exit codes
              If lngReturn  = 0 Then
                      If Not lngExitCode = CLng(lngExpectedExitCode) Then
                              ExecuteCommand                  = False
                              arystrRows.strData(2)   = "The process executed but returned an unexpected exit code"
                      Else
                              ExecuteCommand                  = True
                              arystrRows.strData(2)   = " "
                      End If
              Else
                      If Not lngExitCode = CLng(lngExpectedExitCode) Then
                              arystrRows.strStyle(1)  = ""
                      End If
                      
                      arystrRows.strData(2)           = DisplayError(lngReturn)
                      ExecuteCommand                          = False
              End If
      End If

      arystrRows.strData(0)                           = strXMLFriendlyCmd
      arystrRows.strData(1)                           = CStr(lngExitCode)
      BuildXMLRow                                                     arystrRows, strDetailMessage, gbIsDetailMsgInFile, gstrNQCommon.DataTypeRaw

      arystrRows.strData(0)                           = "Normal Exit Code"
      arystrRows.strData(1)                           = CStr(PRM_NormalExitCode)
      AddFooterRow                                            arystrRows, strDetailMessage, ""

      CloseXMLTable                                           strDetailMessage, gbIsDetailMsgInFile
      BuildXMLFooter                                          strDetailMessage, gbIsDetailMsgInFile
      NQTrace "ExecuteCommand: Exit"
End Function

Function InitializeOnce(strShortMessage, strDetailMessage)  
      'Only things that need one value assignment/initialization should be processed here.
      'Only elements that cannot generate run-time errors should also be processed here.
      'Examples include setting up Resource Objects for treeview icon notification of events.

      NQTrace "InitializeOnce: Enter"
      On Error Resume Next

      gstrNQCommon.DataTypeRaw                = "DataType = 'RawData'"
      gstrNQCommon.ACName                             = "ACType = 'ACName'"
      gstrNQCommon.ACValue                    = "ACType = 'ACValue'"

      strShortMessage                                 = "Failed to create Win32 Managed Object"
      strDetailMessage                                = "Unable to create a connection to the Win32 Managed Object." & ebCrLf & _
                                                                        "Ensure that the Managed Object is installed and registered."
      Set gobjWin32                                   = CreateObject("NetIQAgent.NQWINExt")

      If Not Err.Number = 0 Then
              NQTrace "InitializeOnce: Failed to create NetIQAgent.NQWINExt object."
              strDetailMessage                        = strDetailMessage & ebCrLf & "Error Description: " & Err.Description
              InitializeOnce                          = False
              Exit Function
      End If
      
  'ENG209718 - NTAdmin_RunDos doesn't escape the special XML characters
  ' Create the Scripting.FileSystemObject object.
  Set gobjFs = CreateObject("Scripting.FileSystemObject")
      If Not Err.Number = 0 Then
              NQTrace "InitializeOnce: Failed to create FileSystemObject object."
              strDetailMessage                        = strDetailMessage & ebCrLf & "Error Description: " & Err.Description
              InitializeOnce                          = False
              Exit Function
      End If


      If ConvertYNToBool(PRM_DataExitCode) Then
              gbDeleteFileAfterEvent          = False
      Else
              gbDeleteFileAfterEvent          = True
      End If

      On Error Goto 0

      If Not Err.Number = 0 Then
              strDetailMessage                        = strDetailMessage & ebCrLf & "Error Description: " & Err.Description
              InitializeOnce                          = False
              Exit Function
      End If

      strShortMessage                                 = ""
      strDetailMessage                                = ""
      InitializeOnce                                  = True
      NQTrace "InitializeOnce: Exit"
End Function

Function Initialize()  
      Dim strShortMessage
      Dim strDetailMessage

      NQTrace "Initialize: Enter"
      On Error Resume Next

      gbIsDetailMsgInFile                             = False
      'We need to perform one-time initialization if this is the first iteration of this job OR if the one-time initialization failed on the last iteration.
      If NQext.IterationCount() = 1 Or gbInitializeFail Then
              If Not InitializeOnce(strShortMessage, strDetailMessage) Then
                      Initialize                              = False
                      gbInitializeFail                = True
                      DoEvent "y", "Job Failure", strShortMessage, strDetailMessage, PRM_SeverityFail, AKPID, "", 0
                      Exit Function
              End If
              NQTrace "Initialize: InitializeOnce call is successful...."
              strDetailMessage                        = ""
      End If

      'Now that we have successfully completed all the one-time initialization, let's proceed with the remaining initialization...
      '...
      If Not NQExt.IsActionAllow(2, 0, strDetailMessage) Then
              strShortMessage                         = "AppManager agent not allowed to execute external commands"
              Initialize                                      = False
              gbInitializeFail                        = True
              DoEvent "y", "Job Failure", strShortMessage, strDetailMessage, PRM_SeverityFail, AKPID, "", 0
              Exit Function
      End If
      NQTrace "IsActionAllow: IsActionAllow call is successful...."

      On Error Goto 0
      gbInitializeFail                                = False
      Initialize                                              = True
      NQTrace "Initialize: Exit"
End Function


'
' Function FileExists(ByVal path  )  
' Created:
'   ENG242560 - NTAdmin_RunDos KS won't execute DOS commands
'
' Rational:
'   For FileSystemObject.FileExists, current MSDN indicates that
'   trailing \ may cause exception. Without trailing \, use
'   FileSystemObject.FileExists.
' 
Function FileExists(Byval path)  
  If StrComp("\", Right(path,1)) = 0 Then
      FileExists = False
  Else
      FileExists = gobjFs.FileExists(path)
  End If
End Function

'ENG209718 - NTAdmin_RunDos doesn't escape the special XML characters
Function ShortPath(strLongPath)  
      NQTrace "ShortPath: Enter"
      NQTrace "ShortPath: Long Path passed to the function: " & strLongPath
      If Not strLongPath = "" Then
              On Error Resume Next
              Dim objFile
              '210658 - Check if the file exists, else it must be a command
              If Not gobjFs.FileExists(strLongPath) Then   
                      NQTrace "ShortPath: File does not exists, hence creating a new file"
                      Set objFile = gobjFs.OpenTextFile (strLongPath, clngForAppending, True)  
                      objFile.Close
                      Set objFile = Nothing 
              End If
              
              If gobjFs Is Nothing Then
                      NQTrace "ShortPath: gobjFs object is not available"
              End If
              ' Open the file. ShortPath
              Set objFile = gobjFs.GetFile(strLongPath)
              If  Err.Number = 0 And Not (objFile Is Nothing) Then
                      ' Retrieve and return the short path.
                      ShortPath = objFile.ShortPath
              Else
                      ShortPath = ""
              End If
              On Error Goto 0
      Else
              ShortPath = ""
      End If
      ' Destroy the file system objects.
      Set objFile = Nothing
      NQTrace "ShortPath: Exit"
End Function

Sub Main()
      Dim strCommand
      Dim strDetailMessage
      Dim bool
      Dim lngExitCode
      Dim strErrorMessage
      Dim strXMLFriendlyCmd

      NQTrace "Main: Enter"
      'We need to re-initialize the script on each iteration of the job.
      If Initialize() Then
              'Here is where the logic of the KS is located.
              'This section should only contain a basic outline of what the KS does.
              'The actual "work" should be done in Subs and/or Functions.
              '...
              'ENG209718 - NTAdmin_RunDos doesn't escape the special XML characters
              'ENG242560 - NTAdmin_RunDos KS won't execute DOS commands
              'If the string's a filename, use the shortened filename; if it's not, hope it's a command.
              If FileExists(PRM_Command) Then
                      strCommand = "cmd /c " & ShortPath(PRM_Command)
              Else
                      strCommand = "cmd /c " & PRM_Command
              End If
              
              'ENG209718 - NTAdmin_RunDos doesn't escape the special XML characters
              If Not PRM_FileOutput = "" Then
                      If ConvertYNToBool(PRM_AppendOutputFile) Then
                              strCommand                              = AppendString(strCommand, ShortPath(PRM_FileOutput), " >> ")
                      Else
                              strCommand                              = AppendString(strCommand, ShortPath(PRM_FileOutput), " > ")
                      End If
              End If
              
              'ENG209718 - NTAdmin_RunDos doesn't escape the special XML characters
              If Not PRM_FileErrorOutput = "" Then
                      If ConvertYNToBool(PRM_AppendOutputFile) Then
                              strCommand = AppendString(strCommand, ShortPath(PRM_FileErrorOutput), " 2>> ")
                      Else
                              strCommand = AppendString(strCommand, ShortPath(PRM_FileErrorOutput), " 2> ")
                      End If
              End If
              
              NQTrace "Main: strCommand value is: " & strCommand & " . And strDetailMessage value is: " & strDetailMessage
              strXMLFriendlyCmd = PrepareForXML(Trim(PRM_Command))
              
              bool = ExecuteCommand(strXMLFriendlyCmd, strCommand, strDetailMessage, lngExitCode, PRM_NormalExitCode)
              NQTrace "Main: ExecuteCommand results ==> bool = " & CStr(bool) & " and lngExitCode = " & CStr(lngExitCode)


              DoEvent ConvertBoolToString(bool, PRM_EventNormalExitCode, PRM_EventCommandFailed), cstrKSType, cstrQuo & Trim(PRM_Command) & cstrQuo & " " & ConvertBoolToString(bool, "Succeeded", "Failed"), strDetailMessage, _
                              ConvertBoolToLong(bool, PRM_SeverityNormalExitCode, PRM_SeverityCommandFailed), AKPID, "", gbDeleteFileAfterEvent

              DoData  PRM_DataExitCode, cstrKSType, strXMLFriendlyCmd & cstrUnitNumber, cstrNTMachineFolder & NT_MachineFolder, CDbl(lngExitCode), _
                              cstrDataLegend, cstrUnitNumber, strDetailMessage, cstrNTMachineFolder & NT_MachineFolder

              If True = gbIsDetailMsgInFile Then
                      If Not DeleteFile(strDetailMessage, strErrorMessage) Then
                              NQTrace "Main: WARNING - The temporary file " & cstrQuo & strDetailMessage & cstrQuo & " could not be deleted.  The error message returned is " & strErrorMessage & "."
                      End If
              End If
      End If
      NQTrace "Main: Exit"
End Sub
]]>
</Script>
</ScriptDef>

