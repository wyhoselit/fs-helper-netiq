<PROLOGUE>
<![CDATA[

]]>
</PROLOGUE>


<KSID>
  <Type>Regular</Type>
  <Name>AppManager_CheckMSIOC</Name>
  <Desc>Check the Persistent IOC on Management Servers</Desc>
  <Version>
    <AppManID>4.6</AppManID>
    <KSVerID>1.0</KSVerID>
  </Version>
  <NeedPWD>0</NeedPWD>
  <AdminOnly>1</AdminOnly>
  <UnixOnly>0</UnixOnly>
  <DataSrcID>0</DataSrcID>
  <Platform>-1</Platform>
  <OptionExplicit>0</OptionExplicit>
</KSID>

<ObjType fullpath="0" dropfolderlist="0" styleversion="3">
  <Type name="AMT_MS"></Type>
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
  <Desc>Enter the list of Management servers to check, then select which IOC statistics you wish to verify.</Desc>
  <Param name="FDR_EVENT">
    <Desc>Event settings</Desc>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="FDR_IOCDATA">
    <Desc>IOC Data</Desc>
    <ReqInput>0</ReqInput>
    <Parent>FDR_EVENT</Parent>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_EVENT_DATA">
    <Desc>Raise an event if Data IOC is filling up?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX(Yes,y,n)</I_Type>
    <Parent>FDR_IOCDATA</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_DATA_PERCENT">
    <Desc>Max utilisation of the Data IOC</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>100</Max>
    <Value>50</Value>
    <Unit>%</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FDR_IOCDATA</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_SEV_DATA">
    <Desc>Severity</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>5</Value>
    <Unit>SevLevel</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FDR_IOCDATA</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="FDR_IOCEVENT">
    <Desc>IOC Event</Desc>
    <ReqInput>0</ReqInput>
    <Parent>FDR_EVENT</Parent>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_EVENT_EVENT">
    <Desc>Event for IOC Event filling up?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX(Yes,y,n)</I_Type>
    <Parent>FDR_IOCEVENT</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_EVENT_PERCENT">
    <Desc>Maximum utilisation of Event IOC</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>100</Max>
    <Value>50</Value>
    <Unit>%</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FDR_IOCEVENT</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_SEV_EVENT">
    <Desc>Severity</Desc>
    <Delim></Delim>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>5</Value>
    <Unit>SevLevel</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FDR_IOCEVENT</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="FDR_IOCJOB">
    <Desc>IOC JobStat</Desc>
    <ReqInput>0</ReqInput>
    <Parent>FDR_EVENT</Parent>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_EVENT_JOB">
    <Desc>Event for JobStat IOC filling?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX(Yes,y,n)</I_Type>
    <Parent>FDR_IOCJOB</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_JOB_PERCENT">
    <Desc>Max JobStat IOC utilisation</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>100</Max>
    <Value>50</Value>
    <Unit>%</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FDR_IOCJOB</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_SEV_JOB">
    <Desc>Severity</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>5</Value>
    <Unit>SevLevel</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FDR_IOCJOB</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_MS_NOCONTACT">
    <Desc>Severity if MS cannot be contacted</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>5</Value>
    <Unit>SevLevel</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FDR_EVENT</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_EVENT_NO_IOC">
    <Desc>Event if Persistent IOC is disabled?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX(Yes,y,n)</I_Type>
    <Parent>FDR_EVENT</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_NO_IOC">
    <Desc>Severity if no Persistent IOC</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>15</Value>
    <Unit>SevLevel</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FDR_EVENT</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_KSERR">
    <Desc>Severity for unexpected KS error</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>35</Value>
    <Unit>SevLevel</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FDR_EVENT</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="FDR_DATA">
    <Desc>Data settings</Desc>
    <ReqInput>0</ReqInput>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_DATA_DATA">
    <Desc>Collect data for IOC Data</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>n</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX(Yes,y,n)</I_Type>
    <Parent>FDR_DATA</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_DATA_EVENT">
    <Desc>Collect data for IOC Event</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>n</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX(Yes,y,n)</I_Type>
    <Parent>FDR_DATA</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_DATA_JOB">
    <Desc>Collect data for IOC JobStat</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>n</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX(Yes,y,n)</I_Type>
    <Parent>FDR_DATA</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="AKPID">
    <Desc>Action</Desc>
    <Value>AKP_NULL</Value>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
</Parameter>

<ActionDef></ActionDef>

<ScriptDef>
  <Script language="BasicScript">
