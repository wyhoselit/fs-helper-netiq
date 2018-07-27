<PROLOGUE>
<![CDATA[

]]>
</PROLOGUE>


<KSID>
  <Type>Regular</Type>
  <Name>NT_LogicalDiskSpace</Name>
  <Desc>Monitors the logical disk space usage.</Desc>
  <Version>
    <AppManID>6.0</AppManID>
    <KSVerID>1.0</KSVerID>
  </Version>
  <NeedPWD>0</NeedPWD>
  <AdminOnly>0</AdminOnly>
  <UnixOnly>0</UnixOnly>
  <DataSrcID>0</DataSrcID>
  <Platform>-1</Platform>
</KSID>

<ObjType fullpath="0" dropfolderlist="0" styleversion="3">
  <Type name="NT_LogicalDiskFolder"></Type>
  <Type name="NT_LogicalDiskObj"></Type>
</ObjType>

<Schedule>
  <Default type="interval" runmode="sched">
    <Interval>
      <Hour>24</Hour>
      <Minute>0</Minute>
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
  <Desc>Monitors the logical disk space usage. This Knowledge Script checks the percentage of disk space used and the free space in megabytes. This Knowledge Script raises an event if either the usage percentage or free space crosses the threshold you specify. Click Help for more information.</Desc>
  <Param name="FDR_EventNotification">
    <Desc>Event Notification</Desc>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_EventFreeMb">
    <Desc>Create event if available space in MB is below threshold?</Desc>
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
  <Param name="PRM_SeverityFreeMb">
    <Desc>Severity - Below threshold (MB)</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>12</Value>
    <Unit>Severity</Unit>
    <ReqInput>1</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>PRM_EventFreeMb</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter>Severity</OldParameter>
  </Param>
  <Param name="PRM_EventPercentFree">
    <Desc>Create event if used space in % is above threshold?</Desc>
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
  <Param name="PRM_SeverityPercentFree">
    <Desc>Severity - Above threshold (%)</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>12</Value>
    <Unit>Severity</Unit>
    <ReqInput>1</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>PRM_EventPercentFree</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter>Severity</OldParameter>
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
    <OldParameter>Severity</OldParameter>
  </Param>
  <Param name="FDR_DataCollection">
    <Desc>Data Collection</Desc>
    <ReqInput>0</ReqInput>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_DataFreeMB">
    <Desc>Collect available disk space data (MB)?</Desc>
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
  <Param name="PRM_DataPercentFree">
    <Desc>Collect used disk space data (%)?</Desc>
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
  <Param name="PRM_ThresholdFreeMB">
    <Desc>Threshold - Free space (MB)</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>999999</Max>
    <Value>500</Value>
    <Unit>MB</Unit>
    <ReqInput>1</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FDR_Monitoring</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter>TH_FREE</OldParameter>
  </Param>
  <Param name="PRM_ThresholdPercentUsed">
    <Desc>Threshold - Used space (%)</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>100</Max>
    <Value>95</Value>
    <Unit>%</Unit>
    <ReqInput>1</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FDR_Monitoring</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter>TH_UTIL</OldParameter>
  </Param>
  <Param name="AKPID">
    <Desc>Action Taken</Desc>
    <Value>AKP_NULL</Value>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
</Parameter>

<ActionDef></ActionDef>

<ScriptDef>
  <Script language="BasicScript">
