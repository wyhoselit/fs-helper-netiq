<PROLOGUE>
<![CDATA[

]]>
</PROLOGUE>


<KSID>
  <Type>Regular</Type>
  <Name>PICRD_SQL_FileGroup</Name>
  <Desc>SQL File Group Monitor</Desc>
  <Version>
    <AppManID>9.18.820.011</AppManID>
    <KSVerID>1.0</KSVerID>
  </Version>
  <NeedPWD>0</NeedPWD>
  <AdminOnly>0</AdminOnly>
  <UnixOnly>0</UnixOnly>
  <DataSrcID>0</DataSrcID>
  <Platform>-1</Platform>
  <OptionExplicit>0</OptionExplicit>
</KSID>

<ObjType fullpath="1" dropfolderlist="0" delim="~" styleversion="3">
  <Type name="SQLT_DatabaseF"></Type>
  <Type name="SQLT_DatabaseObj"></Type>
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
  <Desc>SQL File Group Monitor</Desc>
  <Param name="FDR_DbSetting">
    <Desc>Database Setting</Desc>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_Username">
    <Desc>Username</Desc>
    <ReqInput>0</ReqInput>
    <Parent>FDR_DbSetting</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_Password">
    <Desc>Password</Desc>
    <ReqInput>0</ReqInput>
    <I_Type>I_EDIT(1)</I_Type>
    <Parent>FDR_DbSetting</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_PasswdHE">
    <Desc>Password</Desc>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN()</I_Type>
    <Parent>FDR_DbSetting</Parent>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="FDR_MONITOR">
    <Desc>Monitoring Setting</Desc>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="cintTraceLevel">
    <Desc>Tracing Level: Set to 1 for global ks tracing to the mctrace.log, 2 for Event and mctrace.log</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>2</Max>
    <Value>1</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FDR_EVENTS</Parent>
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
'### VERSION: 9.18.820.001
'### Edit by slowhand
Private glngJobID


Private eventMsgShort


Private strEventMsg
Private strDetailMsg
Private strErrorMessage
      



' Turn on QTrace debugging on KS level
Sub NQTrace(strMessage)
  If cintTraceLevel > 0 Then
              NQExt.QTrace "PICRD_SQL_FileGroup - " & strMessage 
     If cintTraceLevel > 1 Then 
		eventMsgShort = "FSRD: "& strMessage
		NQExt.CreateEvent 40, eventMsgShort, AKPID, gstrResourceName, 0.0, eventMsgShort & vbCrlf & "--------" & vbCrlf & settingList, "", 0, 0
	 End If
	
  End If
End Sub


Function MyGetProgID ( progid) 
	
	Dim strVersion

	NQExt.MCVersion "netiqmc.exe", strVersion
	MyGetProgID = NQExt.MCGetMOID (progid,AppManID)
	
End Function


Function GetFileGroup(sqlserver, sqldatabase)
	Dim Connection, Recordset, query , field, strAllFields
	Dim fileGroupList
	Set fileGroupList = CreateObject("System.Collections.SortedList")
	
	Dim sqlconnectionstring
	sqlconnectionstring = "Driver={SQL Server};Server="& sqlserver &";database="& sqldatabase &";uid="& PRM_Username &";pwd=" & PRM_Password
	NQTrace "sqlconnectionstring: " & sqlconnectionstring

	query = "select DF.*, FG.*,(CAST(FILEPROPERTY(DF.[name], 'SpaceUsed')AS int) ) AS [SpaceUsed],DF.name as DFname, FG.name as FileGroup from sys.database_files AS DF RIGHT JOIN sys.filegroups AS FG ON DF.[data_space_id]=FG.[data_space_id]"
	NQTrace "query: " & query


	'Todo: check error and retry
	'Create an instance of the ADO connection and recordset objects
	Set Connection = CreateObject("ADODB.Connection")
	Set Recordset = CreateObject("ADODB.Recordset")
	
	'Open the connection to the database
	Connection.Open sqlconnectionstring
	'Open the recordset object executing the SQL statement and return records
	Recordset.Open query,Connection
	


	'Determine whether there are any records
	If Recordset.EOF Then
	  NQTrace "There are no records to retrieve; Check that you have the correct: " & query
	Else
		'if there are records then loop through the fields
		Do While NOT Recordset.Eof
		  'Dim thisData

			  Dim thisData

			  ' Creates a list.
			  Set thisData = CreateObject("System.Collections.SortedList")
			  thisData.Add "DFName", CStr(Recordset("DFname"))
			  thisData.Add "size", CDbl(Recordset("size"))
			  thisData.Add "SpaceUsed", CDbl(Recordset("SpaceUsed"))
			  thisData.Add "max_size", CDbl(Recordset("max_size"))
			  thisData.Add "growth",  CDbl(Recordset("growth"))
			  thisData.Add  "is_percent_growth",  CStr(Recordset("is_percent_growth"))
			  thisData.Add  "physical_name",  CStr(Recordset("physical_name"))
			  thisData.Add  "FileGroup",  CStr(Recordset("FileGroup"))
			  
			  NQTrace "FileGroup Add " & CStr(Recordset("FileGroup"))
			  
			  
			  'https://gist.github.com/simply-coded/feb68898fad5b900116b479035ab7f05
			If Not fileGroupList.contains(CStr(Recordset("FileGroup"))) Then
			  ' wscript.echo "fileGroupList.Add : ",  thisKey
			  Dim thisGroup

			  ' Creates a list.
			  Set thisGroup = CreateObject("System.Collections.ArrayList")
			  thisGroup.Add thisData
			  fileGroupList.Add CStr(Recordset("FileGroup")) , thisGroup
			Else

			  ' wscript.echo "fileGroupList.Modified : ",  Recordset("FileGroup"), Recordset("DFname")

			  fileGroupList.Item(CStr(Recordset("FileGroup"))).add thisData
			End If
		  Recordset.MoveNext
		Loop
	End If 'If Recordset.EOF Then
	
	'Close the connection and recordset objects to free up resources
	Recordset.Close
	Set Recordset=nothing
	Connection.Close
	Set Connection=nothing
	
	NQTrace "GetFileGroup: fileGroupList.Count: " & fileGroupList.Count

	Set GetFileGroup =  fileGroupList
	
