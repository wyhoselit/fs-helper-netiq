<PROLOGUE>
<![CDATA[

]]>
</PROLOGUE>


<KSID>
  <Type>Regular</Type>
  <Name>PICRD_SQL_FileGroup</Name>
  <Desc>SQL File Group Monitor</Desc>
  <Version>
    <AppManID>9.18.823.053</AppManID>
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
  <Param name="Sev_UsagePercent">
    <Desc>Severity for Usage Percent exceed threshold</Desc>
    <Delim></Delim>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>40</Max>
    <Value>5</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FDR_MONITOR</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="PRM_All_UsagePercent">
    <Desc><![CDATA[All FileGroup Usage Percent threshold, <0 not monitoring]]></Desc>
    <Delim></Delim>
    <Range></Range>
    <Unit></Unit>
    <Value>79.2</Value>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent>FDR_MONITOR</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="Sev_FreeMb">
    <Desc>Severity for Free Mb exceed threshold</Desc>
    <Delim></Delim>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>40</Max>
    <Value>20</Value>
    <Unit>Seveirty</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FDR_MONITOR</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="PRM_All_FreeMB">
    <Desc><![CDATA[All FileGroup Free MB Thresold; <0 Not Monitoring]]></Desc>
    <Delim></Delim>
    <Range></Range>
    <Unit></Unit>
    <Value>200.2</Value>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent>FDR_MONITOR</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="PRM_Threshold">
    <Desc>Individual Threshold Setting format: FileGroup,usagePercent,freeMb;</Desc>
    <Delim>~</Delim>
    <Range></Range>
    <Unit></Unit>
    <Value>Primary,80,200;Log,99,10</Value>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent>FDR_MONITOR</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="Sev_Monitor_Issue">
    <Desc>Severity for Monitoring Issue; 0 for not Create Event</Desc>
    <Delim></Delim>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>40</Max>
    <Value>35</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FDR_MONITOR</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="cintTraceLevel">
    <Desc>Tracing Level: Set to 1 for global ks tracing to the mctrace.log, 2 for Event and mctrace.log</Desc>
    <Delim></Delim>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>2</Max>
    <Value>1</Value>
    <Unit></Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FDR_EVENTS</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="FDR_Data">
    <Desc>Collect Data Setting</Desc>
    <Delim></Delim>
    <Range></Range>
    <Unit></Unit>
    <Value></Value>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent></Parent>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="AKPID">
    <Desc>Action taken</Desc>
    <Delim></Delim>
    <Range></Range>
    <Unit></Unit>
    <Value>AKP_NULL</Value>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent></Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="PRM_DODATA">
    <Desc>Collect Data ?</Desc>
    <Delim></Delim>
    <Type>String</Type>
    <Size>1</Size>
    <Range></Range>
    <Unit></Unit>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_Data</Parent>
    <Folder>0</Folder>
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
'### Copyright (c) 2017 NetIQ Corporation. All rights reserved.
'### VERSION: 9.18.820.001
'### Edit by slowhand
Private glngJobID


Private eventMsgShort


Private strEventMsg
Private strDetailMsg
Private strErrorMessage
Private ThresholdList

' Global script variables
Private objNT ' Object


' Turn on QTrace debugging on KS level
Sub NQTrace(strMessage)
	Dim  gstrResourceName
      gstrResourceName = "NT_MachineFolder = " & NT_MachineFolder
      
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
	'NQTrace "sqlconnectionstring: " & sqlconnectionstring

	query = "select DF.*, FG.*,(CAST(FILEPROPERTY(DF.[name], 'SpaceUsed')AS int) ) AS [SpaceUsed],DF.name as DFname, FG.name as FileGroup from sys.database_files AS DF RIGHT JOIN sys.filegroups AS FG ON DF.[data_space_id]=FG.[data_space_id]"
	'NQTrace "query: " & query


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
			  thisData.Add "DFname", CStr(Recordset("DFname"))
			  thisData.Add "size", CDbl(Recordset("size"))
			  thisData.Add "SpaceUsed", CDbl(Recordset("SpaceUsed"))
			  thisData.Add "max_size", CDbl(Recordset("max_size"))
			  thisData.Add "growth",  CDbl(Recordset("growth"))
			  thisData.Add  "is_percent_growth",  CStr(Recordset("is_percent_growth"))
			  thisData.Add  "physical_name",  CStr(Recordset("physical_name"))
			  thisData.Add  "FileGroup",  CStr(Recordset("FileGroup"))
			  thisData.Add "Server", sqlserver
			  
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
	