<![CDATA[' ++
' File:		AMAdmin_CheckMSService.qml
' Created:	22-Mar-2004, by Andy
' Reason:	use netiqctrl to check on the MS service
' --
' Edit History:
'
'			Who		When		Why
'			=======	===========	===========================================================
'			Andy	22-Mar-2004	Created
'			Andy	2-Apr-2004	Changed to work with AppManager discovery
' --


Dim objMS
Dim bInitOK
Dim PRM_MSLIST
Dim strRes

Sub ProcessStats( Byval strMS As string, Byval strType As string, Byval strSize As string, _
	Byval strUsed As string, Byval strRec As string, strPercent As string, Byval TH_PERCENT As Long, _
	Byval DO_EVENT As string, Byval Severity As Long, Byval DO_DATA As string)
	
	Dim dblSize As Double
	Dim dblUsed As Double
	Dim dblPercent As Double
	Dim strMsg As string
	Dim bRC As Boolean
	Dim strStream As string
	Dim strLegend As string
	
	strMS = UCase$(strMS)
	
	If Isnumeric(strSize) Then
		dblSize = Cdbl(strSize)
	Else
		MSActions PRM_KSERR, "Unable to calculate " & strType & " IOC size on " & strMS, _
			"AKP_NULL", strRes, _
			strType & " IOC Size was returned as: " & strSize
		Exit Sub
	End If

	If Isnumeric(strUsed) Then
		dblUsed = Cdbl(strUsed)
	Else
		MSActions PRM_KSERR, "Unable to calculate " & strType & " IOC usage " & strMS, _
			"AKP_NULL", strRes, _
			strType & " IOC Used was returned as: " & strUsed
		Exit Sub
	End If

	If strPercent = "" Then 	' Pre V6
		dblPercent = (dblUsed / dblSize) * 100
	Else
	
		If Isnumeric(strPercent) Then
			dblPercent = Cdbl(strPercent)
		Else
			MSActions PRM_KSERR, "Unable to calculate " & strType & " IOC % usage " & strMS, _
				"AKP_NULL", strRes, _
				strType & " IOC percentage was returned as: " & strPercent
			Exit Sub
		End If
	
	End If
	
	dblSize = dblSize / (1024.0 * 1024.0) ' Mb
	dblUsed = dblUsed / (1024.0 * 1024.0) ' Mb

	strMsg = strType & " IOC Stats for " & strMS & eblf & eblf & _
		"Data MapFile Size: " & Format$(dblSize, "0.0") & "Mb" & eblf & _
		"Used: " & Format$(dblUsed, "0.0") & "Mb" & eblf & _
		"Records: " & strRec & eblf & _
		"Percent usage: " & format(dblPercent, "0.0")
		
	strMsg = strMsg & eblf & eblf & "Threshold for % usage: " & Cstr(TH_PERCENT)
		
	If dblPercent >= TH_PERCENT And DO_EVENT = "y" Then
		MSActions Severity, strType & " IOC usage over threshold on " & strMS, AKPID, _
			strRes, strMsg
	End If
	
	If DO_DATA = "y" Then
		strStream = strType & " IOC stats for " & strMS 
		strLegend = strType & " IOC percentage utilisation for " & strMS
		CreateData strStream, strLegend, strLegend, strRes, _
			dblPercent, strMsg, 0, "",,,, 0
	End If
	
End Sub

Function GetValFromLine(Byval strLine As string) As string
	Dim lngPos1 As Long
	Dim strTemp As string
	lngPos1 = Instr(strLine, ":") + 1
	
	If lngPos1 = 1 Then Exit Function
	
	strTemp = Mid$(strLine, lngPos1, len(strLine) - lngPos1 +1)
	GetValFromLine = Trim$(strTemp)
End Function
	
Sub ProcessResults(Byval strMS, Byval strRes)
	Dim I As Long
	Dim strLine As string
	Dim bIOC As Boolean
	Dim strIOCVal As string
	Dim bData As Boolean
	Dim bEvent As Boolean
	Dim bJob As Boolean
	Dim strDataSize As string
	Dim strDataUsed As string
	Dim strDataRec As string
	Dim strDataPercent As string
	Dim strEventSize As string
	Dim strEventUsed As string
	Dim strEventRec As string
	Dim strEventPercent As string
	Dim strJobSize As string
	Dim strJobUsed As string
	Dim strJobRec As string
	Dim strJobPercent As string
		
	bIOC = False
	bData = False
	bEvent = False
	bJob = False
	
	For I = 1 To ItemCount(strRes, eblf)
		strLine = Item$(strRes, I,, eblf)
		'QTrace "********** " & strLine
		
		If Instr(UCase$(strLine), "PERSISTENT IOC:") > 0 Then
			strIOCVal = GetValFromLine(strLine)
			
			If UCase$(strIOCVal) = "OFF" Then
				
				If PRM_EVENT_NO_IOC = "y" Then
					MSActions PRM_NO_IOC, "Persistent IOC disabled on " & strMS, _
						AKPID, strRes, "The persistent IOC is not enabled"
					Exit For
				End If
				
			Else
				bIOC = True
			End If
			
		End If 

		'If bIOC Then
		'	msgbox strline
		'End If

		If Instr(UCase$(strLine), "DATA MAPFILE SIZE:") > 0 Then
			strDataSize = GetValFromLine(strLine)
			bData = True
			bEvent = False
			bJob = False
		End If
		
		If Instr(UCase$(strLine), "EVENT MAPFILE SIZE:") > 0 Then
			strEventSize = GetValFromLine(strLine)
			bData = False
			bEvent = True
			bJob = False
		End If

		If Instr(UCase$(strLine), "JOBSTAT MAPFILE SIZE:") > 0 Then
			strJobSize = GetValFromLine(strLine)
			bData = False
			bEvent = False
			bJob = True
		End If

		If Instr(UCase$(strLine), "USED:") > 0 Then
		
			If bData Then
				strDataUsed = GetValFromLine(strLine)
			Elseif bEvent Then
				strEventUsed = GetValFromLine(strLine)
			Elseif bJob Then
				strJobUsed = GetValFromLine(strLine)
			End If
			
		End If

		If Instr(UCase$(strLine), "RECORDS:") > 0 Then
		
			If bData Then
				strDataRec = GetValFromLine(strLine)
			Elseif bEvent Then
				strEventRec = GetValFromLine(strLine)
			Elseif bJob Then
				strJobRec = GetValFromLine(strLine)
			End If
			
		End If

		If Instr(UCase$(strLine), "% OF CAPACITY:") > 0 Then
		
			If bData Then
				strDataPercent = GetValFromLine(strLine)
			Elseif bEvent Then
				strEventPercent = GetValFromLine(strLine)
			Elseif bJob Then
				strJobPercent = GetValFromLine(strLine)
			End If
			
		End If
			
	Next

	If bIOC Then
		ProcessStats strMS, "Data", strDataSize, strDataUsed, strDataRec, strDataPercent, _
			PRM_DATA_PERCENT, PRM_EVENT_DATA, PRM_SEV_DATA, PRM_DATA_DATA

		ProcessStats strMS, "Event", strEventSize, strEventUsed, strEventRec, strEventPercent, _
			PRM_EVENT_PERCENT, PRM_EVENT_EVENT, PRM_SEV_EVENT, PRM_DATA_EVENT '!?

		ProcessStats strMS, "Job", strJobSize, strJobUsed, strJobRec, strJobPercent, _
			PRM_JOB_PERCENT, PRM_EVENT_JOB, PRM_SEV_JOB, PRM_DATA_JOB
	End If						
	
End Sub

Sub ProcessMS(Byval strMS As string)
	Dim lngRet As Long
	Dim lngX As Long
	Dim strRes As string
	
	lngRet = objMS.Stat(strMS, lngX, strRes)
	
	If Not (lngRet = 0) Then
		MSActions PRM_MS_NOCONTACT, _ 
			"Unable to contact MS " & strMS, _
			AKPID, _
			strRes, _
			"Could not contact the MS " & strMS & ", verify it is running"
		Exit Sub
	End If
	
	ProcessResults strMS, strRes
End Sub

Sub ProcessData()
	Dim I As Long
	Dim strMS As string

	PRM_MSLIST = GetMachName()
		
	For I = 1 To ItemCount(PRM_MSLIST, ",")
		strMS = Item$(PRM_MSLIST, I,, ",")
		strRes = "AMT_MS=Management Server"
		ProcessMS strMS
	Next
	
End Sub

Sub Main

	If IterationCount() = 1 Or Not bInitOK Then
		On error Resume Next
		Set objMS = CreateObject("nqCtrlCom.msCtrl")
		
		If Err.Number <> 0 Then
			MSActions PRM_KSERR, "Error with netiqctrl object", "AKP_NULL", "", _
				"Error with the nqCtrlCom.msCtrl object. The error was:" & eblf & eblf & _
				Err.Description & eblf & eblf & "Verify the AppManager agent has been correctly installed"
				bInitOK = False
			Exit Sub
		Else
			bInitOK = True
		End If
		
		On error Goto 0		
	End If
	
	ProcessData
End Sub
]]>
</Script>
</ScriptDef>

