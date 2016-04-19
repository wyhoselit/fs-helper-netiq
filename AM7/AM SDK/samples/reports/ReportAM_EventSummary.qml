<PROLOGUE>
<![CDATA[

]]>
</PROLOGUE>


<KSID>
  <Type>Report</Type>
  <Name>ReportAM_EventSummary</Name>
  <Desc>Event Summary Report</Desc>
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
  <Type name="REPORT_MQDB"></Type>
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
  <Desc>Displays the event information of selected job(s) and/or Knowledge Script(s).</Desc>
  <Param name="EVENTOK">
    <Desc>When click OK, this script will be called</Desc>
    <Delim>^</Delim>
    <ReqInput>0</ReqInput>
    <I_Type>I_KPPSCRIPTEXTENSION("QDBBrowserExtRptPk.vbs", "DoQDBConnectionInfo()", EVENTOK)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_DATASOURCE">
    <Desc>QDB Server Name</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>256</Size>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_INITIALCATALOG">
    <Desc>QDB Database Name</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>256</Size>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DataSource">
    <Desc>Data source</Desc>
    <Type>String</Type>
    <Size>128</Size>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_SELECTOR">
    <Desc>Select computer(s)</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>2300</Size>
    <ReqInput>1</ReqInput>
    <I_Type>I_KPPSCRIPTEXTENSION("QDBBrowserExtRptPk.vbs", "DoQDBCptrWizard("10","15","15")", READONLY)</I_Type>
    <Parent>DataSource</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_VIEWIDLIST">
    <Desc>View ID List</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>1000</Size>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_V">
    <Desc>View selected</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>1000</Size>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_SERVERGROUPLIST">
    <Desc>Server Group ID List</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>1000</Size>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_S1">
    <Desc>Server Group(s) 1 Selected</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>2000</Size>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_S2">
    <Desc>Server Group(s) 2 Selected</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>2000</Size>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_SGVIEWIDLIST">
    <Desc>Server Group View ID List</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>1000</Size>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_MACHINELIST">
    <Desc>Computer ID List</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>1000</Size>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_M">
    <Desc>Computer(s) selected</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>2000</Size>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_FILTER">
    <Desc>Wizard filter</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>50</Size>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_KSLIST">
    <Desc>Select Knowledge Script(s)</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>2000</Size>
    <Value>ALL</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_KPPSCRIPTEXTENSION("QDBBrowserExtRptPk.vbs", "DoQDBKSNameBrowserMultiSelect("1")", READONLY)</I_Type>
    <Parent>DataSource</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_JOBLIST">
    <Desc>Select job(s)</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>1000</Size>
    <Value>ALL</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_KPPSCRIPTEXTENSION("QDBBrowserExtRptPk.vbs", "DoQDBChildJobListBrowser("1")", READONLY)</I_Type>
    <Parent>DataSource</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_STATUS">
    <Desc>Event status</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>20</Size>
    <Value>ALL</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_KPPSCRIPTEXTENSION("QDBBrowserExtRptPk.vbs", "DoQDBEventStatusListBrowser()", READONLY)</I_Type>
    <Parent>DataSource</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_TIMESELECTOR">
    <Desc>Select time range for last occurrence</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>1024</Size>
    <Value>Sliding Time: 1 Month; End Now = Yes</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_KPPSCRIPTEXTENSION("QDBBrowserExtRptPk.vbs", "DoQDBTimeBrowserEx("0")", READONLY)</I_Type>
    <Parent>DataSource</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_STARTDAY">
    <Desc>Start Day</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>40</Size>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_ENDDAY">
    <Desc>End Day</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>40</Size>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_FUZZYTIME">
    <Desc>Use Fuzzy Time? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_FUZZTIMEUNITTIME">
    <Desc>UNITTIME</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>360</Max>
    <Value>1</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_FUZZTIMETYPE">
    <Desc>FUZZYTIME</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>1000</Max>
    <Value>202</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_FUZZTIMECURRENT">
    <Desc>Set End Time Today? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="ReportSetting">
    <Desc>Report settings</Desc>
    <Type>String</Type>
    <Size>128</Size>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="EventDetailSize">
    <Desc>Limits the size of Event Detail.</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>2000</Max>
    <Value>200</Value>
    <Unit>#</Unit>
    <ReqInput>1</ReqInput>
    <Parent>ReportSetting</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_PARAMINCLUDE">
    <Desc>Include parameter help card? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_COMBOBOX("y", "n")</I_Type>
    <Parent>ReportSetting</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_FOLDERDISPLAY">
    <Desc>Select output folder</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>255</Size>
    <Value>EventSummary and unique folder name</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_KPPSCRIPTEXTENSION("QDBBrowserExtRptPk.vbs", "DoQDBFolderBrowser()", READONLY)</I_Type>
    <Parent>ReportSetting</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_LAYOUTFOLDER">
    <Desc>Output Folder</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>255</Size>
    <Value>EventSummary</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_DOCNAME">
    <Desc>Document File Name</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>255</Size>
    <Value>default.htm</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_FOLDERPREFIX">
    <Desc>Output Folder Prefix</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>255</Size>
    <Value>EventSummary</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_FOLDERTYPE">
    <Desc>Output Folder Type</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>2</Max>
    <Value>1</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_JOBIDYN">
    <Desc>Add job ID to output folder name? (y/n)</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>10</Size>
    <Value>n</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_COMBOBOX("y","n")</I_Type>
    <Parent>ReportSetting</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_INDEXREPORTTITLE">
    <Desc>Select properties</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>255</Size>
    <Value>Event Summary</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_KPPSCRIPTEXTENSION("QDBBrowserExtRptPk.vbs", "DoQDBPropertyBrowser()", READONLY)</I_Type>
    <Parent>ReportSetting</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_INDEXTIMESTAMP">
    <Desc>Add time stamp to title? (y/n)</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>10</Size>
    <Value>n</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_COMBOBOX("y","n")</I_Type>
    <Parent>ReportSetting</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_INDEXCOMPANY">
    <Desc>Index-Company</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>1024</Size>
    <Value>NetIQ</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_INDEXAUTHOR">
    <Desc>Index-Author</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>1024</Size>
    <Value>AppManager</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_INDEXDESCRIPTION">
    <Desc>Index-Description</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>1024</Size>
    <Value>Displays the event information of selected job(s) and/or Knowledge Script(s).</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_INDEXCUSTOMPROP1">
    <Desc>Index-Custom1</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>1024</Size>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_INDEXCUSTOMPROP2">
    <Desc>Index-Custom2</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>1024</Size>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_INDEXCOMPONENT">
    <Desc>Index-Component</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>1024</Size>
    <Value>Events</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_INDEXEXPIRES">
    <Desc>Index-Expires</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>1000</Max>
    <Value>60</Value>
    <Unit> Days</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="EventNotice">
    <Desc>Event notification</Desc>
    <Type>String</Type>
    <Size>128</Size>
    <ReqInput>0</ReqInput>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DO_EVENT">
    <Desc>Event for report success? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_COMBOBOX("y", "n")</I_Type>
    <Parent>EventNotice</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_SEVERITYSUCC">
    <Desc>Severity level for report success</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>35</Value>
    <Unit> SevLevel</Unit>
    <ReqInput>0</ReqInput>
    <Parent>EventNotice</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_SEVERITYNODATA">
    <Desc>Severity level for report with no data</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>25</Value>
    <Unit> SevLevel</Unit>
    <ReqInput>0</ReqInput>
    <Parent>EventNotice</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_SEVERITYFAIL">
    <Desc>Severity level for report failure</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>5</Value>
    <Unit> SevLevel</Unit>
    <ReqInput>0</ReqInput>
    <Parent>EventNotice</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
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
  <Script language="VBScript">