End Function ' GetFileGroup

Function GetDisk(thisDrive)
	Dim varTotal
      Dim varFree

      NQTrace "GetDisk: Calling LDiskSpaceEx() with drive letter = " & thisDrive
      bOK = objNT.Disk.LDiskSpaceEx(thisDrive, varTotal, varFree)
      NQTrace "GetDisk: LDiskSpaceEx returned bOK = " & CStr(bOK) & ", Err.Number = " & Err.Number & ", Err.Desc = " & Err.Description
      
      dblTotal = CDbl(varTotal)
      dblFree = CDbl(varFree)

	  NQTrace "GetDisk: Return Total:" & varTotal & "bytes, Free: " & varFree &"bytes"
     
      ' Convert values from MO from Bytes to MegaBytes
      dblMBTotal = dblTotal / (1024.0 * 1024.0)
      'dblMBTotal = FormatNumber(dblMBTotal, 2)

      dblMBFree = dblFree / (1024.0 * 1024.0)
      'dblMBFree = FormatNumber(dblMBFree, 2)
	  NQTrace "GetDisk: Return Total:" & dblMBTotal & "MB, Free: " & dblMBFree &"MB"

	GetDisk = dblMBFree
End Function ' GetDisk


Function GetPartitionFreeSpace(server, thisDrive)

	  Dim objWMIService, colItems, freespace
	  
	freespace = 0
	NQTrace "GetPartitionFreeSpace: server=[" & server &"] thisDrive=[" & thisDrive &"]"
	
    Set objWMIService = GetObject("winmgmts:\\" & server & "\root\CIMV2")
    Set colItems = objWMIService.ExecQuery( _
        "SELECT * FROM Win32_LogicalDisk where DeviceID='" & thisDrive  &"'",,48)
' FreeSpace
' Data type: uint64
' Access type: Read-only
' Qualifiers: units ("bytes")
' Space, in bytes, available on the logical disk.
' This property is inherited from CIM_LogicalDisk.
' For more information about using uint64 values in scripts, see Scripting in WMI.

        For Each objItem In colItems
        NQTrace objItem.VolumeName & " freespace: " & objItem.FreeSpace

            if len(objItem.VolumeName)>0 then
            '
            ' Wscript.Echo "-----------------------------------" & vbCrLf _
            '       & "fileGroup:" & vbTab & fileGroup & vbCrLf _
            '       & "VolumeName:" & vbTab & objItem.VolumeName  & vbCrLf _
            '       & "-----------------------------------" & vbCrLf _
            '       & "FreeSpace:" & vbTab _
            '       & FormatNumber((CDbl(objItem.FreeSpace)/1024/1024/1024))  & vbCrLf _
            '       & "Size:" & vbTab & vbTab _
            '       & FormatNumber((CDbl(objItem.Size)/1024/1024/1024))  & vbCrLf _
            '       & "Occupied Space:" & vbTab _
            '       & FormatNumber((CDbl(objItem.Size - objItem.FreeSpace)/1024/1024/1024))
 			
        NQTrace objItem.VolumeName & " get freespace: " & objItem.FreeSpace
 				freespace = CDbl(objItem.FreeSpace)/1024/1024
                ' wscript.echo fileGroup, "DriveSpace.Count", DriveSpace.Count
             End If 'if len(objItem.VolumeName)>0 then
          Next 'For Each objItem in colItems
       NQTrace thisDrive & " Freespace " & freespace
       GetPartitionFreeSpace = freespace
         
End Function 'GetPartitionFreeSpace

