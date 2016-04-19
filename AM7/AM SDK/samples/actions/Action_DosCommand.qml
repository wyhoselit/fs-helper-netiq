<PROLOGUE>
<![CDATA[

]]>
</PROLOGUE>


<KSID>
  <Type>Action</Type>
  <Name>Action_DosCommand</Name>
  <Desc>Run a non-interactive DOS command.</Desc>
  <Version>
    <AppManID>6.0</AppManID>
    <KSVerID>1.0</KSVerID>
  </Version>
  <NeedPWD>0</NeedPWD>
  <AdminOnly>1</AdminOnly>
</KSID>

<ObjType v3style="1" fullpath="0" dropfolderlist="0">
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
  <Desc>Run a non-interactive DOS command (no user input is allowed). You can include arguments in the command string. Use this script to run a batch command for virus scanning, disk backup, or logging an entry in a trouble ticket system.</Desc>
  <Param name="FDR_EventNotification">
    <Desc>Event Notification</Desc>
    <ReqInput>0</ReqInput>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_SeverityWarning">
    <Desc>Severity - Action warning</Desc>
    <Delim></Delim>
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
    <OldParameter></OldParameter>
  </Param>
  <Param name="PRM_SeverityFail">
    <Desc>Severity - Action failure</Desc>
    <Delim></Delim>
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
    <OldParameter></OldParameter>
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
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FDR_SeverityConfiguration</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="PRM_SeverityMaximum">
    <Desc>Maximum event severity for Action</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>40</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FDR_SeverityConfiguration</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="FDR_Action">
    <Desc>Action</Desc>
    <Delim></Delim>
    <Range></Range>
    <Unit></Unit>
    <Value></Value>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent></Parent>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_DOSCommand">
    <Desc>Non-interactive DOS command</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>256</Size>
    <Range></Range>
    <Unit></Unit>
    <Value>del \temp\yunk.txt</Value>
    <ReqInput>1</ReqInput>
    <I_Type></I_Type>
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
    <I_Type>I_SPIN</I_Type>
    <Parent>FDR_Action</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="PRM_TestOnly">
    <Desc>Test command line syntax?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>ynYN</Range>
    <Value>n</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_Action</Parent>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="PRM_SeverityTest">
    <Desc>Severity - Test command</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>35</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>PRM_TestOnly</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
</Parameter>

<ScriptDef>
  <Script language="BasicScript">