<![CDATA['### Copyright (c) 1995 - 2004 NetIQ Corp. All rights reserved.
'###
'### Filename:  ReportAM_EventSummary.qml
'### Branch:    main
'### $Revision: #1 $
'###
'### ReportAM_EventSummary.qml
'### Summary of event information
'###

Dim bHasData
'Stored Procedure Name and time out
Const cstrStoredProc= "NetIQrpEventSummary"
Dim resmsg 
Const PRM_CREATESUCCESS     = "Report created successfully."
Const PRM_CREATEFAILED      = "Report creation failed."
Const PRM_CREATENODATA      = "No data for report."
Const PRM_ROWSTYLE 		= "Style = 'height:auto'"
Const PRM_COLHEADCOLOR 	= "class=TableHeader"
Const PRM_ROWDETCOLOR 	= "class=TableBodyEven"
'Default alignment for rows values is right
Const PRM_COLALIGNLEFT	= " style='TEXT-ALIGN: left'"	'Exception alignment to the left
Const PRM_COLALIGNCTR	= " style='TEXT-ALIGN: center'"	'Exception alignment to the center
Const PRM_VERTSPACE		= "10pt"
Const PRM_TWELVEOCLOCK	= "12:00:00 AM"

Sub Main()

    resmsg = "REPORT_MQDB = " & REPORT_MQDB 
    bHasData = False
    Dim Detailmsg
	Dim nCount    
    Dim ReportObj
    Dim ReportSec
    Set ReportObj = CreateObject("NETIQREPORT.ReportObject")
    Dim secset
	Dim objLayout   'As Object
	Dim strTemp
	Dim strChildTitle


    ' map standard parameters into report object 
    with ReportObj
	'Data source db
	.DATASOURCE		= PRM_DATASOURCE
	.INITIALCATALOG		= PRM_INITIALCATALOG
	'Output file/folder
	.LAYOUTFOLDER		= PRM_LAYOUTFOLDER
	.DOCNAME		= PRM_DOCNAME
	.FOLDERPREFIX		= PRM_FOLDERPREFIX
	.FOLDERTYPE		= PRM_FOLDERTYPE
	If PRM_JOBIDYN = "y" Then .JOBID = CStr(NQEXT.GetJobID())
	 'Report Properties
	 If (PRM_INDEXTIMESTAMP = "n") Then 
	  .INDEXREPORTTITLE	= PRM_INDEXREPORTTITLE
	 Else
	  .INDEXREPORTTITLE	= PRM_INDEXREPORTTITLE & " " & CStr(Now())
        End If
	'Time properties
	If (PRM_FUZZYTIME <> "y")  Then
	  .STARTDAY		= CDate(PRM_STARTDAY)
	  .ENDDAY		= CDate(PRM_ENDDAY)
	End If
	.FUZZYTIME 		= PRM_FUZZYTIME
	.FUZZTIMEUNITTIME 	= PRM_FUZZTIMEUNITTIME
	.FUZZTIMETYPE 	  	= PRM_FUZZTIMETYPE
	.FUZZTIMECURRENT 	= PRM_FUZZTIMECURRENT
	.INDEXCOMPANY		= PRM_INDEXCOMPANY
	.INDEXAUTHOR		= PRM_INDEXAUTHOR
	.INDEXDESCRIPTION 	= PRM_INDEXDESCRIPTION
	.INDEXCUSTOMPROP1 	= PRM_INDEXCUSTOMPROP1
	.INDEXCUSTOMPROP2 	= PRM_INDEXCUSTOMPROP2
	.INDEXCOMPONENT 	= PRM_INDEXCOMPONENT
	.INDEXEXPIRES		= PRM_INDEXEXPIRES
	.Initialize		' initialize the report object 
	Detailmsg = "The report is located in <" & .PathAndFileName & "> <" & .Hyperlink & "> "
	strChildTitle = "Time Range: " & FormatDateTime(.StartDateTime, vbShortdate) & " " & FormatDateTime(.StartDateTime, vbLongtime) & _
	    " To " & FormatDateTime(.EndDateTime, vbShortdate) & " " & FormatDateTime(.EndDateTime, vbLongtime)
	.CHILDSUBTITLE2 = strChildTitle
    End With 

    'access to the ADO Data Source 
    Dim DS
    Set DS = CreateObject("NETIQReport.ADODataSource")
    With DS
		.Initialize ReportObj
		'Call stored procedure to get the data 
		If .Prepare(cstrStoredProc) = False Then
            pError_Handler ReportObj.Layout, Err, "Main", "Problem with database connection"
			Exit Sub
		End If
		If PRM_SGVIEWIDLIST = vbNullstring Then
		    .AddParameter("@ViewIDList")	 = PRM_VIEWIDLIST
		Else
		    .AddParameter("@ViewIDList")	 = PRM_SGVIEWIDLIST
		End If
		.AddParameter("@ServerGroupList")	 = PRM_SERVERGROUPLIST
		.AddParameter("@MachineList")		 = PRM_MACHINELIST
        .AddParameter("@KsList") = PRM_KSLIST
        .AddParameter("@JobList") = PRM_JOBLIST
        .AddParameter("@Status") = PRM_STATUS
		.AddParameter("@startdaytime")        	 = ReportObj.StartDateTime
		.AddParameter("@enddaytime")		 = ReportObj.EndDateTime
		If .Execute = False Then
            pError_Handler ReportObj.Layout, Err, "Main", "Problem stored procedure execution"
		End If
    End With

    If (Not DS.Recordset.BOF And Not DS.Recordset.EOF) Then
    	DS.Recordset.MoveFirst()
    End If
   	nCount = 1
	While (Not DS.Recordset.EOF)
		bHasData = True
		If (nCount = 1) Then
		  	If (GenerateHTMLTable(ReportObj.Layout,DS.Recordset,0, PRM_ROWSTYLE, PRM_COLHEADCOLOR, PRM_ROWDETCOLOR) = False) Then
	    		ReportObj.Layout.LogMessage "error in generatehtml"
		    End If
		    DS.Recordset.MoveFirst()
		End If
		Set secset = DS.Recordset.NextRecordset()
		If (Not secset.EOF And Not secset.BOF) Then
			secset.MoveFirst()
		End If
	    Set objlayout = CreateObject("AMLAYOUT.Layout")
	    With objLayout
	        .Company 		= PRM_INDEXCOMPANY
    	    .Author 		= PRM_INDEXAUTHOR
	        .Description 	= PRM_INDEXDESCRIPTION
    	    .Custom1 		= PRM_INDEXCUSTOMPROP1
        	.Custom2 		= PRM_INDEXCUSTOMPROP2
			.Component		= PRM_INDEXCOMPONENT
			.DataSource		= PRM_DATASOURCE
			.ExpiresInXDays	= PRM_INDEXEXPIRES

			If .GetSetting("EmbedStyleSheet") = "0" Then
				.EmbedStyleSheet = False
			Else
				.EmbedStyleSheet = True
			End If
	        .OutputDirectory	= ReportObj.Layout.OutputDirectory
	        .DocumentName 		= PRM_DOCNAME & CStr(nCount) & ".htm"
			'Obtain start and end datetime
			.StartDate			= ReportObj.Layout.StartDate
			.EndDate			= ReportObj.Layout.EndDate
			.Title				= ReportObj.Layout.Title
	        .CenterDocument 	= False
    	    .BeginReport 		vbNullstring
	        .AddHeader ReportObj.Layout.Title, vbNullstring
    	    strTemp = "For " & DS.Recordset.Fields(0).Name & ": " & DS.Recordset(0)
    	    .AddSubHeader strTemp,""
    	    .AddSubHeader strChildTitle,""
    	    .AddVerticalSpace	PRM_VERTSPACE
    	    .BeginHyperlink PRM_DOCNAME,""
    	    .WriteLine "RETURN TO MASTER" , True
    	    .EndHyperlink()
    	    .AddVerticalSpace   PRM_VERTSPACE
		End With	
		If (GenerateHTMLTable(objLayout,secset,-1, PRM_ROWSTYLE, PRM_COLHEADCOLOR, PRM_ROWDETCOLOR) = False) Then
		   	ReportObj.Layout.LogMessage "error in generatehtml"
		End If
		ReportObj.Layout.LogMessage "HTML table generated for recordset:" & CStr(nCount)
		With ObjLayout
    	    .WriteLine "<p>    </p>",True
       	    .BeginHyperlink "#top",""
    	    .WriteLine "TOP" , True
    	    .EndHyperlink()
    	    .WriteLine "<p>    </p>",True
			.BeginHyperlink PRM_DOCNAME,""
    	    .WriteLine "RETURN TO MASTER" , True
    	    .EndHyperlink()
			.AddFooter vbNullstring
	    	.EndReport
	    End With 
   		Set objlayout = Nothing
		DS.Recordset.MoveNext()
		nCount = nCount + 1
	Wend 

    'Generate parameter table
    If (PRM_PARAMINCLUDE = "y") Then
 	With ReportObj
	    .Layout.LogMessage "Parameter Table begin"
	    .Layout.AddVerticalSpace ReportObj.VerticalSpace
	    .CreateTable(2)
	    .TableHeader
	    .TableText  "Parameter"
	    .TableText  "Value"
	    .TableRow "View", PRM_V
	    .TableRow "Server Group", PRM_S1 & PRM_S2
	    .TableRow "Computer", PRM_M
	    .TableRow "Knowledge Script(s)", PRM_KSLIST
	    .TableRow "Job ID", PRM_JOBLIST
	    .TableRow "Event Status", PRM_STATUS
	    .TableRow "Start Date Time", FormatDateTime(ReportObj.StartDateTime, vbShortdate) & " " & FormatDateTime(ReportObj.StartDateTime, vbLongtime)
	    .TableRow "End Date Time", FormatDateTime(ReportObj.EndDateTime, vbShortdate) & " " & FormatDateTime(ReportObj.EndDateTime, vbLongtime)
	    .TableRow "Report Description", PRM_INDEXDESCRIPTION
	    .TableRow "Report Creation Date Time", CStr(Now()) 				   
	    .Table.EndTable
	End With 
    End if

    With ReportObj
	.Layout.LogMessage "Report Script finished"
	.Layout.AddFooter vbNullString
	.Layout.EndReport
    End With

    If (DO_EVENT = "y") Then
	If ReportObj.Layout.HasData = 1 And bHasData <> False Then
	    NQEXT.CreateEvent PRM_SEVERITYSUCC, PRM_CREATESUCCESS, AKPID, resmsg, 0, Detailmsg, "AppManager Report", 1001, 0, False
	Else
	    Detailmsg = "The report has no data."
	    NQEXT.CreateEvent PRM_SEVERITYNODATA, PRM_CREATENODATA, AKPID, resmsg, 0, Detailmsg, "AppManager Report", 1001, 0, False
	End If	
    End If
    Set DS = Nothing
    Set ReportObj = Nothing

End Sub

Private Sub pError_Handler(ByRef objrLayout, ByRef Err, ByVal strProcName, ByVal strAddComment)
'General error logging routine
'Parameters
'   objrLayout		Layout object
'   Err			VB Error Object
'   strProcName		Sub/Function Name where error occurred
'   strAddComment	Additional helpful comment in debugging/error tracking
    
    Dim strErrStatement

    With Err
	'Assemble Error statement
         strErrStatement = "Number: " & CStr(.Number) & "; Description: " & Trim(.Description) & "; Comment: " & Trim(strAddComment) & "; Source: " & .Source
        With objrLayout
		.LogMessage strErrStatement
		.HasData  = FALSE
		.AddFooter vbNullString
		.EndReport
	End With
        'Log Error Statement into Error Log File
	NQEXT.CreateEvent PRM_SEVERITYFAIL, PRM_CREATEFAILED, AKPID, resmsg, 0, strErrStatement, "AppManager Report", 1001, 0, False
        'Clear Error Object Properties
        .Clear
    End With

End Sub

Private Function GenerateHTMLTable( _
    ByRef objrLayout, _
    ByRef recSet, _
    Byval intColToHyperLink,_
    Byval strvRowStyle, _
    ByVal strvColHeadingColor, _
    ByVal strvRowDetailColor)
'Generates the HTML table
'Parameters
'   objrLayout			Layout Object
'   varrRec             Array containing the data records
'   varrColumnHeadings  Array containing the column headings
'   objrTable           Layout's table object
'   intvCols            Number of columns in data records array
'   lngvRows            Number of rows in data records array
'   strvRowStyle        Row Style
'   strvColHeadingColor Column Heading Color
'   strvRowDetailColor  Row Detail Color
'Returns
'   True                Procedure success
'   False               Procedure fail

    On Error Resume Next

    GenerateHTMLTable = False

    Dim intCol  'As Integer
    Dim lngRow  'As Long
    Dim intvCols
    Dim lngvRows
    Dim strMachineBef
    Dim strMachineAft
    Dim strMachineVal
    Dim strLegendBef
    Dim strLegendAft
    Dim strLegendVal
    Dim strDateTime
    Dim varrColumnHeadings
    Dim flds
    Dim objrTable
    Dim nCount
    Dim strTemp
    Dim strTemp2
    Dim retCode
	
    objrLayout.LogMessage "HTML table begin"
    intvCols = recSet.Fields.Count
	Redim varrColumnHeadings(intvCols + 1)
   	Set flds = recSet.Fields
    For intCol = 0 To intvCols - 2
        varrColumnHeadings(intCol) = flds(intCol).Name
        If Err.Number <> 0 Then
            pError_Handler objrLayout, Err, "GenerateHTMLTable", "Column list " & CStr(intCol)
            Exit Function
        End If
    Next
   	Set objrTable = objrLayout.Table(intvCols)
    Set flds = Nothing
    With objrTable
        If Err.Number <> 0 Then
            pError_Handler objrLayout, Err, "GenerateHTMLTable", "Layout Table Object"
            Exit Function
        End If
        .StartTable vbNullstring
        .AddRow strvRowStyle

        If Err.Number <> 0 Then
            pError_Handler objrLayout, Err, "GenerateHTMLTable", "Layout Table Properties"
            Exit Function
        End If
        
        For intCol = 0 To intvCols -2 ' ignore the last column event long message
            .AddText varrColumnHeadings(intCol), strvColHeadingColor
        Next
		objrLayout.LogMessage "Column headings done"

        If Err.Number <> 0 Then
            pError_Handler objrLayout, Err, "GenerateHTMLTable", "Layout Table Column Headings"
            Exit Function
        End If
        nCount = 1
        While (Not recSet.EOF)
		    .AddRow strvRowStyle
		    For intCol = 0 To intvCols - 2
		    	If (intColToHyperLink = intCol) Then
		    		.AddColumn strvRowDetailColor
		    		objrlayout.BeginHyperLink objrlayout.DocumentName & CStr(nCount) & ".htm",""
					objrlayout.WriteLine pstrIsNull(recSet(intCol)), True
		            objrlayout.EndHyperLink
		    	Else
					.AddColumn strvRowDetailColor & PRM_COLALIGNLEFT
					If (recSet.Fields(intCol).Name = "Event Detail") Then
						If (IsNull(recSet(intCol)) = False) Then
							strTemp = recSet(intCol)
						Else
							strTemp = recSet(intCol + 2)
						End If
						strTemp = pstrIsNull(strTemp)
						If (Left(strTemp,5) = "<?xml") Then
							'convert to text
							objrlayout.LogMessage "xml text found"
							retcode = NQEXT.EventXMLToPlainText(strTemp,strTemp2)
							If (retcode <> 0) Then
								strTemp2 = strTemp
								objrlayout.LogMessage "failed to convert to xml"
							End If
						Else
							strTemp2 = strTemp
						End If
						strTemp2 = RemoveSpSym(Left(strTemp2,EventDetailSize))
					Else
						If ((recSet.Fields(intCol).Name = "Event Message") Or (recSet.Fields(intCol).Name = "Comment")) Then
							strTemp = pstrIsNull(recSet(intCol))
							strTemp2 = RemoveSpSym(strTemp)
						Else 
							strTemp2 = pstrIsNull(recSet(intCol))
						End If
					End If
					objrlayout.WriteLine strTemp2, True
				End If
				If Err.Number <> 0 Then
		            pError_Handler objrLayout, Err, "GenerateHTMLTable", "Start3 " & CStr(intCol)
        	    Exit Function
		        End If
				.EndColumn
			Next
			recSet.MoveNext()
			nCount = nCount + 1
        Wend
        .EndTable
    End With
    Set objrTable = Nothing
    If Err.Number <> 0 Then
        pError_Handler objrLayout, Err, "GenerateHTMLTable", "Layout Table Cell Population"
    Else
        GenerateHTMLTable = True
    End If
    objrLayout.LogMessage "HTML table finished"

End Function

Private Function pstrIsNull(ByVal strvValue)
'Returns an empty string if parameter value is null
'Parameter
'   strvValue       String value
'Returns
'	empty string or original value

    If IsNull(strvValue) = True Then
        pstrIsNull = vbNullString
    Else
        pstrIsNull = strvValue
    End If

End Function
Private Function RemoveSpSym(Byval strVal)
'replaces any < or > with &lt; or &gt;
Dim stemp
Dim stemp1
Dim nPos

	RemoveSpSym = ""
	nPos = 1
	stemp1 = strVal
	If (strVal <> "") Then
		nPos = InStr(nPos,stemp1,"<",1)
		While (nPos <> 0)
			stemp1 = Left(stemp1,nPos-1) & "&lt;" & Right(stemp1,len(stemp1) - nPos)		
			nPos = InStr(nPos+1,stemp1,"<",1)
		Wend
		nPos = 1
		nPos = InStr(nPos,stemp1,">",1)
		While (nPos <> 0)
			stemp1 = Left(stemp1,nPos-1) & "&gt;" & Right(stemp1,len(stemp1) - nPos)		
			nPos = InStr(nPos+1,stemp1,">",1)
		Wend
		RemoveSpSym = stemp1
	End If
End Function
]]>
</Script>
</ScriptDef>

