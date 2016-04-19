<PROLOGUE>
<![CDATA[

]]>
</PROLOGUE>


<KSID>
  <Type>Regular</Type>
  <Name>AppManager_HealthCheck</Name>
  <Desc>Monitor AppManager Services</Desc>
  <Version>
    <AppManID>4.6</AppManID>
    <KSVerID>1.0</KSVerID>
  </Version>
  <NeedPWD>0</NeedPWD>
  <AdminOnly>0</AdminOnly>
  <UnixOnly>0</UnixOnly>
  <DataSrcID>0</DataSrcID>
  <Platform>-1</Platform>
  <OptionExplicit>0</OptionExplicit>
</KSID>

<ObjType fullpath="0" dropfolderlist="0" styleversion="3">
  <Type name="AMT_Service"></Type>
  <Type name="AMT_ServiceF"></Type>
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
  <Desc>Set your settings</Desc>
  <Param name="FDR_EVENT">
    <Desc>Event settings</Desc>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_EVENT_DOWN">
    <Desc>Raise an event if a service is down</Desc>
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
  <Param name="PRM_SEV">
    <Desc>Severity</Desc>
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
  <Param name="PRM_SEV_FAIL">
    <Desc>Severity for failure to restart</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>1</Value>
    <Unit>SevLevel</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FDR_EVENT</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_KSERR">
    <Desc>Severity for unexpected error</Desc>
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
  <Param name="FDR_KS">
    <Desc>KS settings</Desc>
    <ReqInput>0</ReqInput>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_RESTART">
    <Desc>Restart any service that is down</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX(Yes,y,n)</I_Type>
    <Parent>FDR_KS</Parent>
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
  <Script language="VBScript">
<![CDATA[' ++
' File:		AppManager_HealthCheck.qml
' Created:	6-Mar-2004, by Andy
' Reason:	Demonstration of monitoring an application - AppManager
' --
' Edit History:
'			
'			Who		When		Why
'			=======	===========	===========================================================
'			Andy	6-Mar-2004	Created
' --

Const KS_TYPE = "AM HealthCheck"

Dim objNT
Dim bInit

Sub DoEvent(Byval lngSev, Byval strShort, Byval varAction, Byval strRes, Byval strLong)
	NQExt.CreateEvent lngSev, KS_TYPE & ": " & strShort, varAction, strRes, 0.0, _
		strLong, "", 0, 0, 0
End Sub

Sub DoService(Byval strService)
	Dim strMsg
	Dim lngSev
	
	If objNT.System.ServiceExist(strService) Then
	
		If Not objNT.System.ServiceUp(strService) Then
		
			If PRM_RESTART = "y" Then
			
				If Not objNT.System.ServiceStart(strService) Then
					strMsg = "Service " & strService & " down, failed to restart"
					lngSev = PRM_SEV_FAIL
				Else
					strMsg = "Service " & strService & " was down but has been restarted"
					lngSev = PRM_SEV
				End If
				
			Else
				strMsg = "Service " & strService & " down, the option was not to restart"
				lngSev = PRM_SEV
			End If
			
		End If
		
	Else
		strMsg = "The service " & strService & " does not exist"
		lngSev = PRM_SEV_FAIL
	End If
	
	If strMsg <> "" Then
		DoEvent lngSev, "Service down - " & strService, AKPID, "AMT_Service=" & strService, strMsg
	End If
			
End Sub

Sub ProcessData()
	Dim strService
	Dim strSplit
	Dim I
	
	strSplit = split(detail_1, ",")
	
	For I = LBound(strSplit) To UBound(strSplit)
		strService = strSplit(I)
		DoService strService
	Next

End Sub

Sub Main
	
	If NQExt.IterationCount() = 1 Or bInit = False Then
		On Error Resume Next
		Set objNT = CreateObject("NetIQAgent.NT")
		
		If err.number <> 0 Then
			DoEvent PRM_KSERR, "Error in NT MO", "AKP_NULL", "", _
				"Error with NT MO, verify the agent is installed. Error: " & vbCrlf & _
					Err.description
			bInit = False
			Exit Sub
		End If
		
		On Error goto 0
		bInit = True
	End If
	
	ProcessData
End Sub
]]>
</Script>
</ScriptDef>