<![CDATA['### Copyright (c) 1995 - 2004 NetIQ Corp. All rights reserved.
'###
'### Filename:  Action_DosCommand.qml
'### Branch:    main
'### $Revision: #1 $
'###

Const clngInfinite						As Long		= &HFFFFFFFF&
Const clngTwoMinutes					As Long		= 120000
Const cstrMIN_MC_VERSION				As String	= "4.5"
Const clngErrorCodeSuccess				As Long		= 0
Const cstrTic							As String	= "'"
Const cstrQuo							As String	= """"


Type typeXMLRowData
	strStyle							As String
	strData								As String
End Type


Dim gobjWin32							As Object
Dim gbAgentVersionMeetsMinimum			As Boolean
Dim gstrMachineName						As String
Dim gbIsMCAction						As Boolean


Function ConvertYNtoBool(strYN As String) As Boolean
    Select Case LCase(strYN)
        Case "y"
            ConvertYNtoBool = True
        Case Else
            ConvertYNtoBool = False
    End Select
End Function


Sub DoEvent(Byref strDoEvent As String, strShortMessage As String, strDetailMessage As String, intSev As Integer, strAction As String, Byval strResourceName As String)
	If ConvertYNtoBool(strDoEvent) Then
		CreateEvent intSev, strShortMessage, strAction, strResourceName, 0.0, strDetailMessage, "", 0, 0, 1
	End If
End Sub


Function GetRandomString(lngCharacters As Long) As String
	Dim strTemp	As String
	Dim I		As Long

	Randomize

	For I = 1 To lngCharacters
		strTemp = strTemp & Chr$(Random(65, 90))
	Next I

	GetRandomString = strTemp
End Function


Function AppendString(strToAppend As String, strToString As String, strDelimiter As String) As String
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


Function Replace(strString As String, strFind As String, strReplace As String) As String
	Dim lngPos						As Long
	Dim strNewString				As String

	strNewString					= strString
	lngPos							= InStr(1, strNewString, strFind)

	Do While lngPos > 0
		strNewString				= Mid$(strNewString, 1, lngPos - 1) & strReplace & Mid$(strNewString, lngPos + Len(strFind))
		lngPos						= InStr(lngPos + Len(strReplace), strNewString, strFind)
	Loop

	Replace							= strNewString
End Function


Function StripXML(strXML As String) As String
	Dim arySplit()									As String
	Dim aryColumns()								As String
	Dim C											As Long
	Dim I											As Long
	Dim J											As Long
	Dim strOutput									As String
	Dim lngColumns									As Long
	Dim strSpacer									As String
	Dim strTitle									As String
	Dim strExtendedName								As String

	lngColumns										= 0
	strSpacer										= ebCrLf & ebCrLf

	If Len(strXML) = 0 Then
		StripXML									= strXML
	Else
		Split										arySplit, strXML, "<"

		If Len(arySplit(0)) > 0 Then
			J										= 1
		Else
			J										= 0
		End If

		For I = J To UBound(arySplit)
			arySplit(I)								= Replace(arySplit(I), ebCr, "")
			arySplit(I)								= Replace(arySplit(I), ebLf, "")
			arySplit(I)								= Replace(arySplit(I), ebFormFeed, "")

			If Len(arySplit(I)) > 0 Then
				If InStr(LCase(arySplit(I)), "table name") > 0 Then
					lngPos							= InStr(LCase(arySplit(I)), "description")

					If lngPos > 0 Then
						strTitle					= Mid$(arySplit(I), lngPos + 12)
						strTitle					= Trim(Item$(strTitle, 2,, cstrTic))
						arySplit(I)					= ""
					End If
				Else
					If InStr(LCase(arySplit(I)), " name") > 0 Then
						ReDim Preserve				aryColumns(lngColumns)		As String
						aryColumns(lngColumns)		= Item$(arySplit(I), 2,, "'")
						arySplit(I)					= ""
						lngColumns					= lngColumns + 1
					Else
						If arySplit(I) ="R>" Then
							C						= 0
						End If

						If InStr(LCase(arySplit(I)), "extendedname") > 0 Then
							If Not InStr(LCase(arySplit(I)), "/extendedname") > 0 Then
								strExtendedName		= Trim(Item$(arySplit(I), 2,, ">"))
								arySplit(I)			= ""
							Else
								arySplit(I)			= ""
							End If
						Else
							If InStr(arySplit(I), ">") Then
								arySplit(I)			= Trim(Mid$(arySplit(I), InStr(arySplit(I), ">") + 1))

								If Len(arySplit(I)) > 0 Then
									If C = 0 Then
										arySplit(I)	= strSpacer & aryColumns(C) & ": " & arySplit(I)
									Else
										arySplit(I)	= aryColumns(C) & ": " & arySplit(I)
									End If

									C				= C + 1
								End If
							Else
								arySplit(I)			= "<" & arySplit(I)
							End If

							If Len(arySplit(I)) > 0 Then
								arySplit(I)			= TrimCharacter(arySplit(I), ebCr)
								arySplit(I)			= TrimCharacter(arySplit(I), ebLf)
								arySplit(I)			= Trim(arySplit(I))
							End If
						End If
					End If
				End If
			End If
		Next I

		Join										arySplit, strOutput, ebLf
		strOutput									= strExtendedName & ": " & strTitle & ebCrLf & "===========================================================" & strOutput
		strOutput									= Trim(strOutput)
		StripXML									= strOutput
	End If
End Function


Function PreProcessForXML(strMessage As String) As String
	Dim strNewMessage	As String
	Dim lngRetCode		As Long

	If gbAgentVersionMeetsMinimum Then
	    lngRetCode = EventXMLToPlainText(strMessage, strNewMessage)

	    Select Case lngRetCode
			Case 0
				PreProcessForXML = Replace(strNewMessage, ebCr, ebLf)
			Case -1 'Malformed XML Doc
				DoEvent "y", "Action Failure: Converting XML to plain text failed.", "The XML is a malformed XML document.", PRM_SeverityFail, "AKP_NULL", ""
				PreProcessForXML = strMessage
			Case -2 'Not event XML Doc
				PreProcessForXML = strMessage
			Case -3 ' Miscellaneous
				DoEvent "y", "Action Failure: Converting XML to plain text failed.", "XML translation failed with unknown reason.", PRM_SeverityFail, "AKP_NULL", ""
				PreProcessForXML = strMessage
			Case Else
				PreProcessForXML = strMessage
	    End Select
	Else
	    PreProcessForXML = StripXML(strMessage)
	End If
End Function


Sub Split(ByRef arystrArray() As String, strString As String, strDelimiter As String)
	Dim I					As Long

	ReDim arystrArray(ItemCount(strString, strDelimiter)) As String

	For I = 1 To ItemCount(strString, strDelimiter)
		arystrArray(I - 1) = Item$(strString, I,, strDelimiter)
	Next I
End Sub


Sub Join(Byref arystrArray() As String, Byref strString As String, strDelimiter As String)
	Dim I					As Long

	For I = 1 To UBound(arystrArray)
		strString = AppendString(strString, arystrArray(I - 1), strDelimiter)
	Next I
End Sub


Function TrimCharacter(strTrimString As String, strStringToTrim As String) As String
	Dim lngStringLength				As Long

	If Len(strTrimString) >= 2 Then
		lngStringLength = Len(strTrimString)
	Else
		lngStringLength = 2
	End If

	'Remove any leading characters
	Do While Mid$(strTrimString, 1, 1) = strStringToTrim
		strTrimString = Mid$(strTrimString, 2, lngStringLength - 1)
		lngStringLength = lngStringLength -1
	Loop

	'Remove any trailing characters
	Do While Mid$(strTrimString, lngStringLength - 1, 1) = strStringToTrim
		strTrimString = Mid$(strTrimString, 1, lngStringLength - 1)
		lngStringLength = lngStringLength -1
	Loop

	TrimCharacter = strTrimString
End Function


Function ReturnLowestNumber(lngNumber1 As Long, lngNumber2 As Long) As Long
	If lngNumber1 < lngNumber2 Then
		ReturnLowestNumber = lngNumber1
	Else
		ReturnLowestNumber = lngNumber2
	End If
End Function


Sub GetWordNumberFromInsertionString(strString As String, Byref lngFirstWord As Long, Byref lngLastWord As Long)
	Dim lngPos			As Long
	Dim lngPos2			As Long
	Dim strNumeric		As String
	Dim strFirstNumber	As String
	Dim strLastNumber	As String

	lngPos			= InStr(1, strString, "[")
	lngFirstWord	= 0
	lngLastWord		= 0

	If lngPos > 0 Then
		lngPos2			= InStr(lngPos, strString, "]") - 1
		strNumeric		= Mid(strString, lngPos + 1, lngPos2 - lngPos)

		If InStr(1, strNumeric, "*") > 0 Then
			If Mid(strNumeric, 1, 1) = "*" Then
				lngFirstWord	= 1
				lngLastWord		= Mid(strNumeric, 2, Len(strNumeric) - 1)
			Elseif Mid(strNumeric, Len(strNumeric), 1) = "*" Then
				lngFirstWord	= Mid(strNumeric, 1, Len(strNumeric) - 1)
				lngLastWord		= 0
			End If
		Else
			If InStr(1, strNumeric, "-") > 0 Then
				strFirstNumber	= Item$(strNumeric, 1,, "-")
				strLastNumber	= Item$(strNumeric, 2,, "-")
			Else
				strFirstNumber	= strNumeric
				strLastNumber	= strNumeric
			End If

			If IsNumeric(strFirstNumber) Then
				lngFirstWord	= CLng(strFirstNumber)
			End If

			If IsNumeric(strLastNumber) Then
				lngLastWord		= CLng(strLastNumber)
			End If
		End If
	End If
End Sub


Function ProperlyFormattedInsertionString(strString As String, Byref strInsertionString As String, Byref strLeader As String, Byref strTrailer As String) As Boolean
	Dim lngDollar1		As Long
	Dim lngDollar2		As Long
	Dim lngSubString1	As Long
	Dim lngSubString2	As Long

	lngDollar1 = InStr(1, strString, "$")

	If lngDollar1 > 0 Then
		lngDollar2 = InStr(lngDollar1 + 1, strString, "$")

		If lngDollar2 > lngDollar1 Then
			strInsertionString = Mid$(strString, lngDollar1 + 1, lngDollar2 - lngDollar1 - 1)
			ProperlyFormattedInsertionString = True

			If lngDollar1 > 1 Then
				strLeader = Mid$(strString, 1, lngDollar1 - 1)
			End If

			If lngDollar2 < Len(strString) Then
				strTrailer = Mid$(strString, lngDollar2 + 1, Len(strString))

				lngSubString1 = InStr(1, strTrailer, "[")
				If lngSubString1 > 0 Then
					lngSubString2 = InStr(lngSubString1 + 1, strTrailer, "]")

					If lngSubString2 > lngSubString1 Then
						strTrailer = Mid$(strString, lngDollar2 + lngSubString2 + 1, Len(strString))
					End If
				End If
			End If
		End If
	Else
		ProperlyFormattedInsertionString = False
	End If
End Function


Function MakeSubstitutions(strInsertionString As String, Byref strToSubstitute As String, arystrSubstituteWith() As String) As String
	Dim lngInsertFirstWord	As Long
	Dim lngInsertLastWord	As Long
	Dim strStringToInsert	As string
	Dim I					As Long
	Dim strTemp				As String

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
End Function


Function ProcessShortMessage(strFilter As String, arySubstitutes() As typeXMLRowData) As String
	Dim arystrDetailMsg()	As String
	Dim arystrShortMsg()	As String
	Dim arystrFilter()		As String
	Dim strInsertionString	As String
	Dim I					As Long
	Dim strTemp				As String
	Dim strLeader			As String
	Dim strTrailer			As String

	Split arystrDetailMsg,	arySubstitutes(7).strData,	" "
	Split arystrShortMsg,	arySubstitutes(8).strData,	" "
	Split arystrFilter,		strFilter,					" "

	For I = 0 To UBound(arystrFilter)
		strLeader	= ""
		strTrailer	= ""

		If ProperlyFormattedInsertionString(arystrFilter(I), strInsertionString, strLeader, strTrailer) Then
			Select Case strInsertionString
				Case "Time"
					arystrFilter(I) = strLeader & arySubstitutes(0).strData & strTrailer
				Case "JobID"
					arystrFilter(I) = strLeader & arySubstitutes(1).strData & strTrailer
				Case "MachineName"
					arystrFilter(I) = strLeader & arySubstitutes(2).strData & strTrailer
				Case "Severity"
					arystrFilter(I) = strLeader & arySubstitutes(3).strData & strTrailer
				Case "KSName"
					arystrFilter(I) = strLeader & arySubstitutes(4).strData & strTrailer
				Case "ObjectName"
					arystrFilter(I) = strLeader & arySubstitutes(5).strData & strTrailer
				Case "EventID"
					arystrFilter(I) = strLeader & arySubstitutes(6).strData & strTrailer
				Case "DetailMsg"
					arystrFilter(I) = strLeader & MakeSubstitutions(arystrFilter(I), arySubstitutes(7).strData, arystrDetailMsg) & strTrailer
				Case "ShortMsg"
					arystrFilter(I) = strLeader & MakeSubstitutions(arystrFilter(I), arySubstitutes(8).strData, arystrShortMsg) & strTrailer
			End Select
		End If
	Next

	For I = 0 To UBound(arystrFilter)
		strTemp = AppendString(strTemp, arystrFilter(I), " ")
	Next I

	ProcessShortMessage = strTemp
End Function


Sub AppendFile(strFileName As String, strMessage As String)
	Dim lngFileNum As Long

	On Error Resume Next

	lngFileNum = FreeFile

	Open strFileName For Append Access Read Write Lock Write As #lngFileNum
	Print #lngFileNum, strMessage
	Close #lngFileNum
End Sub


Function FormatCommand(strCommand As String, Byref rdDataInColumn() As typeXMLRowData) As String
	FormatCommand = ProcessShortMessage(strCommand, rdDataInColumn)
End Function


Function RunCommand(strCommandString As String, Byref strErrorMessage As String) As Boolean
	Dim strCommand					As String
	Dim lngReturn					As Long
	Dim exitCode 				    As Variant

	strCommand						= "cmd /c " & strCommandString
	lngReturn						= gobjWin32.nqCreateProcess("", strCommand, 0, "", clngTwoMinutes, exitCode)
	lngExitCode						= CLng(exitCode)

	If lngReturn  = 0 Then
		If Not lngExitCode = CLng(clngErrorCodeSuccess) Then
			strErrorMessage			= "Command Failed: An unexpected exit code of " & CStr(lngExitCode) & " was returned"
			RunCommand				= False
		Else
			RunCommand				= True
		End If
	Else
		RunCommand					= False
	End If
End Function


Function Initialize(Byref strInitializeMessage As String) As Boolean
	Dim strAgentVersion				As String
	Dim bInitializeFailed			As Boolean
	Dim strErrorMessage				As String

	On Error Resume Next

	bInitializeFailed				= False
	Set gobjWin32					= CreateObject("NetIQAgent.NQWINExt")

	If Not Err.Number = 0 Then
		DoEvent "y", "Action Failure: Failed to create Win32 Managed Object", "Unable to create a connection to the Win32 Managed Object." & ebCrLf & _
				"Ensure that the Managed Object is installed and registered.", PRM_SeverityFail, "AKP_NULL", ""
		strInitializeMessage		= "Action completed with errors"
		bInitializeFailed			= False
		Err.Clear
	End If

	If Not IsActionAllow(2, 0, strErrorMessage) Then
		DoEvent "y", "Action Failure: Action is not allowed", strErrorMessage, PRM_SeverityFail, "AKP_NULL", ""
		strInitializeMessage		= "Action completed with errors"
		bInitializeFailed			= True
	End If

	If Len(PRM_DOSCommand) = 0 Then
		DoEvent "y", "Action Failure: No command to execute was specified", "You must specify a valid command to execute.", PRM_SeverityFail, "AKP_NULL", ""
		strInitializeMessage		= "Action completed with errors"
		bInitializeFailed			= True
	End If

	MCVersion						"netiqmc.exe", strAgentVersion
	gbAgentVersionMeetsMinimum		= CBool(strAgentVersion >= cstrMIN_MC_VERSION)
	gstrMachineName					= GetMachName()

	If IsMCAction() And (UCase(MachineName) = UCase(gstrMachineName)) Then
		gbIsMCAction				= True
	End If

	If Not (Severity >= PRM_SeverityMinimum And Severity <= PRM_SeverityMaximum) Then
		strInitializeMessage		= "Action will not execute due to event severity restriction"
		bInitializeFailed			= True
	End If

	If bInitializeFailed Or Not Err.Number = 0 Then
		If Not Err.Number = 0 Then
			strInitializeMessage	= Err.Description
		End If

		Initialize					= False
	Else
		Initialize					= True
	End If

	On Error Goto 0
End Function


Sub Main()
	Dim rdDataInColumn(8)				As typeXMLRowData
	Dim strInitializeMessage			As String
	Dim strErrorMessage					As String
	Dim strCommand						As String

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

	If Initialize(strInitializeMessage) Then
		rdDataInColumn(0).strData		= Format$(Now(), "General Date")
		rdDataInColumn(1).strData		= JobID
		rdDataInColumn(2).strData		= UCase(MachineName)
		rdDataInColumn(3).strData		= CStr(Severity)
		rdDataInColumn(4).strData		= KPName
		rdDataInColumn(5).strData		= Item$(ObjList, 2, ItemCount(ObjList, ":") - 1, ":")

		If Not gbIsMCAction Then
			rdDataInColumn(6).strData	= EventID
		End If

		rdDataInColumn(7).strData		= Replace(Replace(Replace(PreProcessForXML(AgentMsg), cstrQuo, cstrTic), ebLf, ebFormFeed), ebCr, "")
		rdDataInColumn(8).strData		= EventMsg
		strCommand						= FormatCommand(PRM_DOSCommand, rdDataInColumn)
		strCommand						= Replace(strCommand, ebCrLf, " ")
		strCommand						= Replace(strCommand, ebCr, " ")
		strCommand						= Replace(strCommand, ebLf, " ")
		strCommand						= Replace(strCommand, ebFormFeed, " ")

		If ConvertYNToBool(PRM_TestOnly) Then
			DoEvent "y", "Action Results: Command test is successful (see detail message)", "Command:" & ebCrLf & _
					strCommand, PRM_SeverityTest, "AKP_NULL", ""
			DoEvent "y", "Action completed", "", 40, "AKP_COMPLETE", ""
		Else
			If RunCommand(strCommand, strErrorMessage) Then
				DoEvent "y", cstrQuo & strCommand & cstrQuo & " completed successfully", "", 40, "AKP_COMPLETE", ""
			Else
				DoEvent "y", "Action Failure: Failed to execute command", "Command:" & ebCrLf & _
						strCommand & ebCrLf & ebCrLf & _
						"Error Message:" & ebCrLf & _
						strErrorMessage, PRM_SeverityFail, "AKP_NULL", ""
				DoEvent "y", "Action completed with errors", "", 40, "AKP_COMPLETE", ""
			End If
		End If
	Else
		DoEvent "y", strInitializeMessage, "", 40, "AKP_COMPLETE", ""
	End If

	Set gobjWin32						= Nothing
End Sub
]]>
</Script>
</ScriptDef>
