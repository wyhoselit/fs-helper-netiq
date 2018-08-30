<PROLOGUE>
<![CDATA[

]]>
</PROLOGUE>


<KSID>
  <Type>Regular</Type>
  <Name>SQL_NearMaxConnect</Name>
  <Desc>Monitors SQL Server File Group </Desc>
  <Version>
    <AppManID>9.18.0830.106</AppManID>
    <KSVerID>1.1</KSVerID>
  </Version>
  <NeedPWD>1</NeedPWD>
  <AdminOnly>0</AdminOnly>
  <UnixOnly>0</UnixOnly>
  <DataSrcID>0</DataSrcID>
  <Platform>-1</Platform>
  <OptionExplicit>0</OptionExplicit>
</KSID>

<ObjType fullpath="1" dropfolderlist="0" delim="~" styleversion="3">
  <Type name="SQLT_DatabaseObj"></Type>
  <Type name="SQLT_Server"></Type>
</ObjType>

<Schedule>
  <Default type="interval" runmode="sched">
    <Interval>
      <Hour>0</Hour>
      <Minute>0</Minute>
      <Second>3600</Second>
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
  <Desc>Monitors FileGroup Usage  that are currently in use. If usage percent or free MB exceeds the threshold you set, an event is raised.</Desc>
  <Param name="FDR_DbSetting">
    <Desc>Database Setting</Desc>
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
  <Param name="UName">
    <Desc>SQL Server login</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>128</Size>
    <Range></Range>
    <Unit></Unit>
    <Value></Value>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent>FDR_DbSetting</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="FDR_MONITOR">
    <Desc>Monitoring Setting</Desc>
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
    <Value>30</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FDR_MONITOR</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="DO_EVENT">
    <Desc>Raise event if used connections exceed threshold? (y/n)</Desc>
    <Delim></Delim>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Unit></Unit>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN()</I_Type>
    <Parent></Parent>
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
  <Param name="DO_DATA">
    <Desc>Collect data for number of connections used? (y/n)</Desc>
    <Delim></Delim>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Unit></Unit>
    <Value>n</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN()</I_Type>
    <Parent></Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="TH_CONN">
    <Desc>Threshold -- Maximum percentage of connections used</Desc>
    <Delim></Delim>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>100</Max>
    <Value>95</Value>
    <Unit>%</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN()</I_Type>
    <Parent></Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="Severity">
    <Desc>Event severity when threshold exceeded</Desc>
    <Delim></Delim>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>5</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN()</I_Type>
    <Parent></Parent>
    <Folder>0</Folder>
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
  <Param name="cintTraceLevel">
    <Desc>TraceLevel</Desc>
    <Delim></Delim>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>2</Max>
    <Value>1</Value>
    <Unit></Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent></Parent>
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
'### Copyright (c) 2013 NetIQ Corporation. All rights reserved.
'### VERSION: 7.5.17.0

'###
'### Filename:  PICRD_SQL_FileGroupMonitor.qml
'### Branch:    main
'### $Revision: #1 $
'###

'### Please do not remove the following comments
'### Version string added by setqmlversion.pl script during build process
'### VERSION:  N/A.3012
Const conKSName			   = "PICRD_SQL_FileGroupMonitor"	'Note: This constant is used primarily for Analysis Center identification of data streams from this KS.  Refer to the KS development documentation before changing.
Const conApplicationName   = "SQL"					'Note: This constant is used primarily for Analysis Center identification of data streams from this KS.  Refer to the KS development documentation before changing.
Const conACType			   = "SQL General"
Const FAILURE_EVENT_SEVERITY    = 5     ' event severity for complete failure
Const MIN_MO_VER_FOR_FAILOVER 	= "7.5.1.0"
Const cstKSShortName 		= "FileGroupMonitor"

Const DB_SEC_E_AUTH_FAILED	= -2147217843

Dim SQL
Dim objDynamicLegend
Dim version
Dim g_objs()
Dim g_objcnt
Dim NL
Dim FullObj
Private varResName
Private g_blnUseFailoverAPI

Private glngJobID


Private eventMsgShort


Private strEventMsg
Private strDetailMsg
Private strErrorMessage
Private ThresholdList

' Global script variables
Private objNT ' Object


Sub GetOSDetails(ByRef nOSMajor, _ 
               Byref nOSMinor)    'sh             
           
	NQTrace "GetOSDetails: Start"
    Dim strShortMsg 
    Dim strDetailMessage 
    Dim longmsg
    Dim strProgID
    'Dim objNT
    Dim rc, OSMajorVer, OSMinorVer, BuildNum, PlatformId, CSDVer, SPMajorVer, SPMinorVer, SuiteMask, ProductType, Reserved
            
    On Error Resume Next
    Err.Clear      
    strProgID	= MyGetProgID("NetIQAgent.NT")
	  Set objNT = CreateObject(strProgID) 
	  If Err.Number <> 0 Then
		  strShortMsg = "Unable to initiate NT object"
		  NQTrace strShortMsg
		  NQTrace Err.Description
		  strDetailMessage = "Unable to use COM object NetIQAgent.NT. Error was:" & vbCrlf & vbCrlf & Err.Description
	  	  NQExt.CreateEvent PRM_KSERR, strShortMsg, AKPID, varResName, 0, strDetailMessage, "", 0, False, False	  	 
		  Err.Clear
		  On Error goto 0
		  Exit Sub
	  End If	
		     
    rc = objNT.OSVersionInfo(OSMajorVer, OSMinorVer, BuildNum, PlatformId, CSDVer, SPMajorVer, SPMinorVer, SuiteMask, ProductType, Reserved, longmsg)
    If rc <> 0 Or Err.Number <> 0 Then            
          strShortMsg = "Error - Failed to get OS version information"          
          strDetailMessage = "An error occurred while attempting to get OS version information on this Windows computer." & vbCrlf & vbCrlf & _
                            "Agent computer " & NQExt.GetMachName() & " is not running a supported version of Microsoft " & vbCrlf & _
                            "Windows, or the AppManager for Windows managed object is not installed on this " & vbCrlf & _
                            "agent computer." & vbCrlf & vbCrlf & Err.Description
			NQExt.CreateEvent PRM_KSERR, strShortMsg, AKPID, varResName, 0, strDetailMessage, "", 0, False, False 
			On Error goto 0
			Set objNT = Nothing
		  	Exit Sub                                                     
    End If
    On Error Goto 0
                   
    ' Set values to return
    nOSMajor = CInt(OSMajorVer)
    nOSMinor = CInt(OSMinorVer) 
    
	NQTrace "GetOSDetails: nOSMajor: " & nOSMajor '6
	NQTrace "GetOSDetails: nOSMinor: " & nOSMinor '3
	 
    Set  objNT = Nothing                          
End Sub

Function UseClusterFailoverAPI() 'sh

	NQTrace "UseClusterFailoverAPI: Start"
    Dim osmajorVer 
    Dim osminorVer 
    Dim strMOVersion 
    Dim strShortMsg 
    Dim strDetailMessage 
    
    UseClusterFailoverAPI = False
    
    GetOSDetails osmajorVer, osminorVer     
    
    If (osmajorVer > 6 Or (osmajorVer  = 6 And osminorVer >= 2)) Then 
            If (CompVal(version, MIN_MO_VER_FOR_FAILOVER) = 2) Then                            
                strShortMsg = "Backlevel managed object not supported for this knowledge script."         
            	  strDetailMessage = "This version of " & cstKSShortName & " job cannot be run against a " & vbCrlf & _
                           "SQL virtual server on Microsoft Windows Server 2012 and above unless the agent computer is running " & vbCrlf & _
                           "version " & MIN_MO_VER_FOR_FAILOVER & " or later of AppManager for Microsoft SQL Server. Agent computer " & vbCrlf & _
                           NQExt.GetMachName() & " is running version " & version & "."
                NQTrace "UseClusterFailoverAPI: " & strShortMsg
                NQTrace "UseClusterFailoverAPI: " & strDetailMessage
                NQExt.CreateEvent PRM_KSERR, strShortMsg, AKPID, varResName , 0, strDetailMessage, "", 0, False, False 
                NQEXT.AbortScript ,,, vbFalse                                 
            Else
				NQTrace "UseClusterFailoverAPI: True"
                UseClusterFailoverAPI = True
            End If  
    End If                      