Function FileGroupCalc(databaseObj)
	Dim strEventMsg
	
	Dim i, j
		'databaseObj:SQL Server:VM89N010:Databases:QDB:177
	Dim objArray : objArray = Split (databaseObj, ":")
	Dim thisServer: thisServer = objArray(1)
	Dim thisDb: thisDb = objArray(3)
	Dim thisObjId: thisObjId = objArray(4)
	
	Dim fileGroupList
	Dim allFileGroup
	
	NQTrace "thisServer: " & thisServer & "; thisDb: " & thisDb
	Set fileGroupList = GetFileGroup(thisServer,thisDb)
	
	For i = 0 To fileGroupList.Count - 1
	strEventMsg = ""
	  Dim fileGroup: fileGroup= fileGroupList.GetKey(i)
	  allFileGroup = allFileGroup & fileGroup & ","
	  Dim thisPartitionList, thisPartition
	  'wscript.echo "=========================="
	  NQTrace "fileGroup:" & fileGroup & " Start"
	  NQTrace "=========================="
	  'wscript.echo "---------------------------"
	  Dim totalSpaceUsedMB, totalFileSizeMB
	  totalSpaceUsedMB = 0.0
	  totalFileSizeMB = 0.0

	  Dim DriveSpace
	  Dim fso
	  Set fso = CreateObject("Scripting.FileSystemObject")
	  
	  ' Creates a list.
	  Set DriveSpace = CreateObject("System.Collections.SortedList")
	
	  For j = 0 To fileGroupList.Item(fileGroup).Count - 1
		
		  Dim thisUsed : thisUsed = CDbl(fileGroupList.Item(fileGroup)(j)("SpaceUsed")/128.0)
		  Dim thisTotal : thisTotal = 0
		  
	      totalSpaceUsedMB = totalSpaceUsedMB + thisUsed
	
	      If fileGroupList.Item(fileGroup)(j)("max_size") = -1 and fileGroupList.Item(fileGroup)(j)("growth") = 0 then
	        NQTrace fileGroup & " is fixed (file_max_size=NULL, growth=0)  "
	        thisTotal =  (fileGroupList.Item(fileGroup)(j)("size")/128.0)
	      End If 'If fileGroupList.Item(fileGroup)(j)("max_size") = -1
	      If fileGroupList.Item(fileGroup)(j)("max_size") > 0  and fileGroupList.Item(fileGroup)(j)("growth") > 0 then
	        NQTrace fileGroup & "Auto Growth with max size (file_max_size>0, growth>0)  "
	       thisTotal = (fileGroupList.Item(fileGroup)(j)("max_size")/128.0)
	      End If 'If fileGroupList.Item(fileGroup)(j)("max_size") > 0 
		      
	      totalFileSizeMB = CDbl(totalFileSizeMB) + thisTotal
 		  strEventMsg = strEventMsg & fileGroupList.Item(fileGroup)(j)("DFname") &": " & thisUsed &" MB Used;"	

	        
	      If fileGroupList.Item(fileGroup)(j)("max_size") = -1  and fileGroupList.Item(fileGroup)(j)("growth") > 0 then
	        NQTrace fileGroup & "Auto Growth with unlimit (file_max_size=NULL?growth>0) Partition Get Partition"
	        
	        Dim thisDrive: thisDrive = fso.GetDriveName(fileGroupList.Item(fileGroup)(j)("physical_name"))
	        
	        
	        If Not DriveSpace.contains(thisDrive) Then
				Dim thisDisk 
				thisDisk = GetDisk(thisDrive)
				strEventMsg = strEventMsg & thisDrive & " Free "& thisDisk & "MB;" & vbCrlf
						
		        DriveSpace.Add thisDrive ,thisDisk 
	
	         End If 'if not DriveSpace.contains(thisDrive) then
		  Else
		  		
				strEventMsg = strEventMsg &  thisTotal &" MB Max;" & vbCrlf
	      End If

	        			  

	  Next
	
	  ' wscript.echo fileGroup, "(file_size??)before" , totalFileSizeMB
	
	  NQTrace fileGroup & " DriveSpace.Count = " & DriveSpace.Count
	  For d = 0 To DriveSpace.Count - 1
	    NQTrace fileGroup & "Drive: " & DriveSpace.GetKey(d) & DriveSpace.GetByIndex(d)
	    totalFileSizeMB = totalFileSizeMB + DriveSpace.GetByIndex(d)
	  Next ' For d = 0 To DriveSpace.Count

	  NQTrace fileGroup &  "(file_size TotalMB): " & totalFileSizeMB
	  NQTrace fileGroup & " (spaceUsed TotalMB): " & totalSpaceUsedMB
	  Dim usagePercent : usagePercent = Round( (totalSpaceUsedMB / totalFileSizeMB ) * 100 , 8)
	  Dim freeMB : freeMB = totalFileSizeMB -  totalSpaceUsedMB  

	  NQTrace fileGroup & " Usage Percent: " &  usagePercent & "%"
	  NQTrace fileGroup & " Free MB: " &  freeMB & "MB"
	  
	Dim resname 
	resname = "SQLT_DatabaseObj = #" & thisObjId & ":" & databaseObj
       	
      Dim detailmsg
      detailmsg = "Database: " & thisDb & " FileGroup: " & fileGroup & vbCrlf  _
      				& "==========================" & vbCrlf _
      				& "Total File size: " & totalFileSizeMB &" MB" & vbCrlf _
      				& "Total Space Used: " & totalSpaceUsedMB &" MB" & vbCrlf _
      				& "Usage Percent: " & usagePercent &" %" & vbCrlf _
      				& "Free MB: " & freeMB &" MB" & vbCrlf 
      NQTrace "ThresholdList.contains("& UCase(fileGroup) &"): " & ThresholdList.contains(UCase(fileGroup)) 
      
      Dim thisUsageThreshold : thisUsageThreshold = -1
      Dim thisFreeMBThreshold : thisFreeMBThreshold = -1
      If(len( trim(PRM_All_UsagePercent) ) ) Then
	      thisUsageThreshold = CDbl(PRM_All_UsagePercent)
	  End If
	  If (len( trim(PRM_All_FreeMB) ) ) Then
	      thisFreeMBThreshold = CDbl(PRM_All_FreeMB)
	  End If      
       	If ThresholdList.contains(UCase(fileGroup) )  Then    
   	      NQtrace "ThresholdList.item(fileGroup)(0): " & ThresholdList.item(UCase(fileGroup))(0) 
	      NQtrace "ThresholdList.item(fileGroup)(1): " & ThresholdList.item(UCase(fileGroup))(1) 
       	   thisUsageThreshold =  ThresholdList.Item(fileGroup)(0) 
       	   thisFreeMBThreshold =  ThresholdList.Item(fileGroup)(1)
       	   Dim thisSetting
       	   thisSetting = Array(thisUsageThreshold,thisFreeMBThreshold,1 )
       	   
       		ThresholdList.Remove UCase(fileGroup)
       		ThresholdList.Add UCase(fileGroup), thisSetting
       	End If 'If ThresholdList.contains(UCase(fileGroup) ) 
      
      NQTrace "Sev_UsagePercent: " & Sev_UsagePercent
      NQTrace "thisUsageThreshold("& typename(thisUsageThreshold) & "): " & thisUsageThreshold
	  NQTrace "usagePercent("& typename(usagePercent) & "):" & usagePercent
	  NQTrace "usagePercent >= thisUsageThreshold = " & (usagePercent >= thisUsageThreshold)
	      Dim thisDetail
       		
	
	 		If Sev_UsagePercent > 0 And thisUsageThreshold > -1 And usagePercent >= thisUsageThreshold Then
			  
			  thisDetail = fileGroup & " usage Percent: "& usagePercent &" >= " & thisUsageThreshold  & vbCrlf & detailmsg & vbCrlf & strEventMsg
			  DoEvent Sev_UsagePercent, thisDb & " FileGroup [" & fileGroup & "] Usage Percent has exceeded thresholds.", resname, thisDetail, True
       		
       		End If 'If Sev_UsagePercent > 0 

	  NQTrace "Sev_FreeMb: "& Sev_FreeMb
      NQTrace "thisFreeMBThreshold: " & thisFreeMBThreshold
	  NQTrace "freeMB: " & freeMB

       	
       		If Sev_FreeMb > 0 And thisFreeMBThreshold > -1 And freeMB <= thisFreeMBThreshold  Then

			  thisDetail = fileGroup & " free MB: "& freeMB &" <= " & thisFreeMBThreshold  & vbCrlf & detailmsg & vbCrlf & strEventMsg
			  DoEvent Sev_FreeMb, thisDb & " FileGroup [" & fileGroup & "] Free MB has exceeded thresholds.", resname, thisDetail, True
       		
       		End If 'If Sev_FreeMb > 0
       		
       	
	
        If PRM_DODATA = "y" Then
        	Dim legend
        	
        	legend = thisDb & " - Filegroup: " & fileGroup & " usage Percent^^%"
        	MyCreateData thisDb &"::" & fileGroup &"::" & "usagePercent" ,legend, usagePercent, detailmsg, resname
        	
        	legend =  thisDb & " - Filegroup: " & fileGroup & " free MB^^MB"
        	MyCreateData thisDb &"::" & fileGroup &"::" & "freeMB",legend, freeMB, detailmsg, resname
        	
        	legend = thisDb & " - Filegroup: " & fileGroup & " total filesize^^MB"
        	MyCreateData thisDb &"::" & fileGroup &"::" & "totalsize" ,legend, totalFileSizeMB, detailmsg, resname
        	
        	legend = thisDb & " - Filegroup: " & fileGroup & " total Used^^MB"
        	MyCreateData thisDb &"::" & fileGroup&"::" & "totalUsed" ,legend, totalSpaceUsedMB, detailmsg, resname
        
        End If ' If PRM_DODATA = "y"    
	
	  Set DriveSpace = nothing
	
	  NQTrace fileGroup & " End"
	  NQTrace "=========================="
	Next 'For i = 0 To fileGroupList
	
	
	Dim msgDetail
	msgDetail = "Individual Threshold Setting: " & PRM_Threshold & vbCrlf _
				& thisDb & " All fileGroup: " &  Join( Split(allFileGroup,",") ,";")
	
	For i = 0 To ThresholdList.Count - 1

	  Dim tFileGroup: tFileGroup= ThresholdList.GetKey(i)
	  Dim tValue : tValue = ThresholdList.GetByIndex(i)
	  If tValue(2) < 1 Then
	  
	  	DoEvent Sev_Monitor_Issue, "FileGroup [" & tFileGroup & "] Not Found in " & thisDb &".", resname, tFileGroup &" not Found in db "& vbCrlf & msgDetail, True
	  
	  End If
	  NQTrace "tFileGroup: " & tFileGroup
	  NQTrace "tValue: " & Join(tValue, ",")
	  
    Next
	
	set fileGroupList = Nothing
	set fso = nothing


