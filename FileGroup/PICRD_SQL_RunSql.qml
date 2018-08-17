<PROLOGUE>
<![CDATA[

]]>
</PROLOGUE>


<KSID>
  <Type>Regular</Type>
  <Name>SQL_RunSql</Name>
  <Desc>Runs T-SQL statements or stored procedures.</Desc>
  <Version>
    <AppManID>9.18.0703.001</AppManID>
    <KSVerID>1.1</KSVerID>
  </Version>
  <NeedPWD>1</NeedPWD>
  <AdminOnly>0</AdminOnly>
  <UnixOnly>0</UnixOnly>
  <DataSrcID>0</DataSrcID>
  <Platform>-1</Platform>
  <OptionExplicit>0</OptionExplicit>
</KSID>

<ObjType fullpath="1" dropfolderlist="0" styleversion="3">
  <Type name="SQLT_Server">
    <Detail2>1</Detail2>
    <Detail8>1</Detail8>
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
  <Desc>Runs T-SQL statements or stored procedures. You can enter the statements to be executed or enter the full path to a file containing SQL statements. You can also set maximum and minimum thresholds. Thresholds can be compared to the number of rows returned or to the value found in a specified column. If the output value exceeds the maximum threshold or falls below the minimum threshold you set, an event is raised.</Desc>
  <Param name="FDR_EventNotification">
    <Desc>Event Notification</Desc>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_EventUpper">
    <Desc>Raise event if maximum threshold is exceeded?</Desc>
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
  <Param name="PRM_SeverityUpper">
    <Desc>Event severity when maximum threshold exceeded</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>15</Value>
    <Unit>Severity</Unit>
    <ReqInput>1</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>PRM_EventUpper</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter>Severity</OldParameter>
  </Param>
  <Param name="PRM_EventLower">
    <Desc>Raise event if minimum threshold is not met?</Desc>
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
  <Param name="PRM_SeverityLower">
    <Desc>Event severity when minimum threshold not met</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>15</Value>
    <Unit>Severity</Unit>
    <ReqInput>1</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>PRM_EventLower</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter>Severity</OldParameter>
  </Param>
  <Param name="PRM_EventNoRows">
    <Desc>Raise event if no rows are returned?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>ynYN</Range>
    <Value>y</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_EventNotification</Parent>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="FDR_EventDisplayResults">
    <Desc>Event Detail Options</Desc>
    <ReqInput>0</ReqInput>
    <Parent>FDR_EventNotification</Parent>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_IncludeResultsInEventDetails">
    <Desc>Include query results in event details?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>ynYN</Range>
    <Value>y</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_EventDisplayResults</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_EventRowsToDisplay">
    <Desc>Number of rows to display</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>5000</Max>
    <Value>10</Value>
    <Unit>Rows</Unit>
    <ReqInput>1</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FDR_EventDisplayResults</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter>HowMany</OldParameter>
  </Param>
  <Param name="PRM_EventInfoMessages">
    <Desc>Raise event for SQL Server informational messages?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>ynYN</Range>
    <Value>n</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_EventNotification</Parent>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter>MsgsInfo</OldParameter>
  </Param>
  <Param name="PRM_SeverityInfoMessages">
    <Desc>Event severity for SQL Server informational messages</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>40</Max>
    <Value>35</Value>
    <Unit>Severity</Unit>
    <ReqInput>1</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>PRM_EventInfoMessages</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter>Severity</OldParameter>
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
  <Param name="FDR_DataCollection">
    <Desc>Data Collection</Desc>
    <ReqInput>0</ReqInput>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_Data">
    <Desc>Collect data for number of rows returned?</Desc>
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
  <Param name="PRM_UsersLegend">
    <Desc>Custom data stream legend</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>128</Size>
    <Range><![CDATA[abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789 !@#$%^&*()-_=+{}[]:;<>,.?/|\~`]]></Range>
    <ReqInput>0</ReqInput>
    <Parent>FDR_DataCollection</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter>GivenLegend</OldParameter>
  </Param>
  <Param name="FDR_DataDisplayResults">
    <Desc>Data Detail Options</Desc>
    <ReqInput>0</ReqInput>
    <Parent>FDR_DataCollection</Parent>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_IncludeResultsInDataDetails">
    <Desc>Include query results in data details?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>ynYN</Range>
    <Value>n</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_DataDisplayResults</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_DataRowsToDisplay">
    <Desc>Number of results to display in data details</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>5000</Max>
    <Value>10</Value>
    <Unit>Rows</Unit>
    <ReqInput>1</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FDR_DataDisplayResults</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter>HowMany</OldParameter>
  </Param>
  <Param name="FDR_Monitoring">
    <Desc>Monitoring</Desc>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_SQLUser">
    <Desc>SQL Server login</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>128</Size>
    <Range></Range>
    <Unit></Unit>
    <Value>fileadmin</Value>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent>FDR_Monitoring</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter>UName</OldParameter>
  </Param>
  <Param name="PRM_SQLCommandChoice">
    <Desc>SQL query or command source</Desc>
    <Type>String</Type>
    <Size>15</Size>
    <Value>Parameter</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_COMBOBOX("Parameter","File")</I_Type>
    <Parent>FDR_Monitoring</Parent>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter>?LoadSqlScript="y":"File":"Parameter"</OldParameter>
  </Param>
  <Param name="PRM_SQLCMD">
    <Desc>SQL query or command statement</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>512</Size>
    <Range></Range>
    <Unit></Unit>
    <Value>select DF.*, FG.*,(CAST(FILEPROPERTY(DF.[name], 'SpaceUsed')AS int) /128) AS [SpaceUsedMB], size/128 as sizeMB, max_size/128 as maxSizeMB ,DF.name as DFname, FG.name as FileGroup from sys.database_files AS DF RIGHT JOIN sys.filegroups AS FG ON DF.[data_space_id]=FG.[data_space_id]</Value>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent>FDR_Monitoring</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter>SqlCmd</OldParameter>
  </Param>
  <Param name="PRM_SQLScript">
    <Desc>Full path to SQL query or command file</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>512</Size>
    <ReqInput>0</ReqInput>
    <I_Type>I_FILE_SELECT()</I_Type>
    <Parent>FDR_Monitoring</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter>SqlScriptFile</OldParameter>
  </Param>
  <Param name="PRM_ThresholdType">
    <Desc>Threshold type</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>512</Size>
    <Value>Number of rows returned</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_COMBOBOX("Number of rows returned","Value in column number","Value in column name")</I_Type>
    <Parent>FDR_Monitoring</Parent>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_ColumnNumber">
    <Desc>Column number</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>255</Max>
    <Value>0</Value>
    <Unit>Column</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FDR_Monitoring</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter>ColumnNum</OldParameter>
  </Param>
  <Param name="PRM_ColumnName">
    <Desc>Column name</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>40</Size>
    <ReqInput>0</ReqInput>
    <Parent>FDR_Monitoring</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter>ColName</OldParameter>
  </Param>
  <Param name="PRM_ThresholdUpper">
    <Desc>Threshold -- Maximum</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>5000</Max>
    <Value>100</Value>
    <Unit>Rows</Unit>
    <ReqInput>1</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FDR_Monitoring</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter>TH_OVER</OldParameter>
  </Param>
  <Param name="PRM_ThresholdLower">
    <Desc>Threshold -- Minimum</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>5000</Max>
    <Value>0</Value>
    <Unit>Rows</Unit>
    <ReqInput>1</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FDR_Monitoring</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter>TH_UNDER</OldParameter>
  </Param>
  <Param name="PRM_SaveQueryResult">
    <Desc>Save query results to a file?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>ynYN</Range>
    <Value>n</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_Monitoring</Parent>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter>SaveQueryResult</OldParameter>
  </Param>
  <Param name="PRM_QueryResultFile">
    <Desc>Full path to results file</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>500</Size>
    <ReqInput>0</ReqInput>
    <I_Type>I_FILE_SELECT()</I_Type>
    <Parent>PRM_SaveQueryResult</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter>SaveInFile</OldParameter>
  </Param>
  <Param name="PRM_LogDisplayResults">
    <Desc>Results File Content Options</Desc>
    <ReqInput>0</ReqInput>
    <Parent>PRM_SaveQueryResult</Parent>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_LogRowsToDisplay">
    <Desc>Number of rows to write to results file</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>1073741824</Max>
    <Value>10</Value>
    <Unit>Rows</Unit>
    <ReqInput>1</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>PRM_LogDisplayResults</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter>HowMany</OldParameter>
  </Param>
  <Param name="PRM_AppendResultFile">
    <Desc>Append to results file?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>ynYN</Range>
    <Value>y</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>PRM_LogDisplayResults</Parent>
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

<AdvanceConfig>
  <EventOp>
    <SupprTime uselast="1">1200</SupprTime>
    <OccurCnt nCount="1" nInterval="1">0</OccurCnt>
  </EventOp>
  <DataOp>
    <CollectIter>1</CollectIter>
    <CollectUponEvt pauseonevtstop="0">0</CollectUponEvt>
    <CollectDetail>1</CollectDetail>
    <NoArchiveDetail>0</NoArchiveDetail>
    <ReportArchive>0</ReportArchive>
  </DataOp>
</AdvanceConfig>

<ScriptDef>
  <Script language="BasicScript">
<![CDATA[
'### Please do not remove the following comments.
'### Version string added by setQMLVersion.exe during build process.
'### Copyright (c) 2013 NetIQ Corporation. All rights reserved.
'### VERSION: 9.18.0803.001

'###
'### Filename:  SQL_RunSql.qml
'### Branch:    main
'### $Revision: #1 $
'###

Const cstrKSType					As String	= "SQL Execution"
Const cstrKSName					As String	= "SQL_RunSQL"					'Note: This constant is used primarily for Analysis Center identification of data streams from this KS.  Refer to the KS development documentation before changing.
Const cstrApplicationName			As String	= "SQL"							'Note: This constant is used primarily for Analysis Center identification of data streams from this KS.  Refer to the KS development documentation before changing.
Const cstrACType					As String	= "SQL General"
Const cstrDataLegend				As String	= "SQL Statement Ran"
Const cstrGUID						As String	= "{BA75F5BB-E4AD-4d63-9197-D05D80146FE3}"
Const cstrTic						As String	= "'"
Const cstrQuo						As String	= """"
Const cstrSQLServer					As String	= "SQLT_Server = "
Const DB_SEC_E_AUTH_FAILED			As Long		= -2147217843
Const MIN_MO_VER_FOR_FAILOVER 			As String 	= "7.5.1.0"
Const cstKSShortName 				As String	= "RunSql"

Type typeServerInfo
	strServerName					As String
	strObjName						As String
	strFullObjName						As String
	strObjID						As String
	strCluster						As String
	strSQLVersion					As String
	strPassword						As String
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
Dim gobjSQLMO						As Object
Dim gtsiServerInfo()				As typeServerInfo
Dim glngServerCount					As Long
Dim gbDeleteFileAfterEvent			As Boolean
Dim gbInitializeFail				As Boolean
Dim glngColumnNumber				As Long
Dim gstrColumnName					As String
Dim gstrAgentVersion				As String
Dim UserName					As String
Private g_blnUseFailoverAPI 			As Boolean
Private g_strResname 				As String

Function CompVal( _
  Str1, _
  Str2)
  
	Dim item1
	Dim item2
	Dim nCount1
	Dim nCount2
	Dim i
	
	nCount1 = ItemCount(Str1, ".")
	nCount2 = ItemCount(Str2, ".")

	CompVal = 0
	i = 1
	While (i <= nCount1 Or i <= nCount2)
		If (i > nCount1) Then
			item1 = "0"
		Else
			item1 = Item$(Str1,i,,".")
		End If
		If (i > nCount2) Then
			item2 = "0"
		Else
			item2 = Item$(Str2,i,,".")
		End If
		If CLng(item1) > Clng(item2) Then
			CompVal = 1
			Exit Function
		Elseif clng(item1) < clng(item2) Then			
			CompVal = 2
			Exit Function
		End If
		i = i+1
	Wend

End Function

Function ConvertYNtoBool(strYN As String) As Boolean
  Select Case LCase(strYN)
      Case "y"
          ConvertYNtoBool = True
      Case Else
          ConvertYNtoBool = False
  End Select
End Function

Function BuildDynamicLegend( _
  Byval strStaticDescription   As String, _
  Byval strDynamicDescription  As String, _
  Byval strOriginKsName        As String, _
  Byval strApplication         As String, _
  Byval strObjectTypeAndName   As String, _
  Byval strUnits               As string, _
  Byval strFullPath            As string, _
  Byval strFullPathDelimiter   As string _    
  ) As String

  Dim strDynamicLegendXML  As String
  Dim strVersion           As String

  Set objDynamicLegend = Nothing
  strDynamicLegendXML = ""
  
  MCVersion "NQACUtil.dll", strVersion
  
  If (strVersion <> "") Then
	    Set objDynamicLegend = CreateObject("NQACUtil.NQDynamicLegend")
	    
	    If (Err.Number = 0) Then
	        objDynamicLegend.Initialize _
	            strStaticDescription, _
	            strDynamicDescription, _
	            strOriginKsName, _
	            strApplication, _
	            strObjectTypeAndName, _
	            strUnits, _
	            strFullPath, _
	            strFullPathDelimiter
	            
	        strDynamicLegendXML = objDynamicLegend.AsXML()
	    End If
  End If

  BuildDynamicLegend = strDynamicLegendXML

End Function

Sub GetOSDetails(ByRef nOSMajor As Integer, _
               Byref nOSMinor As Integer)                 
           
  Dim strShortMsg As String
  Dim strDetailMessage As String
  Dim strProgID As String
  Dim objNT As Object
  Dim longmsg$
  Dim rc&, OSMajorVer&, OSMinorVer&, BuildNum&, PlatformId&, CSDVer$, SPMajorVer&, SPMinorVer&, SuiteMask&, ProductType&, Reserved&
       
  On Error Resume Next
  Err.Clear
  strProgID = MyGetProgID("NetIQAgent.NT")
	Set objNT = CreateObject(strProgID) 
	If Err.Number <> 0 Then
			strShortMsg = "Unable to initiate NT object"
			strDetailMessage = "Unable to use COM object NetIQAgent.NT. Error was:" & eblf & eblf & Err.Description
			MSActions PRM_KSERR, _
         			  strShortMsg, _
         			  AKPID, _
         			  g_strResname, _
         			  strDetailMessage	  	 
			Err.Clear
			On Error Goto 0			
			Exit Sub
	End If
	
  rc = objNT.OSVersionInfo(OSMajorVer, OSMinorVer, BuildNum, PlatformId, CSDVer, SPMajorVer, SPMinorVer, SuiteMask, ProductType, Reserved, longmsg)
  If rc <> 0 Or Err.Number <> 0 Then             
         strShortMsg = "Error - Failed to get OS version information"          
         strDetailMessage = "An error occurred while attempting to get OS version information on this Windows computer." & eblf & _
                            "Agent computer " & GetMachName() & " is not running a supported version of Microsoft " & eblf & _
                            "Windows, or the AppManager for Windows managed object is not installed on this " & eblf & _
                            "agent computer." & eblf & eblf & Err.Description    
         MSActions PRM_KSERR, _
         			 strShortMsg, _
         			 AKPID, _
         			 g_strResname, _
         			 strDetailMessage 
         Err.Clear
		   On Error Goto 0
		   Set objNT = Nothing			
		   Exit Sub                                                          
  End If
  On Error Goto 0
                       
  ' Set values to return
  nOSMajor = CInt(OSMajorVer)
  nOSMinor = CInt(OSMinorVer)  
  Set objNT = Nothing
                             
End Sub

Function UseClusterFailoverAPI()

    Dim osmajorVer As Integer
    Dim osminorVer As Integer      
    Dim strShortMsg As String 
    Dim strDetailMessage As String
    
    UseClusterFailoverAPI = False
    
    GetOSDetails osmajorVer, osminorVer     
    
    If (osmajorVer > 6 Or (osmajorVer  = 6 And osminorVer >= 2)) Then 
        If (CompVal(version, MIN_MO_VER_FOR_FAILOVER) = 2) Then                             
        	  strShortMsg = "Backlevel managed object not supported for this knowledge script."         
            strDetailMessage = "This version of " & cstKSShortName & " job cannot be run against a " & eblf & _
                      "SQL virtual server on Microsoft Windows Server 2012 and above unless the agent computer is running " & eblf & _
                      "version " & MIN_MO_VER_FOR_FAILOVER & " or later of AppManager for Microsoft SQL Server. Agent computer " & eblf & _
                      GetMachName() & " is running version " & version & "."                  
            MSActions PRM_KSERR, _
                      strShortMsg, _
                      AKPID, _
                      g_strResname, _
                      strDetailMessage
            MCAbort g_strResname, strDetailMessage                                                 
        Else
            UseClusterFailoverAPI = True
        End If  
    End If                      

End Function

Function IAmCluster()
	If g_blnUseFailoverAPI Then 
		IAmCluster = gobjSQLMO.IsClusterMachine
	Else 
		Dim objDummy
		On Error Resume Next
		Set objDummy = CreateObject("MSCluster.Cluster")
		IAmCluster = Err.Number = 0
		Set objDummy = Nothing
		Err.clear
		On Error Goto 0	
	End If			
End Function

Function GetOwnerNode( _
  Byval objCluster, _
  strGroup)
  
	Dim objGroup
	Dim strName
	
	On Error Resume Next
	
	Set objGroup = objCluster.ResourceGroups.Item(strGroup).OwnerNode
	
	strName = objGroup.Name
	GetOwnerNode = strName
	
	Set objGroup = Nothing
	
	On Error Goto 0

End Function

Sub GetVirtualServers( _
  Byval strMe, _
  Byref strNodes)
  
	Dim objCluster
	Dim objGroup
	Dim strGroup
	Dim strOwner
	Dim objRes
	Dim objProp
	Dim objResource
	Dim ix
	Dim ix1
	Dim ix2
		
	On Error Resume Next
	
	Set objCluster = CreateObject("MSCluster.Cluster")
	
	If Err.Number <> 0 Then
		Err.Clear
		On Error Goto 0
		Exit Sub
	End If
	
	objCluster.Open ""

	If Err.Number <> 0 Then
		Err.Clear
		On Error Goto 0
		Exit Sub
	End If
	
	For ix = 1 To objCluster.ResourceGroups.count 
		Set objGroup = objCluster.ResourceGroups.item(ix)
		strGroup = objGroup.Name
		strOwner = GetOwnerNode(objCluster, strGroup)
		Set objResources = objGroup.Resources
		If UCase(strOwner) = UCase(strMe) Then	' If this nodes owns the group...		
			For ix1 = 1 To objResources.count 
				Set objRes = objResources.item(ix1)
				If UCase(objRes.TypeName) = "NETWORK NAME" Then
					For ix2 = 1 To objRes.PrivateProperties.count 
						Set objProp = objRes.PrivateProperties.item(ix2)
						If UCase(objProp.Name) = "NAME" Then
							strNodes = strNodes & "," & objProp.Value
						End If
						Set objProp = Nothing
					Next
				End If	
				Set objRes = Nothing
			Next
		End If
		Set objResource	= Nothing
		Set objGroup = Nothing
	Next

	Set objCluster = Nothing


End Sub

Function GetVSNodes()
	Dim bRet
	Dim strNodes
	Dim strMe
	Dim prodType As String
 	Dim agentVer As String
	Dim installDir As String

	GetAgentInfo prodType, agentVer, installDir
	If CompVal(agentVer, "7.0.25142") = 2 Then
		strMe = GetMachName()
	Else
		strMe = GetFullMachName()
	End If
	strNodes = strMe
	
	If IAmCluster Then
		If g_blnUseFailoverAPI Then 
			Dim strErrorMsg As String
			Dim strSQLServers As String
			strErrorMsg = gobjSQLMO.GetSQLVirtualServers(strMe, strSQLServers)
			If strErrorMsg <> "" Then 
				Dim strShortMsg	As String			
				strShortMsg = "Failed to retrieve list of SQL virtual servers details"
				MSActions PRM_KSERR, _
                        strShortMsg, _
                        AKPID, _
                        g_strResname, _
                        strErrorMsg
			End If
			strNodes = strMe & strSQLServers					
		Else	
			GetVirtualServers strMe, strNodes
		End If
	End If
	
	GetVSNodes = strNodes		
End Function

Function IOwnNode(_
	Byval strNode As String) As Boolean

	Dim strServer As String
	Dim strNodes As String
	Dim I As Long
	Dim bFound As Boolean
	Dim strSrv As String
	Dim lngRet As Long
	Dim strIP As String
	Dim varIP As Variant
	Dim NQWinExt As Object
		
	Set NQWinExt = CreateObject("NetIQAgent.NQWinExt")
	bFound = False
	
	If Instr(strNode, "\") > 0 Then
		strServer = Item$(strNode, 1,, "\")
	Else
		strServer = strNode
	End If
	
	strNodes = GetVSNodes()
	'QT "Checking VSNode: " & strServer & " against: " & strNodes
	
	If strNodes = "" Then Exit Function
	
	For I = 1 To ItemCount(strNodes, ",")
		strSrv = UCase$(Item$(strNodes, I,, ","))

              If IsNumeric( Item$(strSrv, 1,,".") ) Then  'IP Address
		lngRet = NQWinExt.nqGetIPAddr(strSrv, varIP)
			strIP = Cstr(varIP)
			
			If instr(strIP, strServer) > 0 Then
				bFound = True
				Exit For
			End If

	Else  ' Qualified domain like machine.something.domain.com

			strServer = Item$(strServer, 1,,".")

		If strSrv = UCase$(strServer) Then
				bFound = True
				Exit For
			End If
		
		End If
		
	Next
	
	IOwnNode = bFound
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
  Dim lngMessageType	As Long
  Dim strSeparator	As String
  Dim lngDeleteFile	As Long
		
	If ConvertYNtoBool(strDoEvent) Then
		lngMessageType	= 0
		lngDeleteFile	= 0
		
		On Error Resume Next
			If FileExists(strDetailMessage) Then
				If Not Err.Number = 0 Then
		    		lngMessageType = 0
		    	Else
		    		lngMessageType = 1

	    			If CBool(bDeleteFile) Then
		    			lngDeleteFile = 1
		    		End If
				End If
			End If
		On Error Goto 0

		If Len(strEventType) = 0 Then
			strSeparator = ""
		Else
			strSeparator = ": "
		End If

		CreateEvent intSev, strEventType & strSeparator & strShortMessage, strAction, strResourceName, 0.0, strDetailMessage, "", 0, lngMessageType, lngDeleteFile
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
				If Err.Number = 0 Then
					Do While Not EOF(lngFileNum)
						If Err.Number = 0 Then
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
	strDetailMessage As String, strResourceName As String, strServerName As String, strFullObj As string, Optional bDeleteFile As Variant)

  Dim lngMessageType				As Long
  Dim strSeparator				As String
  Dim lngDeleteFile				As Long
	Dim strDynamicLegendXML			As String
	Dim strXMLSchema				As String
	Dim strStreamID					As String

  If ConvertYNtoBool(strDoData) Then
	    If Len(strLegend) = 0 Then
	        strLegend 				= strStreamID
	    End If

		lngMessageType				= 0
		lngDeleteFile				= 0

	    On Error Resume Next
		    If FileExists(strDetailMessage) Then
		    	If Not Err.Number = 0 Then
		    		lngMessageType = 0
		    	Else
	    			lngMessageType = 1

	    			If CBool(bDeleteFile) Then
		    			lngDeleteFile = 1
		    		End If
		    	End If
		    End If
		On Error Goto 0

		If Len(strDataType) = 0 Then
			strSeparator 			= ""
		Else
			strSeparator 			= " "
		End If

              'strDynamicLegendXML = GetDynamicLegendXML(cstrKSName, cstrApplicationName, cstrACType, strResourceName, strObjectInfo, "", "", strDescription, strUnit)
              'strXMLSchema = GetSchemaXML(strDetailMessage)
		strLegend = strDataType & strSeparator & strLegend
		'strLegend = strDataType & "@" & strServerName
  	strStreamID = strServerName & ":" & strFullObj
  	        
  	    

              strDynamicLegendXML = BuildDynamicLegend( _
	                                     "SQL Server RunSql", strServerName, "SQL_RunSQL", _
                                           "SQL", "SQLT_Server = SQL Server:" & strServerName, "#", strFullObj, ":")
		CreateData strStreamID, strLegend, strDynamicLegendXML, strResourceName, dblDataPoint, strDetailMessage, lngMessageType, strXMLSchema,,,, lngDeleteFile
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
	
	strDescription	= Replace(strDescription, "&", "&amp;")
	strDescription	= Replace(strDescription, "<", "&lt;")
	strDescription	= Replace(strDescription, ">", "&gt;")
	strDescription	= Replace(strDescription, cstrTic ,"&apos;")
	strDescription	= Replace(strDescription, cstrQuo,"&quot;")
	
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
		arystrRows(I).strData			= ""
		arystrRows(I).strStyle			= ""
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
			strValue	= Replace(strValue, "<", "&lt;")
			strValue	= Replace(strValue, ">", "&gt;")
			strValue	= Replace(strValue, cstrTic ,"&apos;")
			strValue	= Replace(strValue, cstrQuo,"&quot;")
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


Function DeleteFile(Byval strFileName As String, Byref strErrorMessage As String) As Boolean
	Dim lngAttr As Long

	On Error Resume Next
		If Len(strFileName) > 0 Then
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
		End If
	On Error Goto 0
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


' Extract server name, object name and object id
Function ParseObjectType(lngServerNum As Long, lngObjNum As Long, lngObjIDNum As Long, strErrorMessage As String) As Boolean
	Dim I					As Long
	Dim strFullObject		As String

	On Error GoTo ErrorParseObjectType

	For I = 1 To glngServerCount
		strFullObject							= Item$(SQLT_Server, 	I,, 			",")
		gtsiServerInfo(I - 1).strServerName		= Item$(strFullObject, 	lngServerNum,, 	":")
		gtsiServerInfo(I - 1).strObjName		= Item$(strFullObject, 	lngObjNum,, 	":")
		gtsiServerInfo(I - 1).strFullObjName		= strFullObject
		gtsiServerInfo(I - 1).strObjID			= Item$(strFullObject, 	lngObjIDNum,, 	":")
		gtsiServerInfo(I - 1).strSQLVersion		= Item$(Detail_2, 		I,, 			",")
		gtsiServerInfo(I - 1).strCluster		= Item$(Detail_8, 		I,, 			",")

		If Not InStr(gtsiServerInfo(I - 1).strServerName, "\") = 0 Then
			gtsiServerInfo(I - 1).strServerName	= Item$(gtsiServerInfo(I - 1).strServerName, 1, 1, "\")
		End If

     
	'gtsiServerInfo(I - 1).strServerName & ebCrLf & _
	'gtsiServerInfo(I - 1).strObjName & ebCrLf & _
	'gtsiServerInfo(I - 1).strObjID & ebCrLf & _
	'gtsiServerInfo(I - 1).strSQLVersion & ebCrLf & _
	'gtsiServerInfo(I - 1).strCluster & ebCrLf

	Next I

	ParseObjectType = True
	strErrorMessage	= ""
	Exit Function

ErrorParseObjectType:
	ParseObjectType = False
	strErrorMessage	= Err.Description
End Function


Function MyGetProgID (strProgID As String) As String
	Dim strVersion As String

	MCVersion "netiqmc.exe", strVersion

	gstrAgentVersion = strVersion
	If strVersion < "3.0" Then
		MyGetProgID = strProgID
	Else
		MyGetProgID = MCGetMOID(strProgID, AppManID)
	End If
End Function


Function ReadEntireFile(strFileName As String, Byref strFileContents As String, Byref strErrorMessage As String) As Boolean
	Dim lngFileNumber As Long

	On Error Resume Next

	If FileExists(strFileName) Then
		Err.Clear

		lngFileNumber = FreeFile

		Open strFileName For Input As #lngFileNumber
			strFileContents = Input$(FileLen(strFileName), #lngFileNumber)
		Close #lngFileNumber

		If Err.Number = 0 Then
			ReadEntireFile = True
		Else
			strErrorMessage	= Err.Description
			ReadEntireFile	= False
		End If
	Else
		strErrorMessage	= Err.Description
		ReadEntireFile	= False
	End If
	On Error Goto 0
End Function


Function RemoveFileExtention(strFileName As String) As String
	Dim I As Long

	I = ItemCount(strFileName, ".")

	If I > 0 Then
		RemoveFileExtention = Item$(strFileName, 1, I - 1)
	Else
		RemoveFileExtention = strFileName
	End If
End Function


Function TruncateString(strString As String, lngLength As Long) As String
	If Len(strString) > lngLength Then
		TruncateString = Mid$(strString, 1, lngLength) & "..."
	Else
		TruncateString = strString
	End If
End Function


Function HashStringToLong(strString As String) As Long
	Dim lngHash	As Long
	Dim I		As Long

	For I = 1 To Len(strString)
		lngHash =+ Asc(Mid$(strString, I, 1))
	Next I

	lngHash = lngHash * Len(strString)

	HashStringToLong = lngHash
End Function


Function GetSQLServerName(ServerName As String, InstanceName As String) As String
	If Len(InstanceName) > 0 Then
		GetSQLServerName = ServerName & "\" & InstanceName
	Else
		GetSQLServerName = ServerName
	End If
End Function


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


Function ConvertRecordSetToXML(Byref adoRS As Object, strSQLCommand As String, lngRowsToDisplay As Long) As String
	Dim arystrColumns()				As String
	Dim strDetailMessage			As String
	Dim strTitle					As String
	Dim strDescription				As String
	Dim I							As Long
	Dim J							As Long
	Dim arystrRows()				As typeXMLRowData
	Dim lngRowCount					As Long
	Dim iPos						As Long
	
	strTitle						= "SQL Query/Command Result"
	strDescription					= "First " & CStr(lngRowsToDisplay) & " rows from: " & strSQLCommand

	For I = 0 To adoRS.Fields.Count - 1
		AddXMLColumn				arystrColumns, adoRS.Fields(I).Name, ""
	Next I

	BuildXMLHeader					strDetailMessage, True
	BuildXMLTableDefinition 		strTitle, cstrGUID, strDescription, arystrColumns, False, strDetailMessage, True

	adoRS.MoveFirst

	If lngRowsToDisplay = 0 Then
		lngRowCount					= adoRS.RecordCount - 1
	Else
		If lngRowsToDisplay >= adoRS.RecordCount Then
			lngRowCount				= adoRS.RecordCount - 1
		Else
			lngRowCount				= lngRowsToDisplay-1
		End If
	End If

	On Error Resume Next

		Redim arystrRows(adoRS.Fields.Count)		As typeXMLRowData		
		For J = 0 To lngRowCount 
			For I = 0 To adoRS.Fields.Count - 1
				If Not isnull(adoRS.Fields(I).Value) Then
					If (adoRS.Fields(I).Type = 130 Or adoRS.Fields(I).Type = 202) Then
						iPos = Instr(1, adoRS.Fields(I).Value, chr(0))
						If iPos > 0 Then
							'nchar and nvarchar data types return data with a null terminator.
							'This code will find the null terminator and remove it
							'If this is not done VBScript will see the null terminator and truncate the string
							arystrRows(I).strData	= left(adoRS.Fields(I).Value, iPos - 1)
						Else
							arystrRows(I).strData	= adoRS.Fields(I).Value
						End If							
					Else
						arystrRows(I).strData	= adoRS.Fields(I).Value
					End If
				Else
					arystrRows(I).strData = " "
				End If

				If Not Err.Number = 0 Then
					arystrRows(I).strData = " "
					Err.Clear
				End If
			Next I

			BuildXMLRow				arystrRows, strDetailMessage, True, ""
			adoRS.MoveNext
		Next J
	On Error Goto 0

	adoRS.MoveFirst

	CloseXMLTable					strDetailMessage, True
	BuildXMLFooter					strDetailMessage, True

	ConvertRecordSetToXML			= strDetailMessage
End Function


Function ConvertRecordSetToPlainText(Byref adoRS As Object, strServerName As String, strSQLCommand As String, strFileName As String, lngRowsToDisplay As Long) As String

	Dim lngFileNumber				As Long
	Dim strTemp						As String
	Dim strColumns					As String
	Dim strStars					As String
	Dim I							As Long
	Dim J							As Long	
	Dim strFieldValue				As String
	Dim lngRowCount					As Long

	
	lngFileNumber					= FreeFile
	strStars						= "*** "

	If ConvertYNToBool(PRM_AppendResultFile) Then
		Open strFileName For Append As #lngFileNumber
	Else
		Open strFileName For Output As #lngFileNumber
	End If
	


 		On Error Resume Next
			Print					#lngFileNumber, strStars & "Time:          " & Now()						& ebCr
			Print					#lngFileNumber, strStars & "Server:        " & strServerName				& ebCr
			Print					#lngFileNumber, strStars & "Query/Command: " & strSQLCommand				& ebCr
			Print					#lngFileNumber, strStars & "First " & CStr(lngRowsToDisplay) & " rows"	& ebCrLf
			
			If lngRowsToDisplay = 0 Then
				lngRowCount					= adoRS.RecordCount - 1
			Else
				If lngRowsToDisplay >= adoRS.RecordCount Then
					lngRowCount				= adoRS.RecordCount 				
				Else
					lngRowCount				= lngRowsToDisplay
				End If
			End If


			For I = 0 To adoRS.Fields.Count - 1
				strColumns			= AppendString(strColumns, adoRS.Fields(I).Name, ebTab)
			Next I

			Print					#lngFileNumber, strColumns & ebCr

			For J = 0 To lngRowCount - 1
                      
                            
				strTemp	= ebNullString

				For I = 0 To adoRS.Fields.Count - 1
					If IsNull(adoRS.Fields(I).Value) Then
						strFieldValue = "NULL"
					Else
						strFieldValue = adoRS.Fields(I).Value
					End If

					strTemp			= AppendString(strTemp, CStr(strFieldValue), ebTab)
					
				Next I

				Print				#lngFileNumber, strTemp

				adoRS.MoveNext
			Next J

			Print					#lngFileNumber, ebCrLf
 		On Error Goto 0
	Close #lngFileNumber

	adoRS.MoveFirst

	If Err.Number = 0 Then
		ConvertRecordSetToPlainText = strFileName
	Else
		ConvertRecordSetToPlainText = ""
	End If

End Function


Function GetSummaryOfResultsInXML(adoRS As Object, strSQLCommand As String) As String
	Dim arystrColumns()				As String
	Dim strDetailMessage			As String
	Dim strTitle					As String
	Dim strDescription				As String
	Dim arystrRows(1)				As typeXMLRowData
	
	
	strTitle						= "SQL Query/Command Result Summary"
	strDescription					= "Summary of results from: " & strSQLCommand

	AddXMLColumn					arystrColumns, "Query/Command", gstrNQCommon.ACName
	AddXMLColumn					arystrColumns, "Return Row Count", gstrNQCommon.ACValue
	BuildXMLHeader					strDetailMessage, True
	BuildXMLTableDefinition 		strTitle, cstrGUID, strDescription, arystrColumns, False, strDetailMessage, True

	arystrRows(0).strData			= strSQLCommand
	arystrRows(1).strData			= CStr(adoRS.RecordCount)
	BuildXMLRow						arystrRows, strDetailMessage, True, ""

	arystrRows(0).strData			= "Upper Threshold"
	arystrRows(1).strData			= CStr(PRM_ThresholdUpper)
	AddFooterRow					arystrRows, strDetailMessage, gstrNQCommon.ColorTableFooter

	arystrRows(0).strData			= "Lower Threshold"
	arystrRows(1).strData			= CStr(PRM_ThresholdLower)
	AddFooterRow					arystrRows, strDetailMessage, gstrNQCommon.ColorTableFooter

	CloseXMLTable					strDetailMessage, True
	BuildXMLFooter					strDetailMessage, True

	GetSummaryOfResultsInXML		= strDetailMessage
End Function


Function InitializeOnce(strShortMessage As String, strDetailMessage As String) As Boolean
	'Only things that need one value assignment/initialization should be processed here.
	'Only elements that cannot generate run-time errors should also be processed here.
	'Examples include setting up Resource Objects for treeview icon notification of events.

	Dim strProgID					As String
	Dim lngRetVal					As Long
	Dim strErrorMessage				As String
	Dim I							As Long
	Dim strSQLServerName			As String
	Dim strAuthErr					As String
	Dim strResourceName			As String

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

	'First, let's validate the parameters
	If PRM_SQLCommandChoice = "File" Then
		If Len(PRM_SQLScript) = 0 Then
			strShortMessage			= "Parameter validation failed"
			strDetailMessage		= "If you check the option to " & cstrQuo & "Load SQL script" & cstrQuo & ebCrLf & _
										"then you must enter a valid path for the" & ebCrLf & _
										cstrQuo & "SQL Script file (full path)" & cstrQuo & " parameter."
			InitializeOnce			= False
			Exit Function
		Else
			If Not FileExists(PRM_SQLScript) Then
				strShortMessage		= "Parameter validation failed"
				strDetailMessage	= "The " & cstrQuo & "SQL Script file (full path)" & cstrQuo & ebCrLf & _
										"does not specify a valid file.  The file does not exist."
				InitializeOnce		= False
				Exit Function
			End If
		End If
	End If

	strShortMessage					= "Failed to create SQL Server Managed Object"
	strDetailMessage				= "Unable to create a connection to the SQL Server Managed Object." & ebCrLf & _
									  "Ensure that the Managed Object is installed and registered."
	strProgID						= MyGetProgID("NetiQAgent.SQL")
	Set gobjSQLMO					= CreateObject(strProgID)

	If Not Err.Number = 0 Then
		InitializeOnce				= False
		Exit Function
	End If

	'We need to parse the object types to determine what SQL server(s) this job is dropped onto.
	glngServerCount					= ItemCount(SQLT_Server, ",")

	Redim gtsiServerInfo(glngServerCount) As typeServerInfo

	If Not ParseObjectType(2, 2, 3, strErrorMessage) Then
		strShortMessage				= "Failed to determine which objects the job was dropped on to"
		strDetailMessage			= strErrorMessage
		InitializeOnce				= False
		Exit Function
	End If
	UserName = PRM_SQLUser
	For I = 0 To UBound(gtsiServerInfo) - 1
	    If Not Left$(gtsiServerInfo(I).strSQLVersion, 1) = "6" Then
			lngRetVal				= GetContextEx("label", "sql$" & gtsiServerInfo(I).strObjName, "sub-label", UserName, "val1", gtsiServerInfo(I).strPassword)
	
			strResourceName = "SQLT_Server = #" & gtsiServerInfo(I).strObjID & ":" & gtsiServerInfo(I).strFullObjName			
	
			If UserName <> "" And gtsiServerInfo(I).strPassword = "" Then
		    	strAuthErr = "Warning - Unable to retrieve a password for" 
				
		    	strAuthErr = strAuthErr & "SQL login " & UserName & ", so attempting to use Windows" 
				strAuthErr = strAuthErr & "authentication."
				MSActions 14, "SQL authentication failed for @" & gtsiServerInfo(I).strObjName, AKPID, strResourceName, strAuthErr
		        UserName = ""
		   End If 
		End If

	Next I

	Select Case PRM_ThresholdType
		Case "Number of rows returned"
			glngColumnNumber		= 0
			gstrColumnName			= ""
		Case "Value in column number"
			If Not PRM_ColumnNumber > -1 Then
				strShortMessage		= "Invalid job configuration"
				strDetailMessage	= "The Threshold type parameter was set to " & cstrQuo & PRM_ThresholdType & cstrQuo & ebCrLf & _
										"but the " & cstrQuo & "Column number" & cstrQuo & " parameter was left as 0 (zero)." & ebCrLf & _
										"You must provide a non-zero value for the " & cstrQuo & "Column number" & cstrQuo & " parameter."
				InitializeOnce		= False
				Exit Function
			End If

			glngColumnNumber		= PRM_ColumnNumber
			gstrColumnName			= ""
		Case "Value in column name"
			If Not Len(PRM_ColumnName) > 0 Then
				strShortMessage		= "Invalid job configuration"
				strDetailMessage	= "The Threshold type parameter was set to " & cstrQuo & PRM_ThresholdType & cstrQuo & ebCrLf & _
										"but the " & cstrQuo & "Column name" & cstrQuo & " parameter was left blank." & ebCrLf & _
										"You must provide a value for the " & cstrQuo & "Column name" & cstrQuo & " parameter."
				InitializeOnce		= False
				Exit Function
			End If

			glngColumnNumber		= 0
			gstrColumnName			= PRM_ColumnName
	End Select

	If ConvertYNToBool(PRM_Data) Then
		gbDeleteFileAfterEvent		= False
	Else
		gbDeleteFileAfterEvent		= True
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
	Dim strShortMessage			As String
 	Dim strDetailMessage		As String

	On Error Resume Next

	'We need to perform one-time initialization if this is the first iteration of this job OR if the one-time initialization failed on the last iteration.
	If IterationCount() = 1 Or gbInitializeFail Then
		If Not InitializeOnce(strShortMessage, strDetailMessage) Then
			Initialize			= False
			gbInitializeFail	= True
			DoEvent "y", "Job Failure", strShortMessage, strDetailMessage, PRM_SeverityFail, "AKP_NULL", ""
			Exit Function
		End If	
		g_strResname = "SQLT_Server = #" & gtsiServerInfo(1).strObjID & ":" & gtsiServerInfo(1).strFullObjName			
		g_blnUseFailoverAPI = UseClusterFailoverAPI
	End If

	'Now that we have successfully completed all the one-time initialization, let's proceed with the remaining initialization...
	'...

	On Error Goto 0
	gbInitializeFail	= False
	Initialize			= True
End Function


Sub Main()
	Dim adoRec				As Object
	Dim varErrorCode		As Variant
	Dim varErrorMessage		As Variant
	Dim I					As Long
 	Dim bSQLCommandInvalid	As Boolean
 	Dim bFoundSQLCMD		As Boolean
 	Dim bInvalidColumnType  As Boolean
 	Dim bColumnOutOfRange   As Boolean
	Dim strResourceName		As String
	Dim strLogResults		As String
	Dim strEventDetails		As String
	Dim strDataDetails		As String
	Dim strSQLCommand		As String
	Dim strDataLegend		As String
	Dim strDataStreamID		As String
	Dim strInfoMessage		As String
	Dim dblReturnValue		As Double
	Dim strUnits			As String
	Dim strDetailMessage	As String
	Dim strFullObj          As string
	Dim strErrorMessage     As string
  Dim	ErrorMessage        As string
  Dim	ErrorCode           As variant    
	
		
	Dim	columnIndex   		As string
	Dim strDuplicate	 	As string
	Dim ICnt As Long
	Dim ix As Long

	Dim bComLine As Boolean ' added for single with ;
	bComLine	= FALSE

	Dim strSqlLineAvbl As Boolean
	
	Dim iCount As Integer

	Dim g_objs As string
	Dim strFile As String

	'We need to re-initialize the script on each iteration of the job.
	If Initialize() Then
		'Here is where the logic of the KS is located.
		'This section should only contain a basic outline of what the KS does.
		'The actual "work" should be done in Subs and/or Functions.
		'...

		If PRM_SQLCommandChoice = "File" Then			
	  		If Not ReadEntireFile(PRM_SQLScript, strSQLCommand, strErrorMessage) Then
				DoEvent "y", "Job Failure", "Unable to read SQL script file", strErrorMessage, PRM_SeverityFail, AKPID, ""
	  		Else
				bFoundSQLCMD	= True				
				bComLine = FALSE
	  		End If
		Else
			If Len(PRM_SQLCMD) > 0 Then
				strSQLCommand	= PRM_SQLCMD
				bFoundSQLCMD	= True
				bComLine	=TRUE 
			End If
		End If
		
		
 		Dim iQCnt As Integer	
 		
	
		If bFoundSQLCMD Then
			strDuplicate =  strSQLCommand ' Multiple Instance support ENG134873
			
			For I = 0 To glngServerCount - 1
		
				strResourceName = "SQLT_Server = #" & gtsiServerInfo(I).strObjID & ":" & gtsiServerInfo(I).strFullObjName
				strFullObj = "SQL Server:" &  gtsiServerInfo(I).strObjName & ":" & gtsiServerInfo(I).strObjID
				bInvalidColumnType = False
				bColumnOutOfRange = False
				'
				'Fixed for ENG134873-- Support for Multiple queries
				'Error Solved by parsing file delimited ; and sending to individual query to RunSQL4 function
				' 
			
				If (bComLine = FALSE) Then
			 		ICnt = ItemCount(strDuplicate, ";")
			 	Else 
			 		ICnt = 1 ' added for single query
			 	End If
			 		
		 		
		 		
				If IOwnNode(gtsiServerInfo(I).strObjName) Then

			        ErrorMessage = gobjSQLMO.IsServerAlive(gtsiServerInfo(I).strObjName,ErrorCode)
			        qtrace "ErrorCode = " & ErrorCode & " Error Message = " & ErrorMessage
			        If ErrorCode = -1 Then
			           CreateEvent 5, "Database(s) not accessible @" & gtsiServerInfo(I).strServerName, AKPID, strResourceName, 0, ErrorMessage, "", 0, FALSE, FALSE
                  Else
					    For iQCnt = 1 To ICnt 
		
						    If (bComLine = FALSE) Then
							    g_objs    = Item$(strDuplicate,iQCnt,,  ";")
							    strSQLCommand = g_objs
	   						
						    End If
						  
						
						
						    Err.Clear
		
						    On Error Resume Next
						 	Dim shortMsg : shortMsg = "Database Info @" & gtsiServerInfo(I).strServerName
						 	Dim detailMsg : detailMsg = "gtsiServerInfo(I).strObjName: " & gtsiServerInfo(I).strObjName & vbCrLf _
						 								 &  "UserName: " & Username & vbCrLf _
						 								 &  "gtsiServerInfo(I).strPassword: " & gtsiServerInfo(I).strPassword & vbCrLf _
						 								 & "strSQLCommand: " & strSQLCommand
						 								 

						     CreateEvent 5, shortMsg , AKPID, strResourceName, 0, detailMsg, "", 0, FALSE, FALSE


						
						    Set adoRec = gobjSQLMO.RunSqlValue4(gtsiServerInfo(I).strObjName, UserName, gtsiServerInfo(I).strPassword, strSQLCommand, glngColumnNumber, _
													    gstrColumnName, 0, PRM_SQLScript, varErrorCode, varErrorMessage)
		
						    If Not Err.Number = 0 Or Not varErrorCode = 0 Then
		
							    If Err.Number = 423 Then
								    strDetailMessage = "This version of this KS is only supported on" & ebCrLf & _
													    "AppManager 5.0.1 and higher agents, but this agent is" & ebCrLf & _
													    "version " & gstrAgentVersion & ".  If you need to run this KS on older" & ebCrLf & _
													    "agents such as this one, please check in and run the" & ebCrLf & _
													    "version of this KS that shipped with AppManager 5.0.1." & ebCrLf & ebCrLf & _
													    "Please refer to the documentation for this Knowledge" & ebCrLf & _
													    "Script for more information on how to resolve this issue."
							    End If
							    If Err.Number = DB_SEC_E_AUTH_FAILED Then
								    varErrorMessage = "Login failed for user '" & UserName & "'." 
							    End If
		
							    strDetailMessage = AppendString(strDetailMessage, "Error Message: " & varErrorMessage & ebCrLf & _
										    "Error Code: " & Err.Number & ebCrLf & _
										    "MO Error Code: " & CStr(varErrorCode), ebCrLf & ebCrLf)
		
							    DoEvent "y", "Job Failure", "SQL query/command failed", strDetailMessage, PRM_SeverityFail, AKPID, strResourceName
		
						    Else
						
						    
							    If adoRec.BOF And adoRec.EOF Then
								    'This record set is empty we need to get out.
								
								    '196533
								    If ConvertYNtoBool(PRM_EventNoRows) Then
										
									    strDetailMessage = "No data returned while executing query " & ebCrlf & strSQLCommand & ebCrlf
									    DoEvent "y", "Job Failure", "SQL query/command failed", _
											    strDetailMessage & ebCrLf, PRM_SeverityFail, AKPID, strResourceName
								    End If 
								    Goto SkipLoop
							    Else
							
								    If Len(PRM_UsersLegend) > 0 Then
									    strDataLegend = PRM_UsersLegend
									    strDataStreamID	= CStr(HashStringToLong(PRM_UsersLegend))
								    Else
									    strDataLegend	= TruncateString(strSQLCommand, 50) & " results"
									    strDataStreamID	= CStr(HashStringToLong(strSQLCommand))
								    End If
		
		
								    Select Case PRM_ThresholdType
									    Case "Number of rows returned"
										
										    Err.Clear
										    dblReturnValue	= adoRec.RecordCount
										    strUnits		= "rows"
		'
		
									    Case "Value in column number"
		
										    Err.Clear
										    adoRec.MoveFirst
										    If adoRec.Fields.Count < glngColumnNumber + 1 Then
											    'Check to see if the inputted number is in the range of columns
											    bColumnOutOfRange = True
											
										    Else	
	
											    'Is the data type numeric									
											    If isnumeric(adoRec(glngColumnNumber)) Then
											
				    '								dblReturnValue	= adoRec(glngColumnNumber)
												    bInvalidColumnType = False
											    Else
												    bInvalidColumnType = True
											    End If
											    strUnits		= "#"
										    End If
										
										
									    Case "Value in column name"
										    Err.Clear
										    adoRec.MoveFirst
							
										    'Is the data type numeric									
										    If isnumeric(adoRec(gstrColumnName)) Then
											
											    bInvalidColumnType = False
										    Else
											    bInvalidColumnType = True
										    End If
		
										    strUnits		= "#"							
										    adoRec.MoveNext

								    End Select
		
							    End If
							
							    If Not Err.Number = 0 Then
								    DoEvent "y", "Job Failure", "SQL query/command failed", _
										    "Error Message: " & Err.Description & ebCrLf & _
										    "Error Code: " & Err.Number & ebCrLf, PRM_SeverityFail, AKPID, strResourceName
							    Elseif bInvalidColumnType = TRUE Then
								    DoEvent "y", "Job Failure", "SQL query/command failed", _
										    "Error Message: " & ebCrLf & "The column being returned must be numeric." & _ 
										    ebCrLf & "Please see the SQL_RunSql documentation for more additional information. " & ebCrLf & ebCrLf, _ 
										    PRM_SeverityFail, AKPID, strResourceName						
							    Elseif bColumnOutOfRange = TRUE Then
								    DoEvent "y", "Job Failure", "SQL query/command failed", _
										    "Error Message: " & ebCrLf & "Column Number(" & glngColumnNumber & ") is outside the range of returned columns." & _ 
										    ebCrLf & adoRec.Fields.Count & " column(s) were returned. " & _ 
										    ebCrLf & ebCrLf & "For the first column specify 0 as the column number." & ebCrLf & "For the second column specify 1 as the column number, etc. " & ebCrLf, _ 
										    PRM_SeverityFail, AKPID, strResourceName	
								    bColumnOutOfRange = False					
							    Else
							
							     If (PRM_ThresholdType = "Number of rows returned") Then
								 	
								 	    If dblReturnValue > PRM_ThresholdUpper Or dblReturnValue < PRM_ThresholdLower Then
										    If ConvertYNToBool(PRM_IncludeResultsInEventDetails) Then
											    strEventDetails	= ConvertRecordSetToXML(adoRec, strSQLCommand, PRM_EventRowsToDisplay)
										    Else
											    strEventDetails	= GetSummaryOfResultsInXML(adoRec, strSQLCommand)
										    End If
									    End If
									
					
								        If dblReturnValue > PRM_ThresholdUpper Then
									       DoEvent PRM_EventUpper, cstrKSType, "SQL query" & iQCnt & " Return exceeded upper threshold", strEventDetails, PRM_SeverityUpper, AKPID, strResourceName, False
								        End If
								    
									    If dblReturnValue < PRM_ThresholdLower Then
									       DoEvent PRM_EventLower, cstrKSType, "SQL query" &iQCnt & " Return exceeded lower threshold", strEventDetails, PRM_SeverityLower, AKPID, strResourceName, False
									    End If
														
					  		     Else 
														
		    '						If PRM_ThresholdType = "Value in column number" Or PRM_ThresholdType = "Value in column name" Then 
							   	   
							   	       adoRec.MoveFirst
							           For rowIndex = 0 To adoRec.RecordCount-1
                                          If PRM_ThresholdType = "Value in column number" Then
		   	                                   dblReturnValue = adoRec(glngColumnNumber)
 	                                        Else
 	                                    	      dblReturnValue = adoRec(gstrColumnName)
 	                                        End If 
							    			   
									    If dblReturnValue > PRM_ThresholdUpper Or dblReturnValue < PRM_ThresholdLower Then
										    If ConvertYNToBool(PRM_IncludeResultsInEventDetails) Then
											    strEventDetails	= ConvertRecordSetToXML(adoRec, strSQLCommand, PRM_EventRowsToDisplay)
										    Else
											    strEventDetails	= GetSummaryOfResultsInXML(adoRec, strSQLCommand)
										    End If
									    End If
									
									
									       If dblReturnValue > PRM_ThresholdUpper Then
										    DoEvent PRM_EventUpper, cstrKSType, "SQL query" & iQCnt & " Return exceeded upper threshold", strEventDetails, PRM_SeverityUpper, AKPID, strResourceName, False
									    	
									       End If
										    If dblReturnValue < PRM_ThresholdLower Then
										       DoEvent PRM_EventLower, cstrKSType, "SQL query"&iQCnt & " Return exceeded lower threshold", strEventDetails, PRM_SeverityLower, AKPID, strResourceName, False
									        End If
								
									 	    adoRec.MoveNext
						     		     Next 
								    End If 
								
								
								
								    If Len(strErrorMessage) > 0 And ConvertYNToBool(PRM_EventInfoMessages) Then
									    strInfoMessage = "Query/Command:" & ebCrLf & strSQLCommand & ebCrLf & ebCrLf & "SQL Server informational message:" & ebCrLf & strErrorMessage
									    DoEvent PRM_EventInfoMessages, cstrKSType, "SQL Server informational message", strInfoMessage, PRM_SeverityInfoMessages, AKPID, strResourceName, False
							        End If
								
								    If ConvertYNToBool(PRM_Data) Then
									    If ConvertYNToBool(PRM_IncludeResultsInDataDetails) Then
										    strDataDetails	= ConvertRecordSetToXML(adoRec, strSQLCommand, PRM_DataRowsToDisplay)
									    Else
										    strDataDetails	= GetSummaryOfResultsInXML(adoRec, strSQLCommand)
									    End If
									
									
									    DoData PRM_Data, cstrKSType, strDataLegend , strResourceName, CDbl(dblReturnValue), _
									    cstrDataLegend, strUnits, strDataDetails, strResourceName, gtsiServerInfo(I).strObjName, strFullObj, True
									
									
								    End If
								
									    If ConvertYNToBool(PRM_SaveQueryResult) Then
									
									    'ENG178914 Starts here
									    strFile  =	 PRM_QueryResultFile
										
								    If Not FileExists(strFile) Then
									
										    strInfoMessage = "Error: Invalid file path" 
										    strErrorMessage = strFile & " File\Path does not exist, file will be created"
									
										    CreateEvent 5, strInfoMessage, AKPID, strResourceName, 0, strErrorMessage, "", 0, FALSE, FALSE
		
										    On error Resume Next
		 						    End If
								    	
									    'ENG178914 ends here
									
										
									
                   				    adoRec.MoveFirst 							
									    strLogResults = ConvertRecordSetToPlainText(adoRec, gtsiServerInfo(I).strObjName, strSQLCommand, PRM_QueryResultFile, PRM_LogRowsToDisplay)
									    Set adoRec = adoRec.NextRecordset
								    End If
								    If Not DeleteFile(strEventDetails, strErrorMessage) Then
							    	
								    End If
								    If Not DeleteFile(strDataDetails, strErrorMessage) Then
								
								    End If
								
							
						    End If
					    End If
					    SkipLoop:
					    Next iQCnt
			
			        End If ' IsServerAlive()
			    End If
		
			    On Error Goto 0		
					
		    Next I	
					
	    End If
	End If


End Sub
]]>
</Script>
</ScriptDef>