<![CDATA['### Copyright (c) 1995 - 2004 NetIQ Corp. All rights reserved.
'###
'### Filename:  NT_LogicalDiskSpace.qml
'### Branch:    6.0
'### $Revision: #4 $
'###

Const cstrKSType					As String	= "Logical Disk"
Const cstrKSName					As String	= "NT_LogicalDiskSpace"			'Note: This constant is used primarily for Analysis Center identification of data streams from this KS.  Refer to the KS development documentation before changing.
Const cstrApplicationName			As String	= "NT"							'Note: This constant is used primarily for Analysis Center identification of data streams from this KS.  Refer to the KS development documentation before changing.
Const cstrACType					As String	= "Logical Disk"
Const cstrDataLegendPercent			As String	= "% Logical Disk Space Used"
Const cstrDataLegendMegabyte		As String	= "Logical Disk Space Available {MB}"
Const cstrUnitPercent				As String	= "%"
Const cstrUnitMegabyte				As String	= "MB"
Const cstrGUIDPercent				As String	= "{32320EE3-EF72-42e1-B213-6BA6D6C3FAEB}"
Const cstrGUIDMegabyte				As String	= "{1E985302-0A74-481b-AD0F-D65C2701A71E}"
Const cstrTic						As String	= "'"
Const cstrQuo						As String	= """"
Const cstrDoubleCarrot				As String	= "^^"
Const cstrLogicalDiskObject			As String	= "NT_LogicalDiskObj = "
Const clngERROR_NONE 				As Long		= 0
Const clngREG_SZ 					As Long		= 1
Const clngHKEY_LOCAL_MACHINE 		As Long		= &H80000002
Const clngKEY_READ       			As Long		= &H19
Const clngKEY_ENUMERATE_SUB_KEYS	As Long		= &H8
Const clngKEY_QUERY_VALUE 			As Long		= &H1
Const clngKEY_SET_VALUE 			As Long		= &H2
Const clngKEY_NOTIFY 				As Long		= &H10
Const clngKEY_CREATE_LINK 			As Long		= &H20
Const clngKEY_CREATE_SUB_KEY 		As Long		= &H4
Const clngSTANDARD_RIGHTS_ALL 		As Long		= &H1F0000
Const clngSYNCHRONIZE 				As Long		= &H100000
Const clngKEY_ALL_ACCESS 			As Long		= ((clngSTANDARD_RIGHTS_ALL Or clngKEY_QUERY_VALUE Or clngKEY_SET_VALUE Or clngKEY_CREATE_SUB_KEY Or clngKEY_ENUMERATE_SUB_KEYS Or clngKEY_NOTIFY Or clngKEY_CREATE_LINK) And (Not clngSYNCHRONIZE))


Type typeLargeNumber
	lngLowPart						As Long
	lngHighPart						As Long
End Type

Type typeXMLRowData
	strStyle						As String
	strData							As String
End Type

Type typeNQCommon
	DataTypeRaw						As String
	ACName							As String
	ACValue							As String
	EmptyCell						As String
  	BorderRight						As String
  	BorderLeft						As String
	ColorTableHeader				As String
	ColorTableFooter				As String
	FontStyleNormal					As String
	FontStyleItalic					As String
	FontStyleOblique				As String
	FontWeightNormal				As String
	FontWeightBold					As String
	FontWeightLighter				As String
	LeftJustify						As String
	CenterJustify					As String
	RightJustify					As String
End Type


Dim gstrNQCommon					As typeNQCommon
Dim gobjNTMO						As Object
Dim gobjNTSystem					As Object
Dim gbInitializeFail				As Boolean
Dim gbDeleteFreeMBFileAfterEvent	As Boolean
Dim gbDeletePercentFileAfterEvent	As Boolean
Dim gstrNTVersion					As String


Declare Function RegOpenKeyEx Lib "advapi32.dll" Alias "RegOpenKeyExA" (Byval hKey As Long, Byval lpSubKey As String, _
	ByVal ulOptions As Long, ByVal samDesired As Long, ByRef phkResult As Long) As Long

Declare Function RegQueryValueExString Lib "advapi32.dll" Alias "RegQueryValueExA" (ByVal hKey As Long, _
	ByVal lpValueName As String, ByVal lpReserved As Long, lpType As Long, ByVal lpData _
	As String, lpcbData As Long) As Long

Declare Function RegConnectRegistry Lib "advapi32.dll" Alias "RegConnectRegistryA" (ByVal lpMachineName As String, _
	ByVal hkey As Long, ByRef phkResult As Long) As Long

Declare Function RegCloseKey Lib "advapi32.dll" (ByVal hKey As Long) As Long

Declare Function GetDiskFreeSpaceEx Lib "kernel32.dll" Alias "GetDiskFreeSpaceExA" _
	(Byval lpRootPathName As String, Byref lpFreeBytesAvailableToCaller As typeLargeNumber, _
	Byref lpTotalNumberOfBytes As typeLargeNumber, Byref lpTotalNumberOfFreeBytes As typeLargeNumber) As Long


Function ConvertYNtoBool(strYN As String) As Boolean
    Select Case LCase(strYN)
        Case "y"
            ConvertYNtoBool = True
        Case Else
            ConvertYNtoBool = False
    End Select
End Function


Function ConvertYNToYesNo(strYN As String) As String
	Select Case UCase(strYN)
		Case "Y"
			ConvertYNToYesNo = "Yes"
		Case "N"
			ConvertYNToYesNo = "No"
		Case Else
			ConvertYNToYesNo = strYN
	End Select
End Function


Function DeleteFile(Byval strFileName As String, Byref strErrorMessage As String) As Boolean
	Dim lngAttr As Long

	On Error Resume Next
		If FileExists(strFileName) Then
			lngAttr = GetAttr(strFileName)

			If lngAttr And ebReadOnly Then
				SetAttr strFileName, lngAttr - ebReadOnly
			End If

			Kill strFileName
		End If

		If Not Err.Number = 0 Then
			strErrorMessage = Err.Description
			DeleteFile		= False
		Else
			DeleteFile		= True
		End If
	On Error Goto 0
End Function


Function GetDynamicLegendXML(strKSName As String, strApplication As String, strACType As String, strObjectName As String, strObjectInfo As String, _
	strFullPathObjectName As String, strFullPathDelim As String, strDescription As String, strUnit As String) As String

	Dim strTemp						As String

	strTemp = "<?xml version=""1.0""?>"																& _
				"<APPMANAGER>"																		& _
					"<LEGENDDETAIL>"																& _
						"<ORIGINKSNAME>"		& strKSName				& "</ORIGINKSNAME>"			& _
						"<APPLICATION>"			& strApplication		& "</APPLICATION>"			& _
						"<ACTYPE>"				& strACType				& "</ACTYPE>"				& _
						"<DESCRIPTION>"			& strDescription		& "</DESCRIPTION>"			& _
						"<OBJECTINFO>"			& strObjectInfo			& "</OBJECTINFO>"			& _
						"<OBJECTNAME>"			& strObjectName			& "</OBJECTNAME>"			& _
						"<FULLPATHOBJECTNAME>"	& strFullPathObjectName	& "</FULLPATHOBJECTNAME>"	& _
						"<FULLPATHDELIM>"		& strFullPathDelim		& "</FULLPATHDELIM>"		& _
						"<UNIT>"				& strUnit				& "</UNIT>"					& _
					"</LEGENDDETAIL>"																& _
				"</APPMANAGER>"

	GetDynamicLegendXML = strTemp
End Function


Sub DoEvent(Byref strDoEvent As String, strEventType As String, strShortMessage As String, strDetailMessage As String, intSev As Integer, strAction As String, strResourceName As String, Optional bDeleteFile As Variant)
    Dim lngMessageType					As Long
    Dim strSeparator					As String
    Dim lngDeleteFile					As Long
	Dim strErrorMessage					As String

	If ConvertYNtoBool(strDoEvent) Then
		lngMessageType					= 0
		lngDeleteFile					= 0

		On Error Resume Next
			If FileExists(strDetailMessage) Then
				If Not Err.Number = 0 Then
		    		lngMessageType		= 0
		    	Else
		    		lngMessageType		= 1

	    			If CBool(bDeleteFile) Then
		    			lngDeleteFile	= 1
		    		End If
				End If
			End If
		On Error Goto 0

		If Len(strEventType) = 0 Then
			strSeparator				= ""
		Else
			strSeparator				= ": "
		End If

		CreateEvent						intSev, strEventType & strSeparator & strShortMessage, strAction, strResourceName, 0.0, strDetailMessage, "", 0, lngMessageType, lngDeleteFile

		MCSleep							100
		If lngDeleteFile = 1 Then
			If Not DeleteFile(strDetailMessage, strErrorMessage) Then
				QTrace "WARNING: The temporary file " & cstrQuo & strDetailMessage & cstrQuo & " could not be deleted.  The error message returned is " & strErrorMessage & "."
			End If
		End If
	End If
End Sub


Function GetSchemaXML(strDetailMessage As String) As String
	Dim strXML							As String
	Dim strLine							As String
	Dim lngFileNum						As Long
	Dim lngPosBeginning					As Long
	Dim lngPosEnd						As Long
	Dim bMessageInFile					As Boolean

	On Error Resume Next
		BuildXMLHeader					strXML, False

		If FileExists(strDetailMessage) Then
			If Not Err.Number = 0 Then
				bMessageInFile			= False
			Else
				bMessageInFile			= True
			End If
		End If

		If bMessageInFile Then
			lngFileNum					= FreeFile

			Open strDetailMessage For Input Access Read As #lngFileNum
				If Not Err.Number = 0 Then
					Do While Not EOF(lngFileNum)
						If Not Err.Number = 0 Then
							Line Input #lngFileNum, strLine

							If InStr(strLine, "<CDEF>") > 0 Or InStr(strLine, "<TABLE NAME") > 0 Then
								strXML		= AppendString(strXML, strLine, "")
							End If
						Else
							Exit Do
						End If
					Loop
				Else
					GetSchemaXML		= strDetailMessage
				End If
			Close #lngFileNum
		Else
			lngPosBeginning				= InStr(UCase(strDetailMessage), "<TABLE NAME")
			lngPosEnd					= InStr(UCase(strDetailMessage), "<R>") - lngPosBeginning
			strXML						= AppendString(strXML, Mid$(strDetailMessage, lngPosBeginning, lngPosEnd), "")
		End If

		CloseXMLTable					strXML, False
		BuildXMLFooter					strXML, False
		GetSchemaXML					= strXML
	On Error Goto 0
End Function


Sub DoData(Byref strDoData As String, strDataType As String, strLegend As String, strObjectInfo As String, dblDataPoint As Double, strDescription As String, strUnit As String, _
	strDetailMessage As String, strResourceName As String, Optional bDeleteFile As Variant)

    Dim lngMessageType					As Long
    Dim strSeparator					As String
    Dim lngDeleteFile					As Long
	Dim strDynamicLegendXML				As String
	Dim strXMLSchema					As String
	Dim strStreamID						As String
	Dim strErrorMessage					As String

    If ConvertYNtoBool(strDoData) Then
		lngMessageType					= 0
		lngDeleteFile					= 0

	    On Error Resume Next
		    If FileExists(strDetailMessage) Then
		    	If Not Err.Number = 0 Then
		    		lngMessageType		= 0
		    	Else
	    			lngMessageType		= 1

	    			If CBool(bDeleteFile) Then
		    			lngDeleteFile	= 1
		    		End If
		    	End If
		    End If
		On Error Goto 0

		If Len(strDataType) = 0 Then
			strSeparator 				= ""
		Else
			strSeparator 				= ": "
		End If

		strDynamicLegendXML 			= GetDynamicLegendXML(cstrKSName, cstrApplicationName, cstrACType, strResourceName, strObjectInfo, "", "", strDescription, strUnit)
		strXMLSchema					= GetSchemaXML(strDetailMessage)
		strLegend						= strDataType & strSeparator & strLegend
    	strStreamID						= strLegend

		CreateData						strStreamID, strLegend, strDynamicLegendXML, strResourceName, dblDataPoint, strDetailMessage, lngMessageType, strXMLSchema,,,, lngDeleteFile

		MCSleep							100
		If lngDeleteFile = 1 Then
			If Not DeleteFile(strDetailMessage, strErrorMessage) Then
				QTrace "WARNING: The temporary file " & cstrQuo & strDetailMessage & cstrQuo & " could not be deleted.  The error message returned is " & strErrorMessage & "."
			End If
		End If
    End If
End Sub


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


Function GetRandomString(lngCharacters As Long) As String
	Dim strTemp	As String
	Dim I		As Long

	Randomize

	For I = 1 To lngCharacters
		strTemp = strTemp & Chr$(Random(65, 90))
	Next I

	GetRandomString = strTemp
End Function


Function CreateFile(Byref strFileName As String) As Boolean
	Dim lngFileNum							As Long

	On Error Resume Next
		lngFileNum							= FreeFile

		Do While FileExists(strFileName) Or Len(strFileName) = 0
			strFileName	= Environ$("TEMP") & "\" & GetRandomString(15) & ".xml"
		Loop

		Open strFileName For Output Access Write Shared As #lngFileNum
		Close #lngFileNum

		If Err.Number = 0 Then
			CreateFile						= True
		Else
			CreateFile						= False
		End If
	On Error Goto 0
End Function


Sub AppendFile(strFileName As String, strMessage As String)
	Dim lngFileNum 					As Long

	On Error Resume Next
		lngFileNum = FreeFile

		Open strFileName For Append Access Read Write Lock Write As #lngFileNum
		Print #lngFileNum, strMessage
		Close #lngFileNum
	On Error Goto 0
End Sub


Sub BuildXMLHeader(Byref strDetailMessage As String, bWriteXMLToFile As Boolean)
	Dim strTemp						As String
	Dim strFileName					As String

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


Sub AddXMLColumn(Byref arystrColumns() As String, Byval strColumnName As String, Byval strColumnAttribute As String)
	On Error Resume Next

		ReDim Preserve arystrColumns(UBound(arystrColumns) + 1, 1) As String

		If Not Err.Number = 0 Then
			ReDim arystrColumns(0, 1) As String
		End If
	On Error Goto 0

	arystrColumns(UBound(arystrColumns), 0) = strColumnName
	arystrColumns(UBound(arystrColumns), 1) = strColumnAttribute
End Sub


Function BuildXMLColumnDefinition(arystrColumns() As String)
    Dim strTemp 					As String
    Dim I							As Long

	strTemp = ebCrLf & "<CDEF>"

	For I = LBound(arystrColumns, 1) To UBound(arystrColumns, 1)
		If Len(arystrColumns(I, 0)) > 0 Then
		    strTemp = strTemp & "<C" & CStr(I) & " NAME='" & arystrColumns(I, 0) & "' TYPE='String'"

		    If UCase(arystrColumns(I, 1)) = "ACNAME" Or UCase(arystrColumns(I, 1)) = "ACVALUE" Then
				strTemp = strTemp & " " & arystrColumns(I, 1) & "=" & cstrTic & "True" & cstrTic
		    End If

			strTemp = strTemp & "/>"
		End If
	Next I

	BuildXMLColumnDefinition = strTemp & "</CDEF>"
End Function


Sub BuildXMLTableDefinition(strTitle As String, strGUID As String, strDescription As String, arystrColumns() As String, bFreeFormat As Boolean, strDetailMessage As String, bWriteXMLToFile As Boolean)
    Dim strTemp 					As String
    Dim I							As Long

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
		strDetailMessage = AppendString(strDetailMessage, strTemp, "")
	End If
End Sub


Sub ClearRow(Byref arystrRows() As typeXMLRowData)
	Dim I								As Long

	For I = 0 To UBound(arystrRows)
		arystrRows(I).strData			= ebNullString
		arystrRows(I).strStyle			= ebNullString
	Next I
End Sub


Sub BuildXMLRow(Byref arystrFields() As typeXMLRowData, strDetailMessage As String, bWriteXMLToFile As Boolean, Optional strRowDataType As Variant)
    Dim strTemp 					As String
    Dim I							As Long
    Dim strValue					As String

	strTemp = ebCrLf & "<R>"

	For I = LBound(arystrFields) To UBound(arystrFields)
		If Len(arystrFields(I).strData) > 0 Then
			strValue	= arystrFields(I).strData

			'Need to look for illegal characters and replace them with legal ones
			strValue	= Replace(strValue, "&", "&amp;")
		    strTemp		= strTemp & "<C" & CStr(I) & " STYLE='" & arystrFields(I).strStyle & "' " & strRowDataType & ">" & strValue & "</C" & CStr(I) & ">"
		End If
	Next I

    strTemp = strTemp & "</R>"

	If bWriteXMLToFile Then
		AppendFile strDetailMessage, strTemp
	Else
		strDetailMessage = AppendString(strDetailMessage, strTemp, "")
	End If

	ClearRow			arystrFields
End Sub


Sub CloseXMLTable(strDetailMessage As String, bWriteXMLToFile As Boolean)
    Dim strTemp 					As String

    strTemp = ebCrLf & "</TABLE>"

	If bWriteXMLToFile Then
		AppendFile strDetailMessage, strTemp
	Else
		strDetailMessage = AppendString(strDetailMessage, strTemp, "")
	End If
End Sub


Sub BuildXMLFooter(strDetailMessage As String, bWriteXMLToFile As Boolean)
    Dim strTemp 					As String

    strTemp = "</DATADETAIL>" & "</APPMANAGER>"

	If bWriteXMLToFile Then
		AppendFile strDetailMessage, strTemp
	Else
		strDetailMessage = AppendString(strDetailMessage, strTemp, "")
	End If
End Sub


Sub AddFooterRow(arystrRows() As typeXMLRowData, Byref strDetailMessage As String, Byval strStyle As String)
	Dim I							As Long

	For I = 0 To UBound(arystrRows)
		If Len(arystrRows(I).strData) = 0 Then
			arystrRows(I).strData	= gstrNQCommon.EmptyCell
		End If

		arystrRows(I).strStyle		= strStyle
	Next I

	BuildXMLRow						arystrRows, strDetailMessage, True, ""
End Sub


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


Function MyGetProgID (strProgID As String) As String
	Dim strVersion As String

	MCVersion "netiqmc.exe", strVersion

	If strVersion < "3.0" Then
		MyGetProgID = strProgID
	Else
		MyGetProgID = MCGetMOID(strProgID, AppManID)
	End If
End Function


Function ReadRegistry(strKey As String, strValue As String) As String
	Dim lngRetVal		As Long
	Dim lnghKey			As Long
	Dim strDataName		As String
	Dim lngDataLen		As Long

	lngRetVal		= RegOpenKeyEx(clngHKEY_LOCAL_MACHINE, strKey, 0, clngKEY_READ, lnghKey)
	lngDataLen		= 256
	strDataName		= String$(lngDataLen, 0)
	lngRetVal		= RegQueryValueExString(lnghKey, strValue, 0&, clngREG_SZ, strDataName, lngDataLen)

	If lngRetVal = clngERROR_NONE Then
		strDataName		= Left$(strDataName, lngDataLen - 1)
		strDataName		= Trim$(strDataName)
		ReadRegistry	= strDataName
	Else
		ReadRegistry	= ""
	End If

	lngRetVal		= RegCloseKey(lnghKey)
End Function


Function ConvertFromBytes(strMultiplier As String, dblValue As Double) As Double
	Select Case strMultiplier
		Case "kilobytes"
			ConvertFromBytes = dblValue / 1024
		Case "megabytes"
			ConvertFromBytes = dblValue / 1048576
		Case "gigabytes"
			ConvertFromBytes = dblValue / 1073741824
		Case "terabytes"
			ConvertFromBytes = dblValue / 1099511627776
	End Select
End Function


Function LargeInt2Double (Byval low As Long, Byval high As Long) As Double
	Dim dLow	As Double
	Dim dHigh	As Double
	Dim t		As Double

	If (Low < 0) Then
		t = (Low And &H7FFFFFFF)
		dLow = t + 2147483648.0
	Else
		dLow = Low
	End If

	If (High < 0) Then
		t = (High And &H7FFFFFFF)
		dHigh = t + 2147483648.0
	Else
		dHigh = High
	End If

	LargeInt2Double = dHigh * 4294967296.0 + dLow
End Function


Function GetDiskViaCounters(Byval strDriveLetter As String, Byref dblFreePercent As Double, Byref dblFreeMegabyte As Double) As Boolean
    dblFreePercent							= gobjNTSystem.CounterValue("LogicalDisk", "% Free Space", LCase(Trim$(Left$(strDriveLetter, 1))))
    dblFreeMegabyte							= gobjNTSystem.CounterValue("LogicalDisk", "Free Megabytes", LCase(Trim$(Left$(strDriveLetter, 1))))

	If (dblFreePercent = -1) Or (dblFreeMegabyte = -1) Then
		GetDiskViaCounters					= False
	Else
		GetDiskViaCounters					= True
	End If
End Function


Function GetDisk(Byval strDriveLetter As String, Byref dblFreePercent As Double, Byref dblFreeMegabyte As Double, Byref dblTotalNumberOfMegabytes As Double) As Boolean
	Dim typeLNFreeBytesAvailableToCaller	As typeLargeNumber
	Dim typeLNTotalNumberOfBytes			As typeLargeNumber
	Dim typeLNTotalNumberOfFreeBytes		As typeLargeNumber
	Dim dblTotalNumberOfFreeBytes			As Double
	Dim dblTotalNumberOfBytes				As Double
	Dim lngRetVal							As Long

	If gstrNTVersion <= "3.51" Then
		If Not GetDiskViaCounters(strDriveLetter, dblFreePercent, dblFreeMegabyte) Then
			GetDisk							= False
		Else
			dblFreePercent					= 100 - dblFreePercent
			dblTotalNumberOfMegabytes		= dblFreeMegabyte / (1 - (dblUsedPercent / 100))
			GetDisk							= True
		End If
	Else
		lngRetVal							= GetDiskFreeSpaceEx(strDriveLetter, typeLNFreeBytesAvailableToCaller, typeLNTotalNumberOfBytes, typeLNTotalNumberOfFreeBytes)

		If lngRetVal = 0 Then
			If Not GetDiskViaCounters(strDriveLetter, dblFreePercent, dblFreeMegabyte) Then
				GetDisk						= False
			Else
				dblFreePercent				= 100 - dblFreePercent
				dblTotalNumberOfMegabytes	= dblFreeMegabyte / (1 - (dblUsedPercent / 100))
				GetDisk						= True
			End If
		Else
			dblTotalNumberOfBytes			= LargeInt2Double(typeLNTotalNumberOfBytes.lngLowPart, typeLNTotalNumberOfBytes.lngHighPart)
			dblTotalNumberOfMegabytes		= ConvertFromBytes("megabytes", dblTotalNumberOfBytes)
			dblTotalNumberOfFreeBytes		= LargeInt2Double(typeLNTotalNumberOfFreeBytes.lngLowPart, typeLNTotalNumberOfFreeBytes.lngHighPart)
			dblFreePercent					= 100 - (dblTotalNumberOfFreeBytes / dblTotalNumberOfBytes) * 100.0
			dblFreeMegabyte					= ConvertFromBytes("megabytes", dblTotalNumberOfFreeBytes)
			GetDisk							= True
	    End If
	End If
End Function


Sub CheckDiskSpace(strDriveLetter As String)
	Dim dblUsedPercent					As Double
	Dim dblFreeMegabyte					As Double
	Dim dblTotalSize					As Double
	Dim strShortMessage					As String
	Dim strDetailMessage				As String
	Dim strResourceName					As String
	Dim strTitle						As String
	Dim strDescription					As String
	Dim arystrColumns()					As String
	Dim arystrRows(3)					As typeXMLRowData
	Dim strErrorMessage					As String

	strResourceName						= cstrLogicalDiskObject & strDriveLetter

	If Not GetDisk(LCase(Trim$(Left$(strDriveLetter, 1))) & ":", dblUsedPercent, dblFreeMegabyte, dblTotalSize) Then
		strShortMessage					= "Failed to retrieve free disk space values for logical disk " & strDriveLetter

		If Not Err.Number = 0 Then
		   	strDetailMessage			= "Possible error: " & Err.Description
		Else
			strDetailMessage			= "Verify that the Perfmon counters for the" &					ebCrLf & _
											cstrQuo & "LogicalDisk" & cstrQuo & " object exist." &		ebCrLf & ebCrLf & _
											"If the logical disk has been removed, re-run the" &		ebCrLf & _
											"Discovery_NT KS so that the discovered information is" &	ebCrLf & _
											"up to date." &												ebCrLf & ebCrLf & _
											"Also, if the logical disk has been removed" &				ebCrLf & _
											"you will need to deselect the disk from the Objects tab" &	ebCrLf & _
											"in the Job Properties window."
		End If

		DoEvent "y", cstrKSType, strShortMessage, strDetailMessage, PRM_SeverityFail, AKPID, strResourceName
	Else
		strTitle						= "Logical Disk Space Details"
		strDescription					= "Utilization by "
		AddXMLColumn					arystrColumns, "Logical Disk", gstrNQCommon.ACName
		AddXMLColumn					arystrColumns, "Free Space (MB)", gstrNQCommon.ACValue
		AddXMLColumn					arystrColumns, "Total Space (MB)", gstrNQCommon.ACValue
		AddXMLColumn					arystrColumns, "Used Space (%)", gstrNQCommon.ACValue

		BuildXMLHeader					strDetailMessage, True
		BuildXMLTableDefinition 		strTitle, cstrGUIDMegabyte, strDescription & "Megabyte", arystrColumns, False, strDetailMessage, True

		'Process the free megabyte value and threshold
		arystrRows(0).strData			= strDriveLetter
		arystrRows(1).strStyle			= gstrNQCommon.FontWeightBold
		arystrRows(1).strData			= CStr(Format$(dblFreeMegabyte, "Standard"))

		If (dblUsedPercent / 100) = 0 Then
			arystrRows(2).strData		= 0
		Else
			arystrRows(2).strData		= CStr(Format$(dblTotalSize, "Standard"))
		End If

		arystrRows(3).strData			= CStr(Format$(dblUsedPercent, "Standard"))
		BuildXMLRow						arystrRows, strDetailMessage, True, gstrNQCommon.DataTypeRaw

		arystrRows(0).strData			= "Threshold"
		arystrRows(1).strData			= "Less than " & CStr(PRM_ThresholdFreeMB)
		AddFooterRow					arystrRows, strDetailMessage, gstrNQCommon.ColorTableFooter

		CloseXMLTable					strDetailMessage, True
		BuildXMLFooter					strDetailMessage, True
		strShortMessage					= "Disk space on " & strDriveLetter & " (MB) is low"

		If dblFreeMegabyte < CDbl(PRM_ThresholdFreeMB) Then
			DoEvent PRM_EventFreeMB, cstrKSType, strShortMessage, strDetailMessage, PRM_SeverityFreeMB, AKPID, strResourceName, gbDeleteFreeMBFileAfterEvent
		End If

		DoData PRM_DataFreeMB, "Ldsk", strDriveLetter & "AVAIL" & cstrDoubleCarrot & cstrUnitMegabyte, "Logical Disk " & strDriveLetter, dblFreeMegabyte, _
			cstrDataLegendMegabyte, cstrUnitMegabyte, strDetailMessage, strResourceName, True

		If Not DeleteFile(strDetailMessage, strErrorMessage) Then
			QTrace "WARNING: The temporary file " & cstrQuo & strDetailMessage & cstrQuo & " could not be deleted.  The error message returned is " & strErrorMessage & "."
		End If

		strDetailMessage				= ""
		strDescription					= "Utilization by "
		ReDim arystrColumns()			As String

		'Process the percent free value and threshold
		AddXMLColumn					arystrColumns, "Logical Disk", gstrNQCommon.ACName
		AddXMLColumn					arystrColumns, "Free Space (MB)", gstrNQCommon.ACValue
		AddXMLColumn					arystrColumns, "Total Space (MB)", gstrNQCommon.ACValue
		AddXMLColumn					arystrColumns, "Used Space (%)", gstrNQCommon.ACValue
		BuildXMLHeader					strDetailMessage, True
		BuildXMLTableDefinition 		strTitle, cstrGUIDPercent, strDescription & "Percentage", arystrColumns, False, strDetailMessage, True

		arystrRows(0).strData			= strDriveLetter
		arystrRows(3).strData			= CStr(Format$(dblUsedPercent, "Standard"))
		arystrRows(3).strStyle			= gstrNQCommon.FontWeightBold

		If (dblUsedPercent / 100) = 0 Then
			arystrRows(2).strData		= 0
		Else
			arystrRows(2).strData		= CStr(Format$(dblTotalSize, "Standard"))
		End If

		arystrRows(1).strData			= CStr(Format$(dblFreeMegabyte, "Standard"))
		BuildXMLRow						arystrRows, strDetailMessage, True, gstrNQCommon.DataTypeRaw

		arystrRows(0).strData			= "Threshold"
		arystrRows(1).strData			= "More than " & CStr(PRM_ThresholdPercentUsed)
		AddFooterRow					arystrRows, strDetailMessage, gstrNQCommon.ColorTableFooter

		CloseXMLTable					strDetailMessage, True
		BuildXMLFooter					strDetailMessage, True
		strShortMessage					= "Disk space on " & strDriveLetter & " (%) is low"

		If dblUsedPercent > CDbl(PRM_ThresholdPercentUsed) Then
			DoEvent PRM_EventPercentFree, cstrKSType, strShortMessage, strDetailMessage, PRM_SeverityPercentFree, AKPID, strResourceName, gbDeletePercentFileAfterEvent
		End If

		DoData PRM_DataPercentFree, "Ldsk", strDriveLetter & "USED" & cstrDoubleCarrot & cstrUnitPercent, "Logical Disk " & strDriveLetter, dblUsedPercent, _
			cstrDataLegendPercent, cstrUnitPercent, strDetailMessage, strResourceName, True

		If Not DeleteFile(strDetailMessage, strErrorMessage) Then
			QTrace "WARNING: The temporary file " & cstrQuo & strDetailMessage & cstrQuo & " could not be deleted.  The error message returned is " & strErrorMessage & "."
		End If
	End If
End Sub

Function InitializeOnce(strShortMessage As String, strDetailMessage As String) As Boolean
	'Only things that need one value assignment/initialization should be processed here.
	'Only elements that cannot generate run-time errors should also be processed here.
	'Examples include setting up Resource Objects for treeview icon notification of events.

	Dim strProgID					As String
	Dim lngRetVal					As Long

	On Error Resume Next

	gstrNQCommon.DataTypeRaw		= "DataType = 'RawData'"
	gstrNQCommon.ACName				= "ACType = 'ACName'"
	gstrNQCommon.ACValue			= "ACType = 'ACValue'"
	gstrNQCommon.FontStyleNormal	= "FONT-STYLE: normal;"
	gstrNQCommon.FontStyleItalic	= "FONT-STYLE: italic;"
	gstrNQCommon.FontStyleOblique	= "FONT-STYLE: oblique;"
	gstrNQCommon.FontWeightNormal	= "FONT-WEIGHT: normal;"
	gstrNQCommon.FontWeightBold		= "FONT-WEIGHT: bold;"
	gstrNQCommon.FontWeightLighter	= "FONT-WEIGHT: lighter;"
	gstrNQCommon.EmptyCell			= " "
	gstrNQCommon.BorderRight		= "BORDER-RIGHT: #bfbfbf thin groove;"
	gstrNQCommon.BorderLeft			= "BORDER-LEFT: #bfbfbf thin groove;"
	gstrNQCommon.ColorTableFooter	= "BACKGROUND-REPEAT: repeat;"				& _
									  "BACKGROUND-COLOR: #708090;"				& _
									  "COLOR: white;"							& _
									  "BORDER-TOP: #bfbfbf thin groove;"		& _
									  "FONT-WEIGHT: bold;"						& _
									  "FONT-FAMILY: Arial, Verdana;"			& _
									  "FONT-SIZE: 9pt;"							& _
									  "TEXT-ALIGN: left;"
	gstrNQCommon.ColorTableHeader 	= "BACKGROUND-COLOR: #6666cc;"				& _
									  "BACKGROUND-IMAGE: none;"					& _
									  "BACKGROUND-REPEAT: repeat;"				& _
									  "BORDER-BOTTOM: #bfbfbf thin groove;"		& _
									  "BORDER-TOP: #bfbfbf thin groove;"		& _
									  "COLOR: white;"							& _
									  "FONT-FAMILY: Arial, Verdana;"			& _
									  "FONT-SIZE: 9pt;"							& _
									  "FONT-STYLE: normal;"						& _
									  "FONT-WEIGHT: bold;"						& _
									  "MARGIN: 0px 0px 0pt;"					& _
									  "PADDING-BOTTOM: 1pt;"					& _
									  "PADDING-LEFT: 2px;"						& _
									  "PADDING-RIGHT: 2px;"						& _
									  "PADDING-TOP: 1px;"						& _
									  "TEXT-ALIGN: left;"						& _
									  "mso-style-parent: style0;"				& _
									  "mso-pattern: #9999FF none;"
	strShortMessage					= "Failed to create NT Managed Object"
	strDetailMessage				= "Unable to create a connection to the NT Managed Object." & ebCrLf & _
						 			 "Ensure that the Managed Object is installed and registered."
	strProgID						= MyGetProgID("NetiQAgent.NT")
	Set gobjNTMO					= CreateObject(strProgID)
	Set gobjNTSystem				= gobjNTMO.System

	If Not Err.Number = 0 Then
		InitializeOnce 				= False
		Exit Function
	End If

	gstrNTVersion					= ReadRegistry("SOFTWARE\Microsoft\Windows NT\CurrentVersion", "CurrentVersion")

	If ConvertYNToBool(PRM_DataFreeMB) Then
		gbDeleteFreeMBFileAfterEvent	= False
	Else
		gbDeleteFreeMBFileAfterEvent	= True
	End If

	If ConvertYNToBool(PRM_DataPercentFree) Then
		gbDeletePercentFileAfterEvent	= False
	Else
		gbDeletePercentFileAfterEvent	= True
	End If

	On Error Goto 0

	If Not Err.Number = 0 Then
		strDetailMessage			= Err.Description
	Else
		strDetailMessage			= ""
	End If

	strDetailMessage				= ""
	InitializeOnce					= True
End Function


Function Initialize() As Boolean
	Dim strShortMessage				As String
   	Dim strDetailMessage			As String

	On Error Resume Next

	'We need to perform one-time initialization if this is the first iteration of this job OR if the one-time initialization failed on the last iteration.
	If IterationCount() = 1 Or gbInitializeFail Then
		If Not InitializeOnce(strShortMessage, strDetailMessage) Then
			Initialize				= False
			gbInitializeFail		= True
			DoEvent "y", "Job Failure", strShortMessage, strDetailMessage, PRM_SeverityFail, "AKP_NULL", ""
			Exit Function
		End If
	End If

	'Now that we have successfully completed all the one-time initialization, let's proceed with the remaining initialization...
	'...

	On Error Goto 0
	gbInitializeFail				= False
	Initialize						= True
End Function


Sub Main()
	Dim strDriveLetter				As String
	Dim I 							As Long

	'We need to re-initialize the script on each iteration of the job.
	If Initialize() Then
		'Here is where the logic of the KS is located.
		'This section should only contain a basic outline of what the KS does.
		'The actual "work" should be done in Subs and/or Functions.
		'...
		For I = 1 To ItemCount(NT_LogicalDiskObj, ",")
			strDriveLetter = Item$(NT_LogicalDiskObj, I,, ",")
			If Len(strDriveLetter) > 0 Then
				CheckDiskSpace		strDriveLetter
			End If
		Next I
		'...
	End If
End Sub
]]>
</Script>
</ScriptDef>