End Function ' FileGroupCalc


Function CheckFileGroup()



'		NQTrace "PRM_Username: "& PRM_Username
'		NQTrace "PRM_Password: "& PRM_Password
'		NQTrace "PRM_PasswdHE: "& PRM_PasswdHE

 
      'NQTrace "SQLT_DatabaseF: " & SQLT_DatabaseF
'SQLT_DatabaseF: SQL Server:VM89N010:Databases:170
'resname = "SQLT_Server = SQL Server:" & strSQLServer
	
      NQTrace "SQLT_DatabaseObj: " & SQLT_DatabaseObj
'SQLT_DatabaseObj: SQL Server:VM89N010:Databases:master:171~SQL Server:VM89N010:Databases:tempdb:172~SQL Server:VM89N010:Databases:model:173~SQL Server:VM89N010:Databases:msdb:174~SQL Server:VM89N010:Databases:ReportServer:175~SQL Server:VM89N010:Databases:ReportServerTempDB:176~SQL Server:VM89N010:Databases:QDB:177~SQL Server:VM89N010:Databases:NQCCDB:178~SQL Server:VM89N010:Databases:PIC_MON:179~SQL Server:VM89N010:Databases:NQRConfig:180~SQL Server:VM89N010:Databases:AC_Warehouse:181~SQL Server:VM89N010:Databases:AC_Configuration:182~SQL Server:VM89N010:Databases:DM_AMDB_VM89N010_QDB1:183~SQL Server:VM89N010:Databases:QDBBCE:184~SQL Server:VM89N010:Databases:QDBIEC:185~SQL Server:VM89N010:Databases:QDBFSTest:186~SQL Server:VM89N010:Databases:QDBPIC_201806:187~SQL Server:VM89N010:Databases:PIC_EMAP:188~SQL Server:VM89N010:Databases:PIC_SRMWEB:189
'resname = "SQLT_DatabaseObj = #" & g_objs(I).ObjId & ":" & g_objs(I).FullObj


	'Set fileGroupList = GetFileGroup(sqlserver, sqldatabase)
	Dim dblist : dblist = Split (SQLT_DatabaseObj, "~")
	For Each databaseObj In dblist
		NQTrace "databaseObj: " & databaseObj 

		'Calc and create event data..
		FileGroupCalc(databaseObj)
		
		Set fileGroupList = Nothing 'Reset
		
	Next 'For Each databaseObj In dblist