End Function


' Turn on QTrace debugging on KS level
Sub NQTrace(strMessage)
	Dim  gstrResourceName
      gstrResourceName = "NT_MachineFolder = " & NT_MachineFolder
      
  If cintTraceLevel > 0 Then
              NQExt.QTrace conKSName &">>" & strMessage 
     If cintTraceLevel > 1 Then 
		eventMsgShort = "FSRD: "& strMessage
		NQExt.CreateEvent 40, eventMsgShort, AKPID, gstrResourceName, 0.0, eventMsgShort & vbCrlf & "--------" & vbCrlf & settingList, "", 0, 0
	 End If
	
  End If
End Sub


Function IOwnNode( _
	Byval strNode)

		   NQTrace "IOwnNode: Start " 
	Dim strServer
	Dim strNodes
	Dim I
	Dim bFound
	Dim strSrv
	Dim lngRet
	Dim strIP
		
	bFound = False
	
	NQTrace "IOwnNode: strNode=" & strNode 'VM89N010
	If Instr(strNode, "\") > 0 Then
		strServer = NQExt.Item(strNode, 1, "\")
	Else
		strServer = strNode
	End If
	
	NQTrace "IOwnNode: strServer=" & strServer 'VM89N010
	strNodes = GetVSNodes()
	'QT "Checking VSNode: " & strServer & " against: " & strNodes
	
	NQTrace "IOwnNode: strNodes " & strNodes
	If strNodes = "" Then Exit Function
	
	For I = 1 To NQExt.ItemCount(strNodes, ",")
		strSrv = UCase(NQExt.Item(strNodes, I, ","))

	NQTrace "IOwnNode: strSrv " & strSrv
		If IsNumeric( NQExt.Item(strSrv, 1,".") ) Then ' IP Address
		lngRet = NQWinExt.nqGetIPAddr(strSrv, strIP)
			
			If instr(strIP, strServer) > 0 Then
				bFound = True
				Exit For
			End If

	Else  ' Qualified domain like machine.something.domain.com

			strServer = NQExt.Item(strServer, 1,".")

		If strSrv = UCase(strServer) Then
				bFound = True
				Exit For
			End If
		
		End If
		
	Next	
	
	NQTrace "IOwnNode: bFound " & bFound 'True
	IOwnNode = bFound
End Function

Function GetSpaceUsed(ServName, UserName, passwd, database, FGName)
	

    Dim Query
    Dim agtMsgArray        
	Query = "USE "& database &" Select CAST(FILEPROPERTY('"& FGName &"', 'SpaceUsed')AS int ) as SpaceUsed"
	NQTrace "GetSpaceUsed Query: " & Query

	
	Row = SQL.RunSqlValue3(ServName, UserName, passwd, True, Query, 0, "n", 0, "value", AgtMsg, MaxErrorCode, MaxstrErrorMsg, Legend)
	NQTrace "GetSpaceUsed: FileGroup: Row = " & Row 
	NQTrace "GetSpaceUsed: agtMsg = " & vbCrlf & "["& AgtMsg &"]"& vbCrlf & "===================="
	NQTrace "GetSpaceUsed: Legend = " & vbCrlf & Legend & vbCrlf & "===================="
	NQTrace "GetSpaceUsed: MaxErrorCode = " & vbCrlf & MaxErrorCode & vbCrlf & "===================="
	NQTrace "GetSpaceUsed: MaxstrErrorMsg = " & vbCrlf & MaxstrErrorMsg & vbCrlf & "===================="
	agtMsgArray = Split(AgtMsg, vblf)
	NQTrace "GetSpaceUsed: UBound:agtMsgArray:" & UBound(agtMsgArray)

	Dim dataStart : dataStart = False
	Dim spaceUsed : spaceUsed =0
	'Set objRegEx =   CreateObject("VBScript.RegExp")
	'objRegEx.Global = True
	'objRegEx.IgnoreCase = True
	'objRegEx.Pattern = "\s\s+"
	
	For Each line In agtMsgArray
		NQTrace "GetSpaceUsed: line: <<" & line & ">>"	
		NQTrace "GetSpaceUsed: dataStart=" & dataStart
		'NQTrace "GetSpaceUsed: len(trim(line)) " & len(trim(line))
		
	  If dataStart = True And len(trim(line)) > 0  Then
		NQTrace "GetSpaceUsed: Cdbl(trim(line))  " & Cdbl(trim(line)) 
		
		spaceUsed = Cdbl(trim(line)) 
		NQTrace "GetSpaceUsed: spaceUsed = " & spaceUsed
		'Exit For
		'GetSpaceUsed = spaceUsed
		'NQTrace "GetSpaceUsed: get data exit; spaceUsed = " & spaceUsed
		'Exit Function
	'    line = objRegEx.Replace(line," ")
	 '   wscript.echo "getData: " & line
	  '  Dim result: result = Split(line, " ")
	   ' wscript.echo "Ubound: "& UBound(result)
	    'wscript.echo "result(0): "& result(0)
	    'wscript.echo "result(6): "& result(6)
	    'wscript.echo "result(7): "& result(7)
	  End If
	  If InStr(1, line, "-----") = 1 then
	      NQTrace "GetSpaceUsed: line with ---------------"
	      dataStart = TRUE
	  End If
	Next
	NQTrace "GetSpaceUsed: cannot get data for db="& database &"; filegroup="& FGName &"?; spaceUsed = " & spaceUsed
	GetSpaceUsed = spaceUsed


End Function 'GetSpaceUsed


Function GetFileGroup(ServName, sqldatabase) 'sh
	NQTrace "GetFileGroup: ServName=" &ServName & ";sqldatabase=" & sqldatabase

	Dim UserName, passwd
	
	passwd = ""
	UserName = UName
	
		If IOwnNode(ServName) Then
		 If UserName <> "" Then
				label = "sql$" & ServName
	            NQTrace "GetFileGroup: Calling GetContextEx for label = " & label & " UserName=" & UserName & "                 "
				RetVal = NQExt.GetContextEx ("label", label, "sub-label", UserName, "val1", passwd)
	            NQTrace "GetFileGroup: GetContextEx returned RetVal = " & CBool(RetVal) & " (Not found if False)                           "
          End If  'If UserName <> "" Then
          
          If UserName <> "" And passwd = "" Then
            
              strAuthErr = "Warning - Unable to retrieve a password for" & NL
              strAuthErr = strAuthErr & "SQL login " & UserName & ", so attempting to use Windows" & NL
              strAuthErr = strAuthErr & "authentication." & NL
              NQTrace "GetFileGroup: " & UserName & " cannot get password"
              NQTrace "GetFileGroup: "& strAuthErr
              
              NQExt.MSActions Sev_Monitor_Issue, "SQL authentication failed for " & ServName, AKPID, resname, strAuthErr
              UserName = ""
           End If
            
			NQTrace "GetFileGroup: Call RunSqlValue4 " & ServName & "UserName: " & UserName & "Passwd: " & passwd
     
           Err.Clear
		          
			  
		   On Error Resume Next
				   
			
			Dim fileGroupList
			Set fileGroupList = CreateObject("System.Collections.SortedList")
		   						
		   Dim adoRec,varErrorCode, varErrorMessage
		   Dim Query
              Dim agtMsgArray        
'	When constructing a SQL statement for use with this script, include the database name in the syntax.
'Here are some examples:
' select categoryid from Northwind.dbo.categories
' use northwind select dbo.categories.categoryid from dbo.categories
'This script might encounter problems if you employ the USE command to qualify queries. Instead,
'specify select * from mydatabase..mytable to fully qualify queries. Do not run a command such
'as
'use mydatabase select * from mytable.
'AppManager does not provide a syntax-checking mechanism. Syntax checking is performed by the
'Microsoft SQL Server on the monitored server when the job is run. If an error is detected, the
'Microsoft SQL Server passes an Error To the Knowledge Script.



			 	Query = "select DF.name as DFname,DF.size,(CAST(FILEPROPERTY(DF.[name], 'SpaceUsed')AS int) ) AS [SpaceUsed],DF.max_size,DF.growth,df.is_percent_growth,Replace(df.physical_name,' ','_') as physical_name, FG.name as FileGroup from "& sqldatabase &".sys.database_files As DF RIGHT JOIN "& sqldatabase &".sys.filegroups As FG On DF.[data_space_id]=FG.[data_space_id]"
				NQTrace "GetFileGroup Query: " & Query

    			Set adoRec = SQL.RunSqlValue4(ServName, UserName, passwd, Query, 0, _
								    "y", 0, "", varErrorCode, varErrorMessage)
						    		    
				NQTrace "GetFileGroup: TypeName(adoRec)" & Typename(adoRec)		   
				NQTrace "GetFileGroup: Err.Number=" & Err.Number  
				NQTrace "GetFileGroup: varErrorCode=" & varErrorCode
				NQTrace	"GetFileGroup: varErrorMessage="&varErrorMessage


				If Not Err.Number = 0 Or Not varErrorCode = 0 Then
		
				    If Err.Number = 423 Then
					    strDetailMessage = "This version of this KS is only supported on" & ebCrLf & _
										    "AppManager 5.0.1 and higher agents, but this agent is" & ebCrLf & _
										    "version " & gstrAgentVersion & ".  If you need to run this KS on older" & ebCrLf & _
										    "agents such as this one, please check in and run the" & ebCrLf & _
										    "version of this KS that shipped with AppManager 5.0.1." & ebCrLf & ebCrLf & _
										    "Please refer to the documentation for this Knowledge" & ebCrLf & _
										    "Script for more information on how to resolve this issue."
				    NQTrace "GetFileGroup: " & strDetailMessage
				    
				    End If 'If Err.Number = 423 Then
				    
				    If Err.Number = DB_SEC_E_AUTH_FAILED Then
					    varErrorMessage = "Login failed for user [" & UserName & "]." 
					     NQTrace "GetFileGroup: " & varErrorMessage
				    
				    End If 'If Err.Number = DB_SEC_E_AUTH_FAILED
		
				    strDetailMessage = strDetailMessage & vbCrlf & _
				    					 "Error Message: " & varErrorMessage & vCrLf & _
							    			"Error Code: " & Err.Number & vbCrlf & _
							   			 "MO Error Code: " & CStr(varErrorCode)
					
					DoEvent Sev_Monitor_Issue,  "SQL query/command failed" , resname, strDetailMessage, True
       				GetFileGroup = fileGroupList
					Exit Function
				Else
				
					
					NQTrace "GetFileGroup: adoRec.EOF=" 
					NQTrace adoRec.EOF
					If adoRec.BOF And adoRec.EOF Then

						strDetailMessage = "No FileGroup data returned while executing query for db: " & sqldatabase
						DoEvent Sev_Monitor_Issue,  sqldatabase & ": No FileGroup data returned" , resname, strDetailMessage, True	
					    GetFileGroup = fileGroupList
					    Exit Function
					Else

			
						'if there are records then loop through the fields
						Do While NOT adoRec.Eof
						  'Dim thisData
				
							  Dim thisData, thisSpaceUsed
								
							  thisSpaceUsed = GetSpaceUsed(ServName, UserName, passwd, sqldatabase, CStr(adoRec("DFname")))
								
								
							  ' Creates a list.
							  Set thisData = CreateObject("System.Collections.SortedList")
							  thisData.Add "DFname", CStr(adoRec("DFname"))
							  thisData.Add "size", CDbl(adoRec("size"))
							  NQTrace "GetFileGroup: adoRecSpaceUsed= " &  CDbl(adoRec("SpaceUsed")) & "thisSpaceUsed=" & thisSpaceUsed
							  thisData.Add "SpaceUsed", Cdbl(thisSpaceUsed)
							  
							  
							  thisData.Add "max_size", CDbl(adoRec("max_size"))
							  thisData.Add "growth",  CDbl(adoRec("growth"))
							  thisData.Add  "is_percent_growth",  CStr(adoRec("is_percent_growth"))
							  thisData.Add  "physical_name",  CStr(adoRec("physical_name"))
							  thisData.Add  "FileGroup",  CStr(adoRec("FileGroup"))
							  thisData.Add "Server", ServName
							  
							  NQTrace "GetFileGroup: FileGroup=" & CStr(adoRec("FileGroup")) 
							  NQTrace "GetFileGroup: DFname=" & CStr(adoRec("DFname")) 
							  
							  
							  
							  'https://gist.github.com/simply-coded/feb68898fad5b900116b479035ab7f05
							 If Not fileGroupList.contains(CStr(adoRec("FileGroup"))) Then
								  ' wscript.echo "fileGroupList.Add : ",  thisKey
								  Dim thisGroup
					
								  ' Creates a list.
								  Set thisGroup = CreateObject("System.Collections.ArrayList")
								  thisGroup.Add thisData
								  NQTrace "GetFileGroup: FileGroup Modified " & CStr(adoRec("FileGroup"))
								 
								   
								  fileGroupList.Add CStr(adoRec("FileGroup")) , thisGroup
							Else
								NQTrace "GetFileGroup: FileGroup Add " & CStr(adoRec("FileGroup"))
								 
								  ' wscript.echo "fileGroupList.Modified : ",  Recordset("FileGroup"), Recordset("DFname")
					
								  fileGroupList.Item(CStr(adoRec("FileGroup"))).add thisData
							End If
						  adoRec.MoveNext
						Loop
							'Close the connection and recordset objects to free up resources
						adoRec.Close
						Set adoRec=Nothing
						NQTrace "GetFileGroup: fileGroupList.Count: " & fileGroupList.Count
					
						Set GetFileGroup =  fileGroupList
						
					End If ' If adoRec.BOF And adoRec.EOF Then
				
				End If ' Not Err.Number = 0 Or Not varErrorCode = 0
				
        End If 'If IOwnNode(ServName) Then
          

	NQTrace "GetFileGroup: End"
End Function



' Wrapper for NQExt.CreateEvent callback sh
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


Sub MyCreateData(i_info,legend,value,detail ,strObj) 'sh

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
		NQTrace "ThresholdSetting: t=" & t 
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


Function GetDisk(thisDrive, resname)
	Dim varTotal
      Dim varFree
        
   NQTrace "GetDisk: Start"
    On Error Resume Next
    Err.Clear      
    strProgID	= MyGetProgID("NetIQAgent.NT")
	  Set objNT = CreateObject(strProgID) 
	  If Err.Number <> 0 Then
		  strShortMsg = "Unable to initiate NT object"
		  NQTrace "GetDisk: " & strShortMsg
		  NQTrace "GetDisk: " & Err.Description
		  strDetailMessage = "Unable to use COM object NetIQAgent.NT. Error was:" & vbCrlf & vbCrlf & Err.Description
	  	 	DoEvent Sev_Monitor_Issue, strShortMsg, resname, strDetailMessage, True
       		Err.Clear
       		GetDisk = 0
  			 NQTrace "GetDisk: Error Exit"
		  On Error goto 0
		  Exit Function
	  End If	
		     
  	  Err.Clear
      NQTrace "GetDisk: Calling LDiskSpaceEx() with drive letter = " & thisDrive
      bOK = objNT.Disk.LDiskSpaceEx(thisDrive, varTotal, varFree)
      NQTrace "GetDisk: LDiskSpaceEx returned bOK = " & CStr(bOK) & ", Err.Number = " & Err.Number & ", Err.Desc = " & Err.Description
      If Err.Number <> 0 Then
      		strShortMsg = "Unable to Get Logical Disk for " & thisDrive
		  NQTrace "GetDisk: " & strShortMsg
		  NQTrace "GetDisk: " & Err.Description
		  strDetailMessage = "Unable to Get LogicalDisk info. Error was:" & vbCrlf & vbCrlf & Err.Description
	  	 	DoEvent Sev_Monitor_Issue, strShortMsg, resname, strDetailMessage, True
       		Err.Clear
       		GetDisk = 0
  			 NQTrace "GetDisk: Error Exit"
		  On Error goto 0
		  Exit Function
      End If
      
      dblTotal = CDbl(varTotal)
      dblFree = CDbl(varFree)

	  NQTrace "GetDisk: Return Total:" & varTotal & "bytes, Free: " & varFree &"bytes"
     
      ' Convert values from MO from Bytes to MegaBytes
      dblMBTotal = dblTotal / (1024.0 * 1024.0)
      'dblMBTotal = FormatNumber(dblMBTotal, 2)

      dblMBFree = dblFree / (1024.0 * 1024.0)
      'dblMBFree = FormatNumber(dblMBFree, 2)
	  NQTrace "GetDisk: Return Total:" & dblMBTotal & "MB, Free: " & dblMBFree &"MB"

	Set objNT = Nothing
	NQTrace "GetDisk: End"
	GetDisk = dblMBFree
End Function ' GetDisk


Function FileGroupCalc(databaseObj)
	Dim strEventMsg
	
	Dim i, j
		'databaseObj:SQL Server:VM89N010:Databases:QDB:177
	Dim objArray : objArray = Split (databaseObj, ":")
	Dim thisServer: thisServer = objArray(1)
	Dim thisDb: thisDb = objArray(3)
	Dim thisObjId: thisObjId = objArray(4)
	
	Dim fileGroupList
	Dim allFileGroup, allFGList
	
	  Set allFGList = CreateObject("System.Collections.SortedList")
	  
	Dim resname 

	resname = "SQLT_DatabaseObj = #" & thisObjId & ":" & databaseObj
	varResName = resname
	
	NQTrace "FileGroupCalc: resname= "& resname		
	NQTrace "FileGroupCalc: thisServer: " & thisServer & "; thisDb: " & thisDb
	Set fileGroupList = GetFileGroup(thisServer,thisDb)
	
	NQTrace "FileGroupCalc: GetFileGroup Return : " & Typename(fileGroupList)

	For i = 0 To fileGroupList.Count - 1
	strEventMsg = ""
	  Dim fileGroup: fileGroup= fileGroupList.GetKey(i)
	  allFileGroup = allFileGroup & fileGroup &","
	  
	  allFGList.Add UCase(fileGroup) ,fileGroup
	  
	  Dim thisPartitionList, thisPartition
	  'wscript.echo "=========================="
	  NQTrace "FileGroupCalc: " & fileGroup & " Start"
	  NQTrace "FileGroupCalc: =========================="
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
	        NQTrace "FileGroupCalc: "& fileGroup & " Is fixed (file_max_size=Null, growth=0)  "
	        thisTotal =  (fileGroupList.Item(fileGroup)(j)("size")/128.0)
	      End If 'If fileGroupList.Item(fileGroup)(j)("max_size") = -1
	      If fileGroupList.Item(fileGroup)(j)("max_size") > 0  and fileGroupList.Item(fileGroup)(j)("growth") > 0 then
	        NQTrace  "FileGroupCalc: "& fileGroup & "Auto Growth with max size (file_max_size>0, growth>0)  "
	       thisTotal = (fileGroupList.Item(fileGroup)(j)("max_size")/128.0)
	      End If 'If fileGroupList.Item(fileGroup)(j)("max_size") > 0 
		      
	      totalFileSizeMB = CDbl(totalFileSizeMB) + thisTotal
 		  strEventMsg = strEventMsg & fileGroupList.Item(fileGroup)(j)("DFname") &": " & thisUsed &" MB Used;"	

	        
	      If fileGroupList.Item(fileGroup)(j)("max_size") = -1  and fileGroupList.Item(fileGroup)(j)("growth") > 0 then
	        NQTrace  "FileGroupCalc: "& fileGroup & "Auto Growth with unlimit (file_max_size=NULL?growth>0) Partition Get Partition"
	        
	        Dim thisDrive: thisDrive = fso.GetDriveName(fileGroupList.Item(fileGroup)(j)("physical_name"))
	        
	        
	        If Not DriveSpace.contains(thisDrive) Then
				Dim thisDisk 
				thisDisk = GetDisk(thisDrive, resname)
				strEventMsg = strEventMsg & thisDrive & " Free "& thisDisk & "MB;" & vbCrlf
						
		        DriveSpace.Add thisDrive ,thisDisk 
	
	         End If 'if not DriveSpace.contains(thisDrive) then
		  Else
		  		
				strEventMsg = strEventMsg &  thisTotal &" MB Max;" & vbCrlf
	      End If

	        			  

	  Next
	
	  ' wscript.echo fileGroup, "(file_size??)before" , totalFileSizeMB
	
	  NQTrace  "FileGroupCalc: "& fileGroup & " DriveSpace.Count = " & DriveSpace.Count
	  For d = 0 To DriveSpace.Count - 1
	    NQTrace  "FileGroupCalc: "& fileGroup & "Drive: " & DriveSpace.GetKey(d) & DriveSpace.GetByIndex(d)
	    totalFileSizeMB = totalFileSizeMB + DriveSpace.GetByIndex(d)
	  Next ' For d = 0 To DriveSpace.Count

	  NQTrace  "FileGroupCalc: "& fileGroup &  "(file_size TotalMB): " & totalFileSizeMB
	  NQTrace  "FileGroupCalc: "& fileGroup & " (spaceUsed TotalMB): " & totalSpaceUsedMB
	  Dim usagePercent : usagePercent = Round( (totalSpaceUsedMB / totalFileSizeMB ) * 100 , 8)
	  Dim freeMB : freeMB = totalFileSizeMB -  totalSpaceUsedMB  

	  NQTrace  "FileGroupCalc: "& fileGroup & " Usage Percent: " &  usagePercent & "%"
	  NQTrace  "FileGroupCalc: "& fileGroup & " Free MB: " &  freeMB & "MB"
	  
       	
      Dim detailmsg
      detailmsg = "Database: " & thisDb & " FileGroup: " & fileGroup & vbCrlf  _
      				& "==========================" & vbCrlf _
      				& "Total File size: " & totalFileSizeMB &" MB" & vbCrlf _
      				& "Total Space Used: " & totalSpaceUsedMB &" MB" & vbCrlf _
      				& "Usage Percent: " & usagePercent &" %" & vbCrlf _
      				& "Free MB: " & freeMB &" MB" & vbCrlf 
      NQTrace "FileGroupCalc: ThresholdList.contains("& UCase(fileGroup) &"): " & ThresholdList.contains(UCase(fileGroup)) 
      
      Dim thisUsageThreshold : thisUsageThreshold = -1
      Dim thisFreeMBThreshold : thisFreeMBThreshold = -1
      If(len( trim(PRM_All_UsagePercent) ) ) Then
	      thisUsageThreshold = CDbl(PRM_All_UsagePercent)
	  End If
	  If (len( trim(PRM_All_FreeMB) ) ) Then
	      thisFreeMBThreshold = CDbl(PRM_All_FreeMB)
	  End If      
       	If ThresholdList.contains(UCase(fileGroup) )  Then    
   	      NQtrace "FileGroupCalc: ThresholdList.item(fileGroup)(0): " & ThresholdList.item(UCase(fileGroup))(0) 
	      NQtrace "FileGroupCalc: ThresholdList.item(fileGroup)(1): " & ThresholdList.item(UCase(fileGroup))(1) 
       	   thisUsageThreshold =  ThresholdList.Item(fileGroup)(0) 
       	   thisFreeMBThreshold =  ThresholdList.Item(fileGroup)(1)
       	   'Dim thisSetting
       	   'thisSetting = Array(thisUsageThreshold,thisFreeMBThreshold,1 )
       	   
       		'ThresholdList.Remove UCase(fileGroup)
       		'ThresholdList.Add UCase(fileGroup), thisSetting
       	End If 'If ThresholdList.contains(UCase(fileGroup) ) 
      
      NQTrace "FileGroupCalc: Sev_UsagePercent: " & Sev_UsagePercent
      NQTrace "FileGroupCalc: thisUsageThreshold("& typename(thisUsageThreshold) & "): " & thisUsageThreshold
	  NQTrace "FileGroupCalc: usagePercent("& typename(usagePercent) & "):" & usagePercent
	  NQTrace "FileGroupCalc: usagePercent >= thisUsageThreshold = " & (usagePercent >= thisUsageThreshold)
	      Dim thisDetail
       		
	
	 		If Sev_UsagePercent > 0 And thisUsageThreshold > -1 And usagePercent >= thisUsageThreshold Then
			  
			  thisDetail = fileGroup & " usage Percent: "& usagePercent &" >= " & thisUsageThreshold  & vbCrlf & detailmsg & vbCrlf & strEventMsg
			  DoEvent Sev_UsagePercent, thisDb & " FileGroup [" & fileGroup & "] Usage Percent has exceeded thresholds.", resname, thisDetail, True
       		
       		End If 'If Sev_UsagePercent > 0 

	  NQTrace "FileGroupCalc: Sev_FreeMb: "& Sev_FreeMb
      NQTrace "FileGroupCalc: thisFreeMBThreshold: " & thisFreeMBThreshold
	  NQTrace "FileGroupCalc: freeMB: " & freeMB

       	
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
	
	  NQTrace "FileGroupCalc: " & fileGroup & " End"
	  NQTrace "FileGroupCalc: =========================="
	Next 'For i = 0 To fileGroupList
	
	
	Dim msgDetail
	msgDetail = "Individual Threshold Setting: " & vbCrlf _
				& "------------------------------" & vbCrlf _
				& Replace( PRM_Threshold,";", vbCrlf ) & vbCrlf _
				& vbCrflf & vbCrlf _
				& thisDb  & " All fileGroup: " & vbCrlf _ 
				& "------------------------------" & vbCrlf _
				&  Replace (allFileGroup,",", vbCrlf)
				
	
	For i = 0 To ThresholdList.Count - 1

	  Dim tFileGroup: tFileGroup= ThresholdList.GetKey(i)
	  
	  NQTrace "FileGroupCalc: tFileGroup: " & tFileGroup
	  If Not allFGList.contains( tFileGroup )Then
	  'Dim tValue : tValue = ThresholdList.GetByIndex(i)
	  'If tValue(2) < 1 Then
	  
	  	DoEvent Sev_Monitor_Issue, "FileGroup [" & tFileGroup & "] Not Found in " & thisDb &".", resname, "Filegroup [" & tFileGroup &"] Not Found In db:" & thisDb & vbCrlf & "===========================" &vbCrlf  & msgDetail, True
	  
	  End If
	  'NQTrace "FileGroupCalc: tValue: " & Join(tValue, ",")
	  
    Next
	
	set fileGroupList = Nothing
	set fso = nothing


End Function ' FileGroupCalc

Function CompVal( _
  Str1, _
  Str2) 'sh 
  	NQTrace "CompVal: Str1=" & Str1 & ";Str2=" & Str2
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
			item1 = NQExt.Item(Str1,i,".")
		End If
		If (i > nCount2) Then
			item2 = "0"
		Else
			item2 = NQExt.Item(Str2,i,".")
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

Function CheckFileGroup()



'		NQTrace "PRM_Username: "& PRM_Username
'		NQTrace "PRM_Password: "& PRM_Password
'		NQTrace "PRM_PasswdHE: "& PRM_PasswdHE

 
      'NQTrace "SQLT_DatabaseF: " & SQLT_DatabaseF
'SQLT_DatabaseF: SQL Server:VM89N010:Databases:170
'resname = "SQLT_Server = SQL Server:" & strSQLServer
	
      NQTrace "CheckFileGroup: SQLT_DatabaseObj: " & SQLT_DatabaseObj
'SQLT_DatabaseObj: SQL Server:VM89N010:Databases:master:171~SQL Server:VM89N010:Databases:tempdb:172~SQL Server:VM89N010:Databases:model:173~SQL Server:VM89N010:Databases:msdb:174~SQL Server:VM89N010:Databases:ReportServer:175~SQL Server:VM89N010:Databases:ReportServerTempDB:176~SQL Server:VM89N010:Databases:QDB:177~SQL Server:VM89N010:Databases:NQCCDB:178~SQL Server:VM89N010:Databases:PIC_MON:179~SQL Server:VM89N010:Databases:NQRConfig:180~SQL Server:VM89N010:Databases:AC_Warehouse:181~SQL Server:VM89N010:Databases:AC_Configuration:182~SQL Server:VM89N010:Databases:DM_AMDB_VM89N010_QDB1:183~SQL Server:VM89N010:Databases:QDBBCE:184~SQL Server:VM89N010:Databases:QDBIEC:185~SQL Server:VM89N010:Databases:QDBFSTest:186~SQL Server:VM89N010:Databases:QDBPIC_201806:187~SQL Server:VM89N010:Databases:PIC_EMAP:188~SQL Server:VM89N010:Databases:PIC_SRMWEB:189
'resname = "SQLT_DatabaseObj = #" & g_objs(I).ObjId & ":" & g_objs(I).FullObj


  If (NQExt.IterationCount() = 1) Then
	    version = ""
	    NQExt.MCVersion "qsqla.dll", version
      
      'ENG235420 / ENG236722 - for loop added
	    For I = 1 To 5
		    If (version = "") Then
			    NQExt.NQSleep(40)
			    NQExt.MCVersion "qsqla.dll", version
			    NQTrace "CheckFileGroup: sleep and find version = " & version
		    Else
			    Exit For
		    End If
	    Next
	
	    NQTrace "CheckFileGroup: SQL MO version = " & version '7.5.17.0 

	    If (CompVal(version, "4.6") = 2) Then		
		    Dim eventMsg
		    eventMsg = "SQL_NearMaxConnect cannot run on the 4.3 or 5.0 version of the SQL module." & vbCrlf 
		    NQTrace "CheckFileGroup: " & eventMsg
		    eventMsg = eventMsg &  "Please contact NetIQ Technical Services for assistance." 
		    NQExt.MCAbort resname, eventMsg, FAILURE_EVENT_SEVERITY, True, True		
	    End If
		
	    progid = MyGetProgId("NetiQAgent.SQL")
	    Set SQL = CreateObject(progid)
	    
	    g_blnUseFailoverAPI = UseClusterFailoverAPI
  End If
  
	'Set fileGroupList = GetFileGroup(sqlserver, sqldatabase)
	Dim dblist : dblist = Split (SQLT_DatabaseObj, "~")
	For Each databaseObj In dblist
		NQTrace "CheckFileGroup: databaseObj=" & databaseObj 

		'Calc and create event data..
		FileGroupCalc(databaseObj)
		
		Set fileGroupList = Nothing 'Reset
		
	Next 'For Each databaseObj In dblist

End Function 'Function CheckFileGroup


Sub Main()
	Dim strDetailMessage

	
  ThresholdSetting()
  	
  CheckFileGroup()
  	
  'Main2
  If (Err.Number <> 0) Then
     strDetailMessage = Err.Description
  
     NQExt.CreateEvent 5, "Internal error", AKPID, strResName, 0, strDetailMessage, "", 0, False, False
  End If
  
  Set objDynamicLegend = Nothing
  
	
  Set ThresholdList = Nothing
  
	  
End Sub

'Origin SQL_NearMaxConnect Function,need to check


Class ObjStruct
	Public FullObj
	Public ServName
	Public ObjName
	Public ObjId
	Public V
End Class
Function BuildDynamicLegend( _
  strStaticDescription, _
  strDynamicDescription, _
  strOriginKsName, _
  strApplication, _
  strObjectTypeAndName, _
  strUnits, _
  strFullPath, _
  strFullPathDelimiter)

				NQTrace "BuildDynamicLegend: Start"
  Dim strDynamicLegendXML
  Dim strVersion

  Set objDynamicLegend = Nothing
  strDynamicLegendXML = ""
  
  Nqext.MCVersion "NQACUtil.dll", strVersion
  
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

' Extract server name, object name and object id
Sub ParseObj( _
  ServNum,  _
  ObjNum,   _
  ObjIdNum)
	Dim I


	NQTrace "ParseObj: Start"
	FullObj = SQLT_Server
	
	NQTrace "ParseObj: FullObj=" & FullObj 'SQL Server:VM89N010:165
	
	For I = 1 To g_objcnt
		Set m_objStruct = new ObjStruct
		Set g_objs(I) = m_objStruct
		g_objs(I).FullObj = NQExt.Item(SQLT_Server, I, ",")
		NQTrace "g_objs("& I &").FullObj: " & g_objs(I).FullObj
		'SQL Server:VM89N010:165
		g_objs(I).ServName = NQExt.Item(g_objs(I).FullObj, ServNum, ":")
		NQTrace "g_objs("& I &").ServNum: " & g_objs(I).ServNum
		g_objs(I).ObjName = NQExt.Item(g_objs(I).FullObj, ObjNum, ":")
		NQTrace "g_objs("& I &").ObjName: " & g_objs(I).ObjName
		g_objs(I).ObjId = NQExt.Item(g_objs(I).FullObj, ObjIdNum, ":")
		NQTrace "g_objs("& I &").ObjId: " & g_objs(I).ObjId
		g_objs(I).V = NQExt.Item(Detail_2, I, ",")
		NQTrace "g_objs("& I &").V: " & g_objs(I).V
	Next

End Sub

Function IAmCluster()

	NQTrace "IAmCluster: Start"
	If g_blnUseFailoverAPI Then 
	
		NQTrace "IAmCluster:  SQL.IsClusterMachine " &  SQL.IsClusterMachine 'False
	
		IAmCluster = SQL.IsClusterMachine
	Else 
		Dim objDummy
		On Error Resume Next
		Set objDummy = CreateObject("MSCluster.Cluster")
		
		NQTrace "IAmCluster:  obj is present even in non cluster machine " 
		
		IAmCluster = Err.Number=0	'obj is present even in non cluster machine
		Set objDummy = Nothing
		Err.clear	
		On Error goto 0		
	End If 	
End Function
	
Function GetOwnerNode( _
  Byval objCluster,  _
  strGroup)
  
		NQTrace "GetOwnerNode: Start" 
	Dim objGroup
	Dim strName
	
	On Error Resume Next
	Set objGroup = objCluster.ResourceGroups.Item(strGroup).OwnerNode
	strName = objGroup.Name
	NQTrace "GetOwnerNode: " & GetOwnerNode
	GetOwnerNode = strName
	Set objGroup = Nothing
	On Error goto 0
End Function

Sub GetVirtualServers( _
  Byval strMe, _
  byref strNodes)
  
		NQTrace "GetVirtualServers: Start" 
	Dim objCluster
	Dim objGroup
	Dim strGroup
	Dim strOwner
	Dim objRes
	Dim objProp
	Dim objROProp
	
	On Error Resume Next
	Set objCluster = createobject("MSCluster.Cluster")
	
	If Err.Number <> 0 Then
		DoEvent PRM_KSERR, "Unable to initiate MS Cluster object", "AKP_NULL", "", _
			"Unable to use COM object MSCluster.Cluster. Error was:" & vbCrlf & vbCrlf & Err.Description
		Err.Clear
		On Error goto 0
		Exit Sub
	End If
	
		NQTrace "GetVirtualServers: objCluster.Open" 
	objCluster.Open ""
	
	If Err.Number <> 0 Then
		'DoEvent PRM_KSERR, "Unable to connect to the cluster", "AKP_NULL", "", _
		'	"Could not open a connection to the local cluster. The error was:" & vbCrlf & vbCrlf & Err.Description
		Err.Clear
		On Error goto 0
		Exit Sub
	End If
	
	For Each objGroup In objCluster.ResourceGroups
		strGroup = objGroup.Name
		strOwner = GetOwnerNode(objCluster, strGroup)
		NQTrace "GetVirtualServers: 'QT " & "Owner of Group: " & strGroup & " Is " & strOwner & ", I am: " & strMe
		
		
		If UCase(strOwner) = UCase(strMe) Then	' If this nodes owns the group...
			'QT "So I am the owner"
			
			For Each objRes In objGroup.Resources
				'QT "Res: " & objRes.Name
				NQTrace "GetVirtualServers: objGroup.Resources Res:" &  objRes.Name & "objRes.TypeName: " & objRes.TypeName
				If UCase(objRes.TypeName) = "NETWORK NAME" Then

					For Each objProp In objRes.PrivateProperties
						
						NQTrace "GetVirtualServers: objRes.PrivateProperties:" &  objProp.Name & "objProp.Value: " & objProp.Value
						If UCase(objProp.Name) = "NAME" Then
							'QT "Prop: " & objProp.Name & " - " & objProp.Value
							strNodes = strNodes & "," & objProp.Value
						End If
						
					Next
				
				End If
						
			Next
			
		End If
		
	Next

	Set objCluster = Nothing
	Set objGroup = Nothing
	Set objRes = Nothing
	Set objProp = Nothing
	Set objROProp = Nothing
End Sub

Function GetVSNodes()
	Dim bRet
	Dim strNodes
	Dim strMe
	Dim prodType, agentVer, installDir

	NQTrace "GetVSNodes: Start"
	NQExt.GetAgentInfo prodType, agentVer, installDir
	
	NQTrace "GetVSNodes: agentVer="& agentVer  '9.2.0.569
	
	If CompVal(agentVer, "7.0.25142") = 2 Then
		strMe = NQExt.GetMachName()
	Else
		strMe = NQExt.GetFullMachName()
	End If
	strNodes = strMe
	
	NQTrace "GetVSNodes: strMe="& strMe 'VM89N010
	If IAmCluster Then
		If g_blnUseFailoverAPI Then 
			Dim strErrorMsg
			Dim strSQLServers
			strErrorMsg = SQL.GetSQLVirtualServers(strMe, strSQLServers)
			If strErrorMsg <> "" Then 
				Dim strShortMsg				
				strShortMsg = "Failed to retrieve list of SQL virtual servers details"				
				NQExt.CreateEvent PRM_KSERR, strShortMsg, AKPID, varResName , 0, strErrorMsg, "", 0, False, False 
			End If
			
		   NQTrace "GetVSNodes: g_blnUseFailoverAPI=true "& strMe & strSQLServers
	
			strNodes = strMe & strSQLServers			
		Else	
			GetVirtualServers strMe, strNodes
		End If
	End If
	
		   NQTrace "GetVSNodes: strNodes "& strNodes 'VM89N010
	GetVSNodes = strNodes		
End Function


' Is the SQL Server 7.x? or higher the reason we cannot sure servversion is coz that function is needs login details tt Eng79263
Function IsSQL7(I)
	NQTrace "IsSQL7: g_objs(I).V " & g_objs(I).V
	If (CLng(Left(g_objs(I).V,(InStr(1, g_objs(I).V, ".") - 1))) <= CLng(6)) Then
		IsSQL7 = False
	Else
		IsSQL7 = True
	End If

End Function


' Send data and event
Sub DataEvent(      _
  resname,        _
  CurConn,        _ 
  MaxConn,        _ 
  CurErrorCode,   _ 
  CurstrErrorMsg, _ 
  MaxErrorCode,   _
  MaxstrErrorMsg, _
  streamid)


  	NQTrace "DataEvent: resname=" & resname & ";streamid=" & streamid
  	
	Dim detailmsg
	Dim used
	Dim ManagedBySql

	ManagedBySql = False

	If (CurErrorCode < 0) Then
		CurConn = -1
		MaxConn = -1
		used = -1
		NQExt.MSActions Severity, "Failed to get # of current connections @" & g_objs(streamid).ServName, AKPID, resname, CurstrErrorMsg
		Exit Sub
	End If

	If (MaxErrorCode < 0) Then
		MaxConn = -1
		used = -1
		NQExt.MSActions Severity, "Failed to get # of max connections @" & g_objs(streamid).ServName, AKPID, resname, MaxstrErrorMsg
		Exit Sub
	End If

	If (IsSQL7(streamid) = True) Then
		If MaxConn = 0 Then
			ManagedBySql = True
			used = 0
		Else
			used = (CurConn/MaxConn) * 100
		End If
	End If

	If (DO_EVENT = "y") Then
		If (used > TH_CONN) Then
			Dim TempUsed
			If used <> 0 Then
				TempUsed = used / 100
			End If

	    	detailmsg = "The current number of used connections is " & CStr(CurConn) & NL & "The configured SQL Server max user connections is " & _
						CStr(MaxConn) & NL & "The percentage used is " & FormatPercent(used/100,2) & _
						"; >TH = " & CStr(TH_CONN) & NL & "Use sp_configure to reconfigure the max user connection, if needed." 	'Darrell Mod (Format statement)

  	NQTrace "DataEvent: resname=" & resname 
  	NQTrace "g_objs(streamid).ServName="& g_objs(streamid).ServName & ";detailmsg=" & detailmsg
  	
	    	NQExt.MSActions Severity, "User Connections Usage High @" & g_objs(streamid).ServName, AKPID, resname, detailmsg
		End If
	End If

  If (DO_DATA = "y") Then
		If (ManagedBySql = True) Then
			detaildata = BuildXMLNoPct(cstr(curconn), cstr(maxconn))
		Else
			Dim TempUsed1
			If used <> 0 Then
				TempUsed1 = used / 100
			End If
			Dim strCurConn
			Dim strMaxConn
			Dim strPctConnUsed
			Dim strDetailXML
			strCurConn = CStr(CurConn)
			strMaxConn = CStr(MaxConn)
			strPctConnUsed = cstr(FormatPercent(TempUsed1, 0))
			detaildata = BuildXML(strCurConn, strMaxConn, strPctConnUsed)
		End If
		Dim strDynamicLegendXML
		Dim strLegend
		Dim strXMLSchema
		
		strLegend = "User Connection Utilization^^% @" & g_objs(streamid).ServName
		
		strDynamicLegendXML = BuildDynamicLegend( _
		   "% User Connection Utilization", g_objs(streamid).ServName, "SQL_NearMaxConnect", _
		   "SQL", "SQLT_Server = SQL Server:" & g_objs(streamid).ServName, "%", g_objs(streamid).FullObj, ":")
		
		NQExt.CreateData g_objs(streamid).ServName, strLegend, strDynamicLegendXML, resname, used, detaildata,0
		
	End If
End Sub

Function BuildXMLNoPct( _
  CurrConnections, _
  MaxConnections)
  
  Dim detailXML

  On Error Resume Next

  detailXML = detailXML & "<?xml version='1.0'?>" 
  detailXML = detailXML & "<APPMANAGER>"
  detailXML = detailXML & "<EVENTDETAIL>"
  detailXML = detailXML & "<TABLE NAME="""" UUID="""">"                                     
	detailXML = detailXML & "<EXTENDEDNAME>Near Max Connection Details</EXTENDEDNAME>"
	detailXML = detailXML & "<CDEF>"                                                         
  detailXML = detailXML & "<CURRCONN NAME=""Current Connections"" Type=""String""/>"
  detailXML = detailXML & "<MAXCONN NAME=""Maximum Connections"" Type=""String""/>"
  detailXML = detailXML & "</CDEF>"
  detailXML = detailXML & "<R>"    
  detailXML = detailXML & "<CURRCONN>" & CurrConnections & "</CURRCONN>"
  detailXML = detailXML & "<MAXCONN>" & MaxConnections & " (SQL Server self-configuring option.)</MAXCONN>"
  detailXML = detailXML & "</R>"
  detailXML = detailXML & "</TABLE>"
  detailXML = detailXML & "</EVENTDETAIL>"   
  detailXML = detailXML & "</APPMANAGER>"
  
    	NQTrace "BuildXMLNoPct: detailXML=" & detailXML 
    	
  BuildXMLNoPct = detailXML

End Function

Function BuildXML( _
  CurrConnections, _ 
  MaxConnections,  _
  PctConnectionsUsed)
  
  Dim detailXML

  On Error Resume Next

  detailXML = detailXML & "<?xml version='1.0'?>" 
  detailXML = detailXML & "<APPMANAGER>"
  detailXML = detailXML & "<EVENTDETAIL>"
  detailXML = detailXML & "<TABLE NAME="""" UUID="""">"                                     
	detailXML = detailXML & "<EXTENDEDNAME>Near Max Connection Details</EXTENDEDNAME>"
	detailXML = detailXML & "<CDEF>"                                                         
  detailXML = detailXML & "<CURRCONN NAME=""Current Connections"" Type=""String""/>"
  detailXML = detailXML & "<MAXCONN NAME=""Maximum Connections"" Type=""String""/>"
  detailXML = detailXML & "<USEDCONN NAME=""% Connections Used"" Type=""String""/>"    
  detailXML = detailXML & "</CDEF>"
  detailXML = detailXML & "<R>"    
  detailXML = detailXML & "<CURRCONN>" & CurrConnections & "</CURRCONN>"
  detailXML = detailXML & "<MAXCONN>" & MaxConnections & "</MAXCONN>"
  detailXML = detailXML & "<USEDCONN>" & PctConnectionsUsed & "</USEDCONN>"    
  detailXML = detailXML & "</R>"
  detailXML = detailXML & "</TABLE>"
  detailXML = detailXML & "</EVENTDETAIL>"   
  detailXML = detailXML & "</APPMANAGER>"
  
  NQTrace "BuildXML: detailXML=" & detailXML
  
  BuildXML = detailXML

End Function

Function MyGetProgID( _
  progid)
  
	Dim version

	NQExt.MCVersion "netiqmc.exe", version
	MyGetProgID = NQExt.MCGetMOID (progid,AppManID)

  NQTrace "MyGetProgID: progid=" & progid 'NetiQAgent.SQL
End Function


Sub Main2()
	Dim passwd
	Dim detailmsg
	Dim CurConn
	Dim MaxConn
	Dim resname
	Dim CurErrorCode
	Dim CurstrErrorMsg
	Dim MaxErrorCode
	Dim MaxstrErrorMsg
 	Dim AgtMsg
	Dim Legend
	Dim detaildata
	Dim RetVal
 	Dim UserName
	Dim label
	Dim I
	Dim ServName
	Dim progid
	Dim strSQLServer
	Dim strData1
	Dim strData2
	Dim strData3	
	Dim Row
	Dim strAuthErr
	NL = Chr(10)

  NQTrace "Main2: Start" 
  	'178197
	On Error Resume Next

      NQTrace "Main2 - Entering ..."

	 NQTrace "Main2: SQLT_Server:" & SQLT_Server
	
	If SQLT_Server <> "" Then
		If Instr(SQLT_Server, ":") > 0 Then
			strSQLServer = NQExt.Item(SQLT_Server, 2, ":")
		Else
			strSQLServer = SQLT_Server
		End If
	Else
		strSQLServer = NQExt.Item(SQLT_DatabaseObj, 2, ":") ' We always drop on an object at least!
	End If

	resname = "SQLT_Server = SQL Server:" & strSQLServer
		
      NQTrace "Main2: strSQLServer = " & strSQLServer 'VM89N010

  If (NQExt.IterationCount() = 1) Then
	    version = ""
	    NQExt.MCVersion "qsqla.dll", version
      
      'ENG235420 / ENG236722 - for loop added
	    For I = 1 To 5
		    If (version = "") Then
			    NQExt.NQSleep(40)
			    NQExt.MCVersion "qsqla.dll", version
			    NQTrace "Main2: sleep and find version = " & version
		    Else
			    Exit For
		    End If
	    Next
	
	    NQTrace "Main2: SQL MO version = " & version '7.5.17.0 

	    If (CompVal(version, "4.6") = 2) Then		
		    Dim eventMsg
		    eventMsg = "SQL_NearMaxConnect cannot run on the 4.3 or 5.0 version of the SQL module." & vbCrlf 
		    eventMsg = eventMsg &  "Please contact NetIQ Technical Services for assistance." 
		    NQExt.MCAbort resname, eventMsg, FAILURE_EVENT_SEVERITY, True, True		
	    End If
		
	    progid = MyGetProgId("NetiQAgent.SQL")
	    Set SQL = CreateObject(progid)

	    ' Parse the obj list
	    g_objcnt = NQExt.ItemCount(SQLT_Server, ",")
	    Redim Preserve g_objs(g_objcnt+1)
	    ParseObj 2, 2, 3
	    varResName = resname
	    
	    NQTrace "Main2: varResName = " & varResName  'SQLT_Server = SQL Server:VM89N010
	    
	    g_blnUseFailoverAPI = UseClusterFailoverAPI
  End If

	passwd = ""
	UserName = UName
	For I = 1 To g_objcnt
		resname = "SQLT_Server = #" & g_objs(I).ObjId & ":" & g_objs(I).FullObj
              NQTrace "Main2: Executing on SQL object -> " & resname 'SQLT_Server = #:SQL Server:VM89N010:165
              
		ServName = g_objs(I).ServName
              NQTrace "Main2: ServName = " & ServName 'VM89N010
		strData1 = ""
		strData2 = ""		
		strData3 = ""		
		If IOwnNode(ServName) Then
		    If UserName <> "" Then
				label = "sql$" & g_objs(I).ServName
																'sql$VM89N010 				'fileadmin
	            NQTrace "Main2: Calling GetContextEx for label = " & label & " UserName=" & UserName 
				RetVal = NQExt.GetContextEx ("label", label, "sub-label", UserName, "val1", passwd)
																    'False
	            NQTrace "Main2: GetContextEx returned RetVal = " & CBool(RetVal) & " (Not found if False)"
	            NQTrace "Main2:label = " & label	'sql$VM89N010
          End If 
          
	            NQTrace "Main2: Username = " & Username & "; Password= " & passwd
          			'Main2: Username = fileadmin; Password= G&zFk2}GCFBUQTPEAD
          			
			 If UserName <> "" And passwd = "" Then
            
              strAuthErr = "Warning - Unable to retrieve a password for" & NL
              strAuthErr = strAuthErr & "SQL login " & UserName & ", so attempting to use Windows" & NL
              strAuthErr = strAuthErr & "authentication." & NL
              NQExt.MSActions 14, "SQL authentication failed for " & ServName, AKPID, resname, strAuthErr
              UserName = ""
           End If

          
          NQTrace "Main2: GetFileGroup: ServName="& ServName &"; UserName="& UserName
          GetFileGroup ServName, UserName, passwd 
          NQTrace "Main2: GetFileGroup: End"
           
			If (IsSQL7(I) = True) Then
              NQTrace "Main2: For SQL 7 instance, calling RunSQLValue3 with ServName = " & ServName & ", UserName = " & UserName & "      "
              NQTrace "Main2:             passwd = " & passwd & "             "
               Query = "Select count(*) from master..sysprocesses where spid > 5"
              NQTrace "Main2: Query: " & Query
              
				Row = SQL.RunSqlValue3(ServName, UserName, passwd, True, Query , 0, "y", 1, "", AgtMsg, CurErrorCode, CurstrErrorMsg, Legend)
              NQTrace "Main2: RunSQLValue3 returned Row = " & Row & ", AgtMsg = "& vbCrlf & AgtMsg & vbCrlf &"==================="
              
              NQTrace "Main2: RunSQLValue3 returned Errorcode = " & CurErrorCode & ", ErrorMessage = " & CurstrErrorMsg & "            "
              
              
                              
                              
				For ix = 1 To len(AgtMsg)
					If isnumeric(mid(AgtMsg, ix, 1) ) Then
	   					strData1 = strData1 & mid(AgtMsg, ix, 1)
                        NQTrace "SQL_NearMaxConnect: strData1 = " & strData1 
					End If
				Next
				CurConn = strData1
			Else
                              NQTrace "Main2: For non-SQL 7 instance, calling RunSQLValue3 with ServName = " & ServName & ", UserName = " & UserName & "      "
                              NQTrace "Main2:             passwd = " & passwd & "             "
              Query = "select count(*) from master..sysprocesses where spid > 9"
              NQTrace "Query: " & Query


				Row = SQL.RunSqlValue3(ServName, UserName, passwd, True, Query , 0, "y", 1, "", AgtMsg, CurErrorCode, CurstrErrorMsg, Legend)
                              NQTrace "Main2: RunSQLValue3 returned Row = " & Row & ", AgtMsg = "& vbCrlf  & AgtMsg & vbCrlf & "================="
                              NQTrace "Main2: RunSQLValue3 returned Errorcode = " & CurErrorCode & ", ErrorMessage = " & CurstrErrorMsg & "            "
				For ix = 1 To len(AgtMsg)
					If isnumeric(mid(AgtMsg, ix, 1) ) Then
	   					strData2 = strData2 & mid(AgtMsg, ix, 1)
                          NQTrace "Main2: strData2 = " & strData2 
					End If
				Next
				CurConn = strData2
			End If
			Query = "select value from syscurconfigs where config = 103"
                      NQTrace "Main2: Calling RunSQLValue3 again to get value of config=103 from syscurconfigs                    "
			Row = SQL.RunSqlValue3(ServName, UserName, passwd, True, Query, 0, "n", 0, "value", AgtMsg, MaxErrorCode, MaxstrErrorMsg, Legend)
                      NQTrace "Main2: Second call to RunSQLValue3 returned Row = " & Row & ", AgtMsg = " & AgtMsg & "            "

	
			For ix = 1 To len(AgtMsg)
				If isnumeric(mid(AgtMsg, ix, 1) ) Then
					strData3 = strData3 & mid(AgtMsg, ix, 1)
				End If
			Next
			MaxConn = strData3
	
			DataEvent resname, CurConn, MaxConn, CurErrorCode, CurstrErrorMsg, MaxErrorCode, MaxstrErrorMsg, I
		End If
	Next

      NQTrace "Main2: Main2 - Exiting ... "
	'178197
	On Error goto 0

End Sub
]]>
</Script>
</ScriptDef>