End Function



Function CheckFileGroup()



'		NQTrace "PRM_Username: "& PRM_Username
'		NQTrace "PRM_Password: "& PRM_Password
'		NQTrace "PRM_PasswdHE: "& PRM_PasswdHE

 
      NQTrace "SQLT_DatabaseF: " & SQLT_DatabaseF
'SQLT_DatabaseF: SQL Server:VM89N010:Databases:170
'resname = "SQLT_Server = SQL Server:" & strSQLServer
	
      NQTrace "SQLT_DatabaseObj: " & SQLT_DatabaseObj
'SQLT_DatabaseObj: SQL Server:VM89N010:Databases:master:171~SQL Server:VM89N010:Databases:tempdb:172~SQL Server:VM89N010:Databases:model:173~SQL Server:VM89N010:Databases:msdb:174~SQL Server:VM89N010:Databases:ReportServer:175~SQL Server:VM89N010:Databases:ReportServerTempDB:176~SQL Server:VM89N010:Databases:QDB:177~SQL Server:VM89N010:Databases:NQCCDB:178~SQL Server:VM89N010:Databases:PIC_MON:179~SQL Server:VM89N010:Databases:NQRConfig:180~SQL Server:VM89N010:Databases:AC_Warehouse:181~SQL Server:VM89N010:Databases:AC_Configuration:182~SQL Server:VM89N010:Databases:DM_AMDB_VM89N010_QDB1:183~SQL Server:VM89N010:Databases:QDBBCE:184~SQL Server:VM89N010:Databases:QDBIEC:185~SQL Server:VM89N010:Databases:QDBFSTest:186~SQL Server:VM89N010:Databases:QDBPIC_201806:187~SQL Server:VM89N010:Databases:PIC_EMAP:188~SQL Server:VM89N010:Databases:PIC_SRMWEB:189
'resname = "SQLT_DatabaseObj = #" & g_objs(I).ObjId & ":" & g_objs(I).FullObj


	'Set fileGroupList = GetFileGroup(sqlserver, sqldatabase)
	Dim dblist : dblist = Split (SQLT_DatabaseObj, "~")
	For Each databaseObj In dblist
		NQTrace "databaseObj:" & databaseObj 
		'databaseObj:SQL Server:VM89N010:Databases:QDB:177
		Dim objArray : objArray = Split (databaseObj, ":")
		Dim thisServer: thisServer = objArray(1)
		Dim thisDb: thisDb = objArray(3)
		Dim fileGroupList
		
		NQTrace "thisServer: " & thisServer & "; thisDb: " & thisDb
		Set fileGroupList = GetFileGroup( thisServer,thisDb)
		
		
		Set fileGroupList = Nothing 'Reset
	Next 'For Each databaseObj In dblist

End Function 'Function CheckFileGroup



Sub Main

	'NQTrace "Main Start"
	
      glngJobID = NQExt.GetJobID()

'      NQTrace "Main: Enter for job ID = " & CStr(glngJobID)
     		
		'label = "sql$" & g_objs(I).ServName
		'RetVal = GetContextEx ("label", label, "sub-label", UserName, "val1", passwd)

	CheckFileGroup()
		
			
'	     Dim RetVal, passwd 
	     
'	     RetVal = NQExt.GetContextEx ("label", "sql$VM89N010", "Sub-label", "fileadmin", "val1", passwd)

' NQTrace "GetContextEx: sql$VM89N010,fileadmin, RetVal= " & RetVal
'GetContextEx: sql$VM89N010,fileadmin, RetVal=
'sql$VM89N010,fileadmin, passwd= G&zFk2}GCFBUQTPEAD	\\Mon Aug 20 15:50:43 2018

' NQTrace "GetContextEx: sql$VM89N010,fileadmin, passwd= " & passwd

' Set adoRec = gobjSQLMO.RunSqlValue4(gtsiServerInfo(I).strObjName, UserName, gtsiServerInfo(I).strPassword, strSQLCommand, glngColumnNumber, _
'													    gstrColumnName, 0, PRM_SQLScript, varErrorCode, varErrorMessage)
		
		

'	NQTrace "Main End"

End Sub
]]>
</Script>
</ScriptDef>