End Function 'Function CheckFileGroup

' Wrapper for NQExt.CreateEvent callback
Sub DoEvent(ByVal lngSev, ByVal strShort, ByVal strRes, Byval strLong, ByVal bAction)

      Dim strAction

      NQTrace "DoEvent: Enter - short msg = " & strShort
      NQTrace "strRes = " & strRes 
      If bAction Then
          strAction = AKPID
      Else
          strAction = "AKP_NULL"
      End If
      
      NQExt.CreateEvent lngSev, strShort, strAction, strRes, 0, strLong, "", 0, lngFile, lngDelete
      NQTrace "DoEvent: Exit"

End Sub


Sub MyCreateData(i_info,legend,value,detail ,strObj)

    Dim streamID
    Dim dynaLegend

    streamID = "SQLFileGroup::" & i_info
    dynaLegend = legend
    
    NQTrace "MyCreateData:" & i_info & "||"& legend & "||" & value
                            
 	NQEXT.CreateData streamID, legend, dynaLegend, strObj, CDbl(value) , detail, 0

End Sub


Function ThresholdSetting()
'Primary,80,200;Log,99,10
'Set fileGroupList = GetFileGroup(sqlserver, sqldatabase)

	' Creates a list.
	Set ThresholdList = CreateObject("System.Collections.SortedList")
	NQTrace "ThresholdSetting: PRM_Threshold =" & PRM_Threshold
	Dim threshold : threshold = Split (PRM_Threshold, ";")

	Dim tData(4)
		
	For Each t In threshold
		NQTrace "t: " & t 
		Dim objArray : objArray = Split (t, ",")
		
    	numConfig = UBound(objArray)
      	If numConfig >= 1 And len( trim(objArray(1)) ) > 0 Then
      	
      		tData(0) = CDbl(objArray(1))
		Else
			tData(0) = -1	
      	End If
      	If numConfig >= 2 And len(trim(objArray(2))) > 0 Then
      		tData(1) = CDbl(objArray(2))
      	Else
      		tData(1) = -1
      	End If
      	
      	tData(2) = -1 'Found in DB? 
      	
    	Dim thisFileGroup 
		If numConfig >= 0 Then
			thisFileGroup = trim( objArray(0))
		End If
		If len(thisFileGroup) > 0 And Not ThresholdList.contains(thisFileGroup) Then
			NQTrace "ThresholdSetting: Thresold for Filegroup: " & thisFileGroup
			ThresholdList.Add UCase(thisFileGroup), tData
		End If
		Erase tData
		
	Next 'For Each databaseObj In dblist


End Function ' ThresholdSetting


Sub Main

	'NQTrace "Main Start"
	
      glngJobID = NQExt.GetJobID()

	Set objNT = CreateObject("NetIQAgent.NT")
      If Err.Number <> 0 Then
              'DoEvent PRM_KSERR, "Unable to load NetIQAgent.NT COM interface", gstrDiskFolderResource, "Error with COM interface - check AppManager for Windows installation:" & _
              '    vbLf & Err.Description, False
              NQTrace "Main: Unable to load WinOS COM interface, so exiting with event"
              Exit Sub
      End If


'      NQTrace "Main: Enter for job ID = " & CStr(glngJobID)
     		
		'label = "sql$" & g_objs(I).ServName
		'RetVal = GetContextEx ("label", label, "sub-label", UserName, "val1", passwd)

	ThresholdSetting()
	CheckFileGroup()
		
			
'	     Dim RetVal, passwd 
	     
'	     RetVal = NQExt.GetContextEx ("label", "sql$VM89N010", "Sub-label", "fileadmin", "val1", passwd)

' NQTrace "GetContextEx: sql$VM89N010,fileadmin, RetVal= " & RetVal
'GetContextEx: sql$VM89N010,fileadmin, RetVal=
'sql$VM89N010,fileadmin, passwd= G&zFk2}GCFBUQTPEAD	\\Mon Aug 20 15:50:43 2018

' NQTrace "GetContextEx: sql$VM89N010,fileadmin, passwd= " & passwd

' Set adoRec = gobjSQLMO.RunSqlValue4(gtsiServerInfo(I).strObjName, UserName, gtsiServerInfo(I).strPassword, strSQLCommand, glngColumnNumber, _
'													    gstrColumnName, 0, PRM_SQLScript, varErrorCode, varErrorMessage)
		
		
      Set objNT = Nothing
	  Set ThresholdList = Nothing
'	NQTrace "Main End"

End Sub
]]>
</Script>
</ScriptDef>

