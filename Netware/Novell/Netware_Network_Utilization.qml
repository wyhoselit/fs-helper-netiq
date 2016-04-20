<PROLOGUE>
<![CDATA[

]]>
</PROLOGUE>


<KSID>
  <Type>Regular</Type>
  <Name>Snmp_SyncGet_Network_Utilization</Name>
  <Desc>Retrieves percentage incomming and outgoing network utilization. Each datapoint shows the average utilization to the last datapoint not the current utilization. So all traffic will be considered regardless of which interval you choose.</Desc>
  <Version>
    <AppManID>7.0.0.0</AppManID>
    <KSVerID>1.1</KSVerID>
  </Version>
  <NeedPWD>0</NeedPWD>
  <AdminOnly>0</AdminOnly>
  <UnixOnly>0</UnixOnly>
  <DataSrcID>0</DataSrcID>
  <Platform>-1</Platform>
  <OptionExplicit>0</OptionExplicit>
</KSID>

<ObjType fullpath="0" dropfolderlist="0" styleversion="4">
  <Type name="SNMP_PROXY_AGENT_WIN">
    <Detail1>1</Detail1>
  </Type>
</ObjType>

<Schedule>
  <Default type="interval" runmode="sched">
    <Interval>
      <Hour>0</Hour>
      <Minute>0</Minute>
      <Second>30</Second>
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
  <Desc>Retrieves percentage incomming and outgoing network utilization. Each datapoint shows the average utilization to the last datapoint not the current utilization. So all traffic will be considered regardless of which interval you choose.</Desc>
  <Param name="FDR_EventNotification">
    <Desc>Event Notification</Desc>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_EventIncomming">
    <Desc>Create Event for incomming traffic threshold?</Desc>
    <Delim></Delim>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Unit></Unit>
    <Value>n</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_EventNotification</Parent>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="PRM_EventOutgoing">
    <Desc>Create event for outgoing traffic threshold?</Desc>
    <Delim></Delim>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Unit></Unit>
    <Value>n</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_EventNotification</Parent>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="PRM_EventSnmpSuccess">
    <Desc>Create event if Snmp Success?</Desc>
    <Delim></Delim>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Unit></Unit>
    <Value>n</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_EventNotification</Parent>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="PRM_SeveritySnmpSuccess">
    <Desc>Severity - Snmp Success</Desc>
    <Delim></Delim>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>25</Value>
    <Unit>Severity</Unit>
    <ReqInput>1</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>PRM_EventSnmpSuccess</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="PRM_EventSnmpNoResponse">
    <Desc>Create event if Snmp Timeout?</Desc>
    <Delim></Delim>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Unit></Unit>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_EventNotification</Parent>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="PRM_SeveritySnmpNoResponse">
    <Desc>Severity - Snmp Timeout</Desc>
    <Delim></Delim>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>15</Value>
    <Unit>Severity</Unit>
    <ReqInput>1</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>PRM_EventSnmpNoResponse</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="PRM_EventSnmpError">
    <Desc>Create event if Snmp Response Error?</Desc>
    <Delim></Delim>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Unit></Unit>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_EventNotification</Parent>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="PRM_SeveritySnmpError">
    <Desc>Severity - Snmp Response Error</Desc>
    <Delim></Delim>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>10</Value>
    <Unit>Severity</Unit>
    <ReqInput>1</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>PRM_EventSnmpError</Parent>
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
  <Param name="PRM_IncommingThreshold">
    <Desc>Threshold for incomming traffic</Desc>
    <Delim></Delim>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>100</Max>
    <Value>90</Value>
    <Unit>%</Unit>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent>PRM_EventIncomming</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="PRM_IncommingSeverity">
    <Desc>Severity - Incomming Threshold</Desc>
    <Delim></Delim>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>10</Value>
    <Unit></Unit>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent>PRM_EventIncomming</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="PRM_OutgoingThreshold">
    <Desc>Threshold for outgoing traffic</Desc>
    <Delim></Delim>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>100</Max>
    <Value>90</Value>
    <Unit>%</Unit>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent>PRM_EventOutgoing</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="PRM_OutgoingSeverity">
    <Desc>Severity - Outgoing Threshold</Desc>
    <Delim></Delim>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>10</Value>
    <Unit></Unit>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent>PRM_EventOutgoing</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
</Parameter>

<ActionDef></ActionDef>

<AdvanceConfig></AdvanceConfig>

<ScriptDef>
  <Script language="VBScript">
<![CDATA['##################################
'#	Script Version: 	1.0.0
'#	Script Date:		2004-12-07
'##################################


'##############################################################################
'#
'# Global Constants and Variables
'#
'##############################################################################

Dim gobjMessageTemplates
Dim gstrCurrentObjectName

'# Minimum MO Version String
'#
Const gstrNQ_MINIMUM_MO_VERSION = "1.1"

'# Required SNMP Device Object Prefix
Const gstrNQ_MINIMUM_OBJECT_VERSION = "1.1"
Const gstrNQ_REQUIRED_DEVICE_PREFIX = "SNMP:"

'#
'# Constants for the _thresholdTest property of datastreams
'#
Const gintNQ_THRESHOLD_GREATER_THAN          = 0
Const gintNQ_THRESHOLD_GREATER_THAN_OR_EQUAL = 1
Const gintNQ_THRESHOLD_LESS_THAN             = 2
Const gintNQ_THRESHOLD_LESS_THAN_OR_EQUAL    = 3
Const gintNQ_THRESHOLD_NOT_EQUAL             = 4
Const gintNQ_THRESHOLD_EQUAL                 = 5
Const gintNQ_DATA_DETAIL             = 0
Const gintNQ_EVENT_DETAIL            = 1
Const gintNQ_CELL_TYPE_STRING        = 0
Const gintNQ_CELL_TYPE_BOOLEAN       = 1
Const gintNQ_CELL_TYPE_LONG          = 2
Const gintNQ_CELL_TYPE_DOUBLE        = 3
Const gintNQ_CELL_TYPE_DATETIME      = 4
Const gintNQ_CELL_TYPE_URL           = 5
Const gintNQ_TABLE_TYPE_ROW_BASED    = 0
Const gintNQ_TABLE_TYPE_COLUMN_BASED = 1
Const gintNQ_THRESHOLD_XML_GUID = "{0C18BECF-F960-4f63-A8B9-5ABEE1C89EE6}"
Const gstrObjectTypeDelimiter        = ","
Const gintSNMPSectionTraceBit        = 1
Const gintSNMPSectionTraceOn         = 0
Const gstrSNMPListSeparators      = " ,"
Const gstrSNMPSecurityLabels      = "SNMP,NetworkDevice"
Const gstrSNMPDefaultDevice       = "Default"
Const gstrSNMPDefaultCommunity    = "public"
Const gstrSNMPLegendPrefix        = "SNMP"
Const EVENT_CODE_NO_EVENT         = "EVENT_CODE_NO_EVENT"
Const EVENT_CODE_INTERNAL_FAILURE = "EVENT_CODE_INTERNAL_FAILURE"
Const EVENT_CODE_SNMP_FAILURE     = "EVENT_CODE_SNMP_FAILURE"
Const EVENT_CODE_SNMP_SUCCESS = "EVENT_CODE_SNMP_SUCCESS"
Const EVENT_CODE_SNMP_NORESPONSE = "EVENT_CODE_SNMP_NORESPONSE"
Const EVENT_CODE_SNMP_ERROR = "EVENT_CODE_SNMP_ERROR"
Const EVENT_CODE_BASELINE_ESTABLISHED = "EVENT_CODE_BASELINE_ESTABLISHED"
Const DOEVENT_INTERNAL_FAILURE   = True
Const SEVERITY_INTERNAL_FAILURE  = 10
Const DODATA_INTERNAL_FAILURE    = False
Const DOEVENT_SNMP_FAILURE       = True
Const SEVERITY_SNMP_FAILURE      = 10
Const DODATA_SNMP_FAILURE        = False

Dim boolFirstRunning
boolFirstRunning = True
Dim oMachineInOctets
Dim oMachineOutOctets

'#
'# Constants instead of removed properties
'#
Const PRM_OIDIndexList				= ".1.3.6.1.2.1.2.2.1.1" 'ifIndex
Const PRM_OIDDataList				= ".1.3.6.1.2.1.2.2.1.5,.1.3.6.1.2.1.2.2.1.10,.1.3.6.1.2.1.2.2.1.16" 'ifSpeed; ifInOctets; ifOutOctets
Const PRM_OIDData					= "y"
Const PRM_SeverityCheckViolation	= 5
Const PRM_ResultUnits				= ""
Const PRM_OIDDelta					= "n"
Const PRM_OIDMultiply				= "n"
Const PRM_OIDMultiplyValue			= 1
Const PRM_OIDDivisor				= "n"
Const PRM_OIDDivisorValue			= 1
Const PRM_OIDPercent				= "n"
Const PRM_OIDPercentMax				= 100
Const PRM_MaxRows					= 100
Const PRM_TableIndex				= ""
Const PRM_Community					= ""
Const PRM_Port						= 161
Const PRM_Retries					= 2
Const PRM_Timeout					= 5
Const PRM_GetNext					= "n"
Const PRM_EventOIDMaxThresh			= "n"
Const PRM_OIDMaxThresh				= 1000
Const PRM_EventOIDMinThresh			= "n"
Const PRM_OIDMinThresh				= 100
Const PRM_EventBaselineEstablished	= "n"
Const PRM_SeverityBaselineEstablished = 25
Const PRM_EventOIDNumEquality		= "n"
Const PRM_OIDNumInequality			= "n"
Const PRM_OIDNumEquality			= 0
Const PRM_EventOIDStrEquality		= "n"
Const PRM_OIDStrInequality			= "n"
Const PRM_OIDStrInsensitive			= "n"
Const PRM_OIDStrEquality			= "String Value"

'##############################################################################
'#
'# Main
'#
'##############################################################################
Sub Main()

    On Error Resume Next
    
    Dim objMO
    
    If boolFirstRunning Then
	   	Set oMachineInOctets = NewDictionaryObject()
		Set oMachineOutOctets = NewDictionaryObject()
	End If

    '# Initialize current object name
    gstrCurrentObjectName = ""

    '# Message templates must be available immediately
    SetMessageTemplates

    '#
    '# Perform body of the script
    '#
    DoMainProcessing objMO

    '#
    '# Handle any run time errors in the code that occurred
    '#
    If (Err.Number <> 0) Then
        HandleRunTimeError
    End If
    
    If boolFirstRunning Then
    	boolFirstRunning = False
    End If
    Set gobjMessageTemplates = Nothing

End Sub


'##############################################################################
'#
'# DoMainProcessing
'#
'##############################################################################
Sub DoMainProcessing(ByRef objMO)
Dim Interval 
	Interval = 0
 

  If (CreateMO(objMO)) Then

		'Interval = GetKPInterval()
		'NQEXT.MSActions 25, "GetKPInterval: " & Interval, AKPID, resname, "" 
		
        objMO.Initialize

        objMO.SetNQExtPointer(NQExt)
        objMO.SetTraceSections gintSNMPSectionTraceBit

        '#
        '# Tell the MO about the properties for this KS
        '#
        SetProperties objMO
    
        '#
        '# Validate the parameters for the KS
        '#
        If (AreScriptParametersValid(objMO)) Then

            '# 
            '# Collect data and create events
            '#
            CollectDataAndHandleResults objMO
        End If
    
        '#
        '# Delete the MO
        '#
        Set objMO = Nothing
        
    Else
        HandleCreateMOError
    End If

End Sub


'##############################################################################
'#
'# CreateMO
'#
'##############################################################################
Function CreateMO(ByRef objMO)

    Dim strMoVersion

    '#
    '# Assume the MO dll is present and can be instantiated
    '#
    CreateMO = true
    
    '#
    '# Attempt to locate the MO dll
    '#
    NQExt.MCVersion "QSnmpMOa.dll", strMoVersion
    
    '#
    '# Check that the dll was found
    '#
    If (StrComp(strMoVersion, "", vbTextcompare) = 0) Then
        CreateMO = false
    Else

        On Error Resume Next

        '#
        '# Attempt to instantiate the MO
        '# 
        Set objMO = CreateObject("QSnmpMOa.QSnmpTask")
        
        '#
        '# Check that MO was instantiated
        '#
        If (Err.Number <> 0) Then
            CreateMO = false
        End If
        
    End If

End Function


'##############################################################################
'#
'# VersionCheckMO
'#
'##############################################################################
Function VersionCheckMO(ByRef objMO)

  Dim strMoVersion

  '#
  '# Assume the MO is the correct version
  '#
  VersionCheckMO = true
  
  '#
  '# Get the MO Version
  '#
  strMoVersion = objMO.GetMOVersion

  '#
  '# Check that the version is high enough
  '#
  If (StrComp(strMoVersion, gstrNQ_MINIMUM_MO_VERSION, _
                            vbTextcompare) <= 0) Then
      VersionCheckMO = false
      HandleVersionCheckMOError objMO, strMoVersion, gstrNQ_MINIMUM_MO_VERSION
  End If

End Function


'##############################################################################
'#
'# VersionCheckObject
'#
'##############################################################################
Function VersionCheckObject(ByRef objMO, objNames)

  '#
  '# Assume the Object is correct version
  '#
  VersionCheckObject = true

  '#
  '# SNMP Device objects after 1.0 start with "SNMP:" as the prefix
  '#
  Dim objList
  Dim objName
  Dim objError
  
  objError = ""
  objList = Split(objNames, gstrObjectTypeDelimiter, -1)
  For I = 0 To UBound(objList)
      objName = Trim(objList(I))
      If (Len(objName) > 0) Then
          If (InStr(1, objName, gstrNQ_REQUIRED_DEVICE_PREFIX, _
                    vbTextCompare) <> 1) Then
              If (Len(objError) = 0) Then
                  objError = objName
              Else
                  objError = objError & ", " & objName 
              End If
          End If
     End If
  Next
  
  If (Len(objError) > 0) Then
      VersionCheckObject = false
      HandleVersionCheckObjectError objMO, objError, _
                                           gstrNQ_MINIMUM_OBJECT_VERSION
  End If

End Function

'##############################################################################
'#
'# SetProperties
'#
'##############################################################################
Sub SetProperties(ByRef objMO)

    objMO.SetProperty "_messageTemplates", gobjMessageTemplates
    
    SetDatastreamProperties objMO
    SetObjectDetails objMO
    SetEventProperties objMO
    SetParameterProperties objMO
       
    objMO.SetProperty "_objectTypeDelimiter", ","
    objMO.SetProperty "_fullpath", false
    objMO.SetProperty "_fullpathDelimiter", ":"

    '# This property sets SNMP Traffic Tracing
    objMO.SetProperty "_traceSection", gintSNMPSectionTraceOn

    Dim strRequiredObjectTypeOrder
    strRequiredObjectTypeOrder = _
        "SNMP_PROXY_AGENT_WIN"

    objMO.SetProperty "_requiredObjectTypeOrder", strRequiredObjectTypeOrder

End Sub


'##############################################################################
'#
'# SetDatastreamProperties
'#
'##############################################################################
Sub SetDatastreamProperties(ByRef objMO)

    '#
    '# This structure tells the MO about properties of each of the 
    '# datastreams.  
    '#
    '# You may change the values for any of the inner Dictionary objects.
    '#
    '# Do not change the keys for the inner or outer Dictionary objects, 
    '# since the MO is expecting these labels.
    '#

	Dim I
    Dim objDatastreamProperties
    Set objDatastreamProperties = NewDictionaryObject()
    
    '# Count how many thresholds we need to check
    Dim count
    count = 0
    If (StrComp(LCase(PRM_EventOIDMaxThresh), "y", vbTextcompare) = 0) Then
        count = count + 1
    End If
    If (StrComp(LCase(PRM_EventOIDMinThresh), "y", vbTextcompare) = 0) Then
        count = count + 1
    End If
    If (StrComp(LCase(PRM_EventOIDNumEquality), "y", vbTextcompare) = 0) Then
        count = count + 1
    End If
    If (StrComp(LCase(PRM_EventOIDStrEquality), "y", vbTextcompare) = 0) Then
        count = count + 1
    End If

    '# Create the array of proper length
    Dim arrThresholdList()
    Redim arrThresholdList(count - 1)   
    For I = 0 to (count - 1)
        Set arrThresholdList(I) = NewDictionaryObject()
    Next
     
    '# Now set up each threshold that was specified
    count = 0
    If (StrComp(LCase(PRM_EventOIDMaxThresh), "y", vbTextcompare) = 0) Then
        With arrThresholdList(count)
            .Add "_checkThreshold",      True
            .Add "_threshold",           PRM_OIDMaxThresh
            .Add "_thresholdTest",       gintNQ_THRESHOLD_GREATER_THAN
            .Add "_eventSeverity",       PRM_SeverityCheckViolation
            .Add "_eventShortMsgID",     "MSG_THRESHOLD_GREATER_THAN"
            .Add "_thresholdParmDescr",  "Maximum Threshold"
            '#.Add "_maxThresholdValue", (not set)
            .Add "_minThresholdValue",   0
            .Add "_xmlGUID",             gintNQ_THRESHOLD_XML_GUID
        End With
        count = count + 1
    End If
    If (StrComp(LCase(PRM_EventOIDMinThresh), "y", vbTextcompare) = 0) Then
        With arrThresholdList(count)
            .Add "_checkThreshold",      True
            .Add "_threshold",           PRM_OIDMinThresh
            .Add "_thresholdTest",       gintNQ_THRESHOLD_LESS_THAN
            .Add "_eventSeverity",       PRM_SeverityCheckViolation
            .Add "_eventShortMsgID",     "MSG_THRESHOLD_LESS_THAN"
            .Add "_thresholdParmDescr",  "Minimum Threshold"
            '#.Add "_maxThresholdValue", (not set)
            .Add "_minThresholdValue",   0
            .Add "_xmlGUID",             gintNQ_THRESHOLD_XML_GUID
        End With
        count = count + 1
    End If
    If (StrComp(LCase(PRM_EventOIDNumEquality), "y", vbTextcompare) = 0) Then
        With arrThresholdList(count)
            .Add "_checkThreshold",          True
            .Add "_threshold",               PRM_OIDNumEquality
            if (StrComp(LCase(PRM_OIDNumInequality), "y", vbTextcompare) = 0) Then
                .Add "_thresholdTest",       gintNQ_THRESHOLD_NOT_EQUAL
                .Add "_eventShortMsgID",     "MSG_THRESHOLD_NOT_EQUAL"
                .Add "_thresholdParmDescr",  "Numeric Not Equal Threshold"
            Else
                .Add "_thresholdTest",       gintNQ_THRESHOLD_EQUAL
                .Add "_eventShortMsgID",     "MSG_THRESHOLD_EQUAL"
                .Add "_thresholdParmDescr",  "Numeric Equal Threshold"
            End If
            .Add "_eventSeverity",            PRM_SeverityCheckViolation
            '#.Add "_maxThresholdValue",      (not set)
            .Add "_minThresholdValue",        0
            .Add "_xmlGUID",                  gintNQ_THRESHOLD_XML_GUID
        End With
        count = count + 1
    End If
    If (StrComp(LCase(PRM_EventOIDStrEquality), "y", vbTextcompare) = 0) Then
        With arrThresholdList(count)
            .Add "_checkThreshold",          True
            .Add "_threshold",               1
            If (StrComp(LCase(PRM_OIDStrInequality), "y", vbTextcompare) = 0) Then
                .Add "_thresholdTest",       gintNQ_THRESHOLD_NOT_EQUAL
                .Add "_eventShortMsgID",     "MSG_THRESHOLD_NOT_EQUAL"
                .Add "_thresholdParmDescr",  "String Not Equal Threshold"
            Else
                .Add "_thresholdTest",       gintNQ_THRESHOLD_EQUAL
                .Add "_eventShortMsgID",     "MSG_THRESHOLD_EQUAL"
                .Add "_thresholdParmDescr",  "String Equal Threshold"
            End If
            .Add "_eventSeverity",           PRM_SeverityCheckViolation
            '#.Add "_maxThresholdValue",     (not set)
            .Add "_minThresholdValue",       0
            .Add "_xmlGUID",                 gintNQ_THRESHOLD_XML_GUID
        End With
        count = count + 1
    End If

    Dim oidList
    Dim dsName
	Dim oidStr
  oidStr  = Replace(PRM_OIDDataList, " ", gstrObjectTypeDelimiter)
  oidList = Split(oidStr, gstrObjectTypeDelimiter, -1)

    For I = 0 To UBound(oidList)
        dsName = oidList(I)
        If Len(dsName) > 0 Then
            If Not objDatastreamProperties.Exists(dsName) Then
                objDatastreamProperties.Add dsName, NewDictionaryObject()
                With objDatastreamProperties.Item(dsName)
                    .Add "_acDescription",         dsName
                    .Add "_legendPrefix",          gstrSNMPLegendPrefix
                    If Len(PRM_ResultUnits) > 0 Then
                        .Add "_units",             PRM_ResultUnits
                    Else
                        .Add "_units",             "Unknown"
                    End If
                    .Add "_collectData",           ConvertToBool(PRM_OIDData)
                    .Add "_type",                  "Integer"
                    If (StrComp(LCase(PRM_OIDDelta), "y", vbTextcompare) = 0) Then
                        .Add "_calculateDelta",    True
                        .Add "_baselineEventCode", EVENT_CODE_BASELINE_ESTABLISHED
                    Else
                        .Add "_calculateDelta",    False
                        .Add "_baselineEventCode", EVENT_CODE_NO_EVENT
                    End If
                    .Add "_canBeUndefined",        False
                    .Add "_canBeNegative",         False
                    If count > 0 Then
                        .Add "_thresholdList",         arrThresholdList          
                    End If
                End With     
            End If
        End If
    Next

    objMO.SetProperty "_datastreams", objDatastreamProperties

    If count > 0 Then
        For I = 0 to UBound(arrThresholdList)
            Set arrThresholdList(I) = Nothing                
        Next
    End If
    Set objDatastreamProperties = Nothing

End Sub


'##############################################################################
'#
'# SetObjectDetails
'#
'##############################################################################
Sub SetObjectDetails(ByRef objMO)

    '#
    '# The MO uses this to loop through the list of TreeView objects on
    '# which the KS was dropped and to get the object details for those
    '# objects.
    '#
    '# If you change this code, the script will not work properly.
    '#  
    '# You can get an object detail for the TreeView object that
    '# is currently being processed by calling the following:
    '#
    '#     objMO.GetCurrentTreeViewObjectDetail(strKey)
    '#
    '# Where "strKey" is one of the keys for the inner Dictionary objects
    '# shown below.
    '#

    Dim objObjDetails
    Set objObjDetails = NewDictionaryObject()
    
    objObjDetails.Add "SNMP_PROXY_AGENT_WIN", NewDictionaryObject()
    With objObjDetails.Item("SNMP_PROXY_AGENT_WIN")
        .Add "_instance", SNMP_PROXY_AGENT_WIN
        .Add "_numDelimiters", 0
        .Add "DeviceAddress", SNMP_PROXY_AGENT_WIN_Detail1
    End With


    objMO.SetProperty "_objectDetails", objObjDetails

    Set objObjDetails = Nothing

End Sub


'##############################################################################
'#
'# SetEventProperties
'#
'##############################################################################
Sub SetEventProperties(ByRef objMO)

    '#
    '# This structure tells the MO about properties of each of the
    '# possible non-threshold events.   
    '#
    '# You may change the values for any of the inner Dictionary objects.
    '#
    '# Do not change the keys for the inner or outer Dictionary objects, 
    '# since the MO is expecting these labels.
    '#

    Dim objEventDetails
    Set objEventDetails = NewDictionaryObject()

    objEventDetails.Add EVENT_CODE_INTERNAL_FAILURE, NewDictionaryObject()
    With objEventDetails.Item(EVENT_CODE_INTERNAL_FAILURE)
        .Add "_doEvent",          DOEVENT_INTERNAL_FAILURE
        .Add "_eventSeverity",    SEVERITY_INTERNAL_FAILURE
        .Add "_eventShortMsgID",  "MSG_INTERNAL_FAILURE_SHORT"
        .Add "_eventDetailMsgID", "MSG_INTERNAL_FAILURE_DETAIL"
        .Add "_doDatastreams",    DODATA_INTERNAL_FAILURE
    End With

    objEventDetails.Add EVENT_CODE_SNMP_FAILURE, NewDictionaryObject()
    With objEventDetails.Item(EVENT_CODE_SNMP_FAILURE)
        .Add "_doEvent",          DOEVENT_SNMP_FAILURE
        .Add "_eventSeverity",    SEVERITY_SNMP_FAILURE
        .Add "_eventShortMsgID",  "MSG_SNMP_FAILURE_SHORT"
        .Add "_eventDetailMsgID", "MSG_SNMP_FAILURE_DETAIL"
        .Add "_doDatastreams",    DODATA_SNMP_FAILURE
    End With
    
    objEventDetails.Add EVENT_CODE_SNMP_SUCCESS, NewDictionaryObject()
    With objEventDetails.Item(EVENT_CODE_SNMP_SUCCESS)
        .Add "_doEvent",          ConvertToBool(PRM_EventSnmpSuccess)
        .Add "_eventSeverity",    PRM_SeveritySnmpSuccess
        .Add "_eventShortMsgID",  "MSG_SNMP_SUCCESS_GETTABLE_SHORT"
        .Add "_eventDetailMsgID", "MSG_SNMP_SUCCESS_GETTABLE_DETAIL"
        .Add "_doDatastreams",    True
    End With

    objEventDetails.Add EVENT_CODE_SNMP_NORESPONSE, NewDictionaryObject()
    With objEventDetails.Item(EVENT_CODE_SNMP_NORESPONSE)
        .Add "_doEvent",          ConvertToBool(PRM_EventSnmpNoResponse)
        .Add "_eventSeverity",    PRM_SeveritySnmpNoResponse
        .Add "_eventShortMsgID",  "MSG_SNMP_NORESPONSE_SHORT"
        .Add "_eventDetailMsgID", "MSG_SNMP_NORESPONSE_DETAIL"
        .Add "_doDatastreams",    False
    End With

    objEventDetails.Add EVENT_CODE_SNMP_ERROR, NewDictionaryObject()
    With objEventDetails.Item(EVENT_CODE_SNMP_ERROR)
        .Add "_doEvent",          ConvertToBool(PRM_EventSnmpError)
        .Add "_eventSeverity",    PRM_SeveritySnmpError
        .Add "_eventShortMsgID",  "MSG_SNMP_ERROR_SHORT"
        .Add "_eventDetailMsgID", "MSG_SNMP_ERROR_DETAIL"
        .Add "_doDatastreams",    False
    End With

    objEventDetails.Add EVENT_CODE_BASELINE_ESTABLISHED, NewDictionaryObject()
    With objEventDetails.Item(EVENT_CODE_BASELINE_ESTABLISHED)
        .Add "_doEvent",          ConvertToBool(PRM_EventBaselineEstablished)
        .Add "_eventSeverity",    PRM_SeverityBaselineEstablished
        .Add "_eventShortMsgID",  "MSG_BASELINE_ESTABLISHED_SHORT"
        .Add "_eventDetailMsgID", "MSG_BASELINE_ESTABLISHED_DETAIL"
        .Add "_doDatastreams",    False
    End With


    objMO.SetProperty "_eventFlags", objEventDetails

    Set objEventDetails = Nothing

End Sub


'##############################################################################
'#
'# SetParameterProperties
'#
'##############################################################################
Sub SetParameterProperties(ByRef objMO)

    '#
    '# This structure tells the MO about properties of each of the 
    '# non-datastream and non-event script parameters.
    '#  
    '# You may change the values for any of the inner Dictionary objects.
    '#
    '# Do not change the keys for the inner or outer Dictionary objects, 
    '# since the MO is expecting these labels.
    '#

    Dim objParamDetails

    Set objParamDetails = NewDictionaryObject()

    objParamDetails.Add "SecurityLabels", NewDictionaryObject()
    With objParamDetails.Item("SecurityLabels")
        .Add "_value",       gstrSNMPSecurityLabels
        .Add "_type",        "String"
        .Add "_description", "Security Manager Labels for SNMP"
    End With

    objParamDetails.Add "DefaultDevice", NewDictionaryObject()
    With objParamDetails.Item("DefaultDevice")
        .Add "_value",       gstrSNMPDefaultDevice
        .Add "_type",        "String"
        .Add "_description", "Default Device Name for SNMP"
    End With

    objParamDetails.Add "DefaultCommunity", NewDictionaryObject()
    With objParamDetails.Item("DefaultCommunity")
        .Add "_value",       gstrSNMPDefaultCommunity
        .Add "_type",        "String"
        .Add "_description", "Default Community String for SNMP"
    End With

    objParamDetails.Add "Separators", NewDictionaryObject()
    With objParamDetails.Item("Separators")
        .Add "_value",       gstrSNMPListSeparators
        .Add "_type",        "String"
        .Add "_description", "String List Separators for SNMP"
    End With

    objParamDetails.Add "OIDIndexList", NewDictionaryObject()
    With objParamDetails.Item("OIDIndexList")
        .Add "_value",       PRM_OIDIndexList
        .Add "_type",        "String"
        .Add "_description", "Descriptive ODE/OID's"
    End With

    objParamDetails.Add "OIDDataList", NewDictionaryObject()
    With objParamDetails.Item("OIDDataList")
        .Add "_value",       PRM_OIDDataList
        .Add "_type",        "String"
        .Add "_description", "Data ODE/OID's"
    End With

    objParamDetails.Add "TableIndex", NewDictionaryObject()
    With objParamDetails.Item("TableIndex")
        .Add "_value",       PRM_TableIndex
        .Add "_type",        "String"
        .Add "_description", "Optional Table Indices"
    End With

    objParamDetails.Add "Community", NewDictionaryObject()
    With objParamDetails.Item("Community")
        .Add "_value",       PRM_Community
        .Add "_type",        "String"
        .Add "_description", "SNMP Community String"
    End With

    objParamDetails.Add "MaxRows", NewDictionaryObject()
    With objParamDetails.Item("MaxRows")
        .Add "_value",       PRM_MaxRows
        .Add "_type",        "Integer"
        .Add "_description", "Max Table Rows to Get"
    End With

    objParamDetails.Add "Port", NewDictionaryObject()
    With objParamDetails.Item("Port")
        .Add "_value",       PRM_Port
        .Add "_type",        "Port"
        .Add "_description", "SNMP Port Number"
    End With

    objParamDetails.Add "Retries", NewDictionaryObject()
    With objParamDetails.Item("Retries")
        .Add "_value",       PRM_Retries
        .Add "_type",        "Integer"
        .Add "_description", "SNMP Retries"
    End With

    objParamDetails.Add "Timeout", NewDictionaryObject()
    With objParamDetails.Item("Timeout")
        .Add "_value",       PRM_Timeout
        .Add "_type",        "Integer"
        .Add "_description", "SNMP Timeout"
    End With



    With objParamDetails.Item("MaxRows")
        .Add "_minValue",    1
        .Add "_maxValue",    1000
    End With

    With objParamDetails.Item("Retries")
        .Add "_minValue",    0
        .Add "_maxValue",    5
    End With

    With objParamDetails.Item("Timeout")
        .Add "_minValue",    1
        .Add "_maxValue",    10
    End With

    objParamDetails.Add "ResultUnits", NewDictionaryObject()
    With objParamDetails.Item("ResultUnits")
        .Add "_value",       PRM_ResultUnits
        .Add "_type",        "String"
        .Add "_description", "Calculated Units?"
    End With

    objParamDetails.Add "OIDDelta", NewDictionaryObject()
    With objParamDetails.Item("OIDDelta")
        .Add "_value",       PRM_OIDDelta
        .Add "_type",        "String"
        .Add "_description", "Calculate Delta for Numeric OID Value?"
    End With

    objParamDetails.Add "OIDMultiply", NewDictionaryObject()
    With objParamDetails.Item("OIDMultiply")
        .Add "_value",       PRM_OIDMultiply
        .Add "_type",        "String"
        .Add "_description", "Multiplier for numeric OID Value?"
    End With

    objParamDetails.Add "OIDMultiplyValue", NewDictionaryObject()
    With objParamDetails.Item("OIDMultiplyValue")
        .Add "_value",       PRM_OIDMultiplyValue
        .Add "_type",        "Integer"
        .Add "_description", "Multiplier Value"
        .Add "_minValue",    1
    End With

    objParamDetails.Add "OIDDivisor", NewDictionaryObject()
    With objParamDetails.Item("OIDDivisor")
        .Add "_value",       PRM_OIDDivisor
        .Add "_type",        "String"
        .Add "_description", "Divisor for numeric OID Value?"
    End With

    objParamDetails.Add "OIDDivisorValue", NewDictionaryObject()
    With objParamDetails.Item("OIDDivisorValue")
        .Add "_value",       PRM_OIDDivisorValue
        .Add "_type",        "Integer"
        .Add "_description", "Divisor Value"
        .Add "_minValue",    1
    End With

    objParamDetails.Add "OIDPercent", NewDictionaryObject()
    With objParamDetails.Item("OIDPercent")
        .Add "_value",       PRM_OIDPercent
        .Add "_type",        "String"
        .Add "_description", "Percentage of numeric OID Value?"
    End With

    objParamDetails.Add "OIDPercentMax", NewDictionaryObject()
    With objParamDetails.Item("OIDPercentMax")
        .Add "_value",       PRM_OIDPercentMax
        .Add "_type",        "Integer"
        .Add "_description", "Maximum Value"
        .Add "_minValue",    1
    End With

    objParamDetails.Add "EventOIDMaxThresh", NewDictionaryObject()
    With objParamDetails.Item("EventOIDMaxThresh")
        .Add "_value",       PRM_EventOIDMaxThresh
        .Add "_type",        "String"
        .Add "_description", "Create event for Max threshold violation?"
    End With

    objParamDetails.Add "OIDMaxThresh", NewDictionaryObject()
    With objParamDetails.Item("OIDMaxThresh")
        .Add "_value",       PRM_OIDMaxThresh
        .Add "_type",        "Integer"
        .Add "_description", "Maximum Threshold"
        .Add "_minValue",    0
    End With

    objParamDetails.Add "EventOIDMinThresh", NewDictionaryObject()
    With objParamDetails.Item("EventOIDMinThresh")
        .Add "_value",       PRM_EventOIDMinThresh
        .Add "_type",        "String"
        .Add "_description", "Create event for Min threshold violation?"
    End With

    objParamDetails.Add "OIDMinThresh", NewDictionaryObject()
    With objParamDetails.Item("OIDMinThresh")
        .Add "_value",       PRM_OIDMinThresh
        .Add "_type",        "Integer"
        .Add "_description", "Minimum Threshold"
        .Add "_minValue",    0
    End With

    objParamDetails.Add "EventOIDNumEquality", NewDictionaryObject()
    With objParamDetails.Item("EventOIDNumEquality")
        .Add "_value",       PRM_EventOIDNumEquality
        .Add "_type",        "String"
        .Add "_description", "Create event for Numeric equality violation?"
    End With

    objParamDetails.Add "OIDNumInequality", NewDictionaryObject()
    With objParamDetails.Item("OIDNumInequality")
        .Add "_value",       PRM_OIDNumInequality
        .Add "_type",        "String"
        .Add "_description", "Check Inequality instead of Equality?"
    End With

    objParamDetails.Add "OIDNumEquality", NewDictionaryObject()
    With objParamDetails.Item("OIDNumEquality")
        .Add "_value",       PRM_OIDNumEquality
        .Add "_type",        "Integer"
        .Add "_description", "Numeric Equality Value"
    End With

    objParamDetails.Add "EventOIDStrEquality", NewDictionaryObject()
    With objParamDetails.Item("EventOIDStrEquality")
        .Add "_value",       PRM_EventOIDStrEquality
        .Add "_type",        "String"
        .Add "_description", "Create event for String equality violation?"
    End With

    objParamDetails.Add "OIDStrInequality", NewDictionaryObject()
    With objParamDetails.Item("OIDStrInequality")
        .Add "_value",       PRM_OIDStrInequality
        .Add "_type",        "String"
        .Add "_description", "Check Inequality instead of Equality?"
    End With

    objParamDetails.Add "OIDStrInsensitive", NewDictionaryObject()
    With objParamDetails.Item("OIDStrInsensitive")
        .Add "_value",       PRM_OIDStrInsensitive
        .Add "_type",        "String"
        .Add "_description", "Case Insensitive instead of Sensitive?"
    End With

    objParamDetails.Add "OIDStrEquality", NewDictionaryObject()
    With objParamDetails.Item("OIDStrEquality")
        .Add "_value",       PRM_OIDStrEquality
        .Add "_type",        "String"
        .Add "_description", "String Equality Value"
    End With

    objMO.SetProperty "_ksParameters", objParamDetails

    Set objParamDetails = Nothing

End Sub


'##############################################################################
'#
'# SetMessageTemplates
'#
'# These message templates are used to build the text that appears in
'# short and detailed event messages.
'#
'# Parameters may be substituted into the message text where indicated
'# by the replacement symbols (%1 for the first parameter, %2 for
'# the second parameter, etc.)
'#
'# You may change the text for a message template as you see fit,
'# including the order in which the replace symbols occur.  For example, 
'# if a message template is: 
'#
'#   "The server %1 was restarted at %2." 
'#
'# You could change it to:
'#
'#   "At %2, the server %1 was restarted."
'#
'##############################################################################
Sub SetMessageTemplates()

    Set gobjMessageTemplates = NewDictionaryObject()

    With gobjMessageTemplates
        .Add "MSG_BASELINE_ESTABLISHED_DETAIL", "Collected initial %1 value for instance %2." & vbLf & "" & vbLf & "Initial Retrieved Value = %3" & vbLf & "Baseline for calculating: %4."
        .Add "MSG_BASELINE_ESTABLISHED_SHORT", "Baseline established for datastream %2."
        .Add "MSG_DATASTREAM_DETAILS", "Raw Value(s) Retrieved:" & vbLf & "" & vbLf & "%1"
        .Add "MSG_DATASTREAM_ID", "%1\%2\%3"
        .Add "MSG_DATASTREAM_LEGEND", "%1\%2^^%3"
        .Add "MSG_INTERNAL_FAILURE_DETAIL", "An internal failure occurred that prevented the current iteration of the job from completing.  The following information should be provided to NetIQ Support:" & vbLf & "" & vbLf & "%1"
        .Add "MSG_INTERNAL_FAILURE_SHORT", "Internal failure"
        .Add "MSG_INVALID_KS_PARMS_DETAIL", "The job cannot be run because the value of one or more of the parameters for the Knowledge Script are invalid." & vbLf & "" & vbLf & "%1"
        .Add "MSG_INVALID_KS_PARMS_SHORT", "Invalid KS parameter(s)"
        .Add "MSG_INVALID_PERCENTAGE", "The value for the ""%1"" parameter (""%2"") is an invalid percentage."
        .Add "MSG_INVALID_REAL_NUMBER", "The value for the ""%1"" parameter (""%2"") is an invalid real number."
        .Add "MSG_NOT_INSTALLED", "The component is not installed."
        .Add "MSG_POLL_TIMEOUT_TOO_LONG", "" & vbLf & "" & vbLf & "The Polling Timeout value of %1 seconds must be less than the" & vbLf & "Polling Interval value of %2 seconds." & vbLf & "" & vbLf & "Please lower the Timeout value or increase the Interval value."
        .Add "MSG_POLL_TIME_TOO_LONG", "" & vbLf & "" & vbLf & "The polling time required to execute this script is longer than the" & vbLf & "script interval. The Polling Attempts is %1, the Polling Interval" & vbLf & "is %2 seconds, and %3 is the number of devices to be polled." & vbLf & "" & vbLf & "This is a total polling time of %4 seconds, which is too long for a script" & vbLf & "interval of %5 seconds." & vbLf & "" & vbLf & "Please change the polling parameters or script interval so that the script" & vbLf & "has enough time to complete between iterations."
        .Add "MSG_SNMP_ERROR_DETAIL", "Retrieval of %1 from %2 resulted in an SNMP Response error." & vbLf & "" & vbLf & "The SNMP Response reported an error code of %3."
        .Add "MSG_SNMP_ERROR_SHORT", "SNMP response error from %2 has occurred."
        .Add "MSG_SNMP_FAILURE_DETAIL", "Retrieval of %1 from %2 resulted in an SNMP failure." & vbLf & "" & vbLf & "%3"
        .Add "MSG_SNMP_FAILURE_SHORT", "SNMP failure contacting %2 has occurred."
        .Add "MSG_SNMP_NORESPONSE_DETAIL", "Retrieval of %1 from %2 resulted in an SNMP timeout." & vbLf & "" & vbLf & "This can be caused by several issues:" & vbLf & "1. The device is down or is not running an SNMP agent." & vbLf & "2. Network congestion or packet loss has occurred on this request." & vbLf & "3. The SNMP community string supplied is incorrect."
        .Add "MSG_SNMP_NORESPONSE_SHORT", "SNMP timeout from %2 has occurred."
        .Add "MSG_SNMP_SUCCESS_GETTABLE_DETAIL", "Retrieval of %1 from %2 has succeeded." & vbLf & "" & vbLf & "Table Indices: %3" & vbLf & "" & vbLf & "%4"
        .Add "MSG_SNMP_SUCCESS_GETTABLE_SHORT", "Successful retrieval from %2."
        .Add "MSG_SNMP_SUCCESS_GET_DETAIL", "Retrieval of %1 from %2 has succeeded." & vbLf & "" & vbLf & "%3"
        .Add "MSG_SNMP_SUCCESS_GET_SHORT", "Successful retrieval from %2."
        .Add "MSG_SNMP_SUCCESS_POLLTABLE_DETAIL", "Polling of %1 from %2 completed %3 of %4 attempts." & vbLf & "" & vbLf & "Table Indices: %5" & vbLf & "" & vbLf & "Total Polling Time: %6 seconds" & vbLf & "%7" & vbLf & "Result Units: %8" & vbLf & "" & vbLf & "%9"
        .Add "MSG_SNMP_SUCCESS_POLLTABLE_SHORT", "Successful poll of %2."
        .Add "MSG_SNMP_SUCCESS_POLL_DETAIL", "Polling of %1 from %2 completed %3 of %4 attempts." & vbLf & "" & vbLf & "Total Polling Time: %5 seconds" & vbLf & "%6" & vbLf & "Result Units: %7" & vbLf & "" & vbLf & "%8"
        .Add "MSG_SNMP_SUCCESS_POLL_SHORT", "Successful poll of %2."
        .Add "MSG_THRESHOLD_EQUAL", "%1 for %2 equals threshold value."
        .Add "MSG_THRESHOLD_GREATER_THAN", "%1 for %2 greater than threshold value."
        .Add "MSG_THRESHOLD_GREATER_THAN_OR_EQUAL", "%1 for %2 greater than or equal to threshold value."
        .Add "MSG_THRESHOLD_LESS_THAN", "%1 for %2 less than threshold value."
        .Add "MSG_THRESHOLD_LESS_THAN_OR_EQUAL", "%1 for %2 less than or equal to threshold value"
        .Add "MSG_THRESHOLD_NOT_EQUAL", "%1 for %2 does not equal threshold value."
        .Add "MSG_VALUE_NOT_INTEGER", "The value for the ""%1"" parameter (""%2"") must be an integer."
        .Add "MSG_VALUE_TOO_LARGE", "The largest value allowed for the ""%1"" parameter (""%2"") is %3."
        .Add "MSG_VALUE_TOO_SMALL", "The smallest value allowed for the ""%1"" parameter (""%2"") is %3."

    End With

End Sub


'##############################################################################
'#
'# AreScriptParametersValid
'#
'##############################################################################
Function AreScriptParametersValid(ByRef objMO)

    Dim boolParametersValid
    Dim strInvalidParams
    Dim oidList
    Dim count

    '#
    '# Assume all parameters are valid
    '#
    boolParametersValid  = true

    '#
    '# Validate does the following:
    '# - Checks that all required properties have been set
    '# - Checks that parameter values conform to expected formats 
    '#   for associated data types (real numbers, IP addresses, etc.)
    '# - Checks that parameter values fall within any specified ranges 
    '#
    strInvalidParams = objMO.Validate()

    '#
    '# Set global value of object name
    '#     NOTE - This cannot be done until after "Validate" is called
    '#
    InitializeCurrentObjectName objMO

    '#
    '# Add any custom validations here
    '#     If any setting is invalid,
    '#     add it to the end of the strInvalidParams string
    '#
    '# Must be at least one Descriptive ODE/OID supplied 
    count = 0
    oidList = Split(PRM_OIDIndexList, gstrObjectTypeDelimiter, -1)
    For I = 0 To UBound(oidList)
        If Len(oidList(I)) > 0 Then
            count = count + 1
        End If
    Next
    If count = 0 Then
       strInvalidParams = strInvalidParams & vbLf & _
           "At least one Descriptive ODE/OID must be supplied."
    End If
    '# Must be at least one Data ODE/OID supplied 
    count = 0
    oidList = Split(PRM_OIDDataList, gstrObjectTypeDelimiter, -1)
    For I = 0 To UBound(oidList)
        If Len(oidList(I)) > 0 Then
            count = count + 1
        End If
    Next
    If count = 0 Then
       strInvalidParams = strInvalidParams & vbLf & _
           "At least one Data ODE/OID must be supplied."
    End If
    '# EventBaselineEstablished can only be selected if Delta selected
    If (StrComp(PRM_OIDDelta, "n", vbTextcompare) = 0) And _
       (StrComp(PRM_EventBaselineEstablished, "y", vbTextcompare) = 0) Then
       strInvalidParams = strInvalidParams & vbLf & _
           "Create Event Baseline Established can only be selected with Calculate Delta."
    End If
    '# String Equality Check can't be selected with any numeric stuff
    If (StrComp(PRM_EventOIDStrEquality, "y", vbTextcompare) = 0) And _
       ((StrComp(PRM_OIDDelta, "y", vbTextcompare) = 0) Or _
        (StrComp(PRM_OIDMultiply, "y", vbTextcompare) = 0) Or _
        (StrComp(PRM_OIDDivisor, "y", vbTextcompare) = 0) Or _
        (StrComp(PRM_OIDPercent, "y", vbTextcompare) = 0) Or _
        (StrComp(PRM_EventOIDMaxThresh, "y", vbTextcompare) = 0) Or _
        (StrComp(PRM_EventOIDMinThresh, "y", vbTextcompare) = 0) Or _
        (StrComp(PRM_EventOIDNumEquality, "y", vbTextcompare) = 0)) Then
       strInvalidParams = strInvalidParams & vbLf & _
           "Create Event for String Equality can not be used with any numeric options."
    End If
    '# Num Equality Check can't be selected with Min/Max Threshold
    If (StrComp(PRM_EventOIDNumEquality, "y", vbTextcompare) = 0) And _
       ((StrComp(PRM_EventOIDMaxThresh, "y", vbTextcompare) = 0) Or _
        (StrComp(PRM_EventOIDMinThresh, "y", vbTextcompare) = 0)) Then
       strInvalidParams = strInvalidParams & vbLf & _
           "Create Event for Num Equality can not be used with Min/Max Thresholds."
    End If
    
    If (StrComp(strInvalidParams, "", vbTextcompare) <> 0) Then
        boolParametersValid = False
        
        '#
        '# Call function to abort script
        '# 
        HandleInvalidScriptParams objMO, strInvalidParams
             
    End If

    AreScriptParametersValid = boolParametersValid

End Function


'##############################################################################
'#
'# InitializeCurrentObjectName
'#
'##############################################################################
Sub InitializeCurrentObjectName(ByRef objMO)

    '# Handle errors locally
    On Error Resume Next
    
    Dim strTmpObjName
    
    '# Attempt to move to the first tree view object
    If (objMO.MoveToFirstTreeViewObject()) Then
        strTmpObjName = objMO.GetCurrentTreeViewObjectName()
    End If
    
    '# If the object name was retrieved successfully,  
    '#    record it in the global variable
    If (Err.Number = 0) Then
        gstrCurrentObjectName = strTmpObjName    
    End If
    
    '# Note - if the error was set, 
    '#        it is automatically cleared when the sub exits

End Sub


'##############################################################################
'#
'# CollectDataAndHandleResults
'#
'##############################################################################
Sub CollectDataAndHandleResults(ByRef objMO)
    Dim boolMoreTreeViewObjects
    Dim objResults
    Dim intNumDynamicResults
    Dim objDynamicResults
    Dim i
    Dim j
	Dim intNumDatastreams
    Dim strDatastreamName
        
	Dim oDELTAInOctets
	Dim oDELTAOutOctets
	Dim oSpeed
	
	Dim iInUtilization
	Dim iOutUtlization
    Dim formatMsgArgs(2)
    Dim strLegend
    Dim strDataDetails

    boolMoreTreeViewObjects = objMO.MoveToFirstTreeViewObject()

    While (boolMoreTreeViewObjects) 
		Set oDELTAInOctets = NewDictionaryObject()
	 	Set oDELTAOutOctets = NewDictionaryObject()
	 	Set oSpeed = NewDictionaryObject()
	
        gstrCurrentObjectName = objMO.GetCurrentTreeViewObjectName()

        Set objResults = CreateObject("QSnmpMOa.NQTreeViewObjectResults")
        
        objMO.SnmpSyncGetTable objResults 
        objMO.ValidateResults objResults
        intNumDynamicResults = objResults.GetNumberOfDynamicObjectResults

		'each group exists with each OIDData delivered by this skript
        For i = 0 To (intNumDynamicResults - 1)
	        Set objDynamicResults = objResults.GetDynamicObjectResults(i)
	        

            '# If any events occurred while collecting data,
            '# create the appropriate events
            If (StrComp(objDynamicResults.GetProperty("_eventCode"),EVENT_CODE_NO_EVENT, vbTextcompare) <> 0) Then
	            If (objDynamicResults.GetProperty("_doEvent")) Then
	                HandleEventOnCurrentObject objMO, objDynamicResults
	            End If
            End If
	        
		    intNumDatastreams = objDynamicResults.GetNumberOfDatastreams()
		    'count results for group (must parse content for calculation)
		    For j = 0 To (intNumDatastreams-1)
		        strDatastreamName = objDynamicResults.GetDatastreamName(j)
				value = objDynamicResults.GetDatastreamProperty(strDatastreamName, "_value")
				
				If strDatastreamName = ".1.3.6.1.2.1.2.2.1.5" Then
					'ifSpeed
					oSpeed.Add i, value
					
				Elseif strDatastreamName = ".1.3.6.1.2.1.2.2.1.10" Then
					'ifInOctets
					If boolFirstRunning Then
						oMachineInOctets.Add gstrCurrentObjectName, value
					End If
					dummy = value
					value = (value - oMachineInOctets(gstrCurrentObjectName))
					oDELTAInOctets.Add i, value
					oMachineInOctets(gstrCurrentObjectName) = dummy
					
				Elseif strDatastreamName = ".1.3.6.1.2.1.2.2.1.16" Then
					'ifOutOctets
					If boolFirstRunning Then
						oMachineOutOctets.Add gstrCurrentObjectName, value
					End If
					dummy = value
					value = (value - oMachineOutOctets(gstrCurrentObjectName))
					oDELTAOutOctets.Add i, value
					oMachineOutOctets(gstrCurrentObjectName) = dummy
				
				Else
					NQEXT.MSActions 25, "OID doesn't match: " & strDatastreamName, AKPID, resname, ""
				End If
			Next
			
			If PRM_OIDData = "y" Then
				formatMsgArgs(0) = GetMachineName(gstrCurrentObjectName)
	        	formatMsgArgs(1) = "Incoming"
	        	formatMsgArgs(2) = "%"
	        	strLegend        = FormatMessage("MSG_DATASTREAM_LEGEND", formatMsgArgs)
	        	
	        	formatMsgArgs(0) = "Incomming raw value: " & oDELTAInOctets(i) & " Octets"
	        	strDataDetails   = FormatMessage("MSG_DATASTREAM_DETAILS", formatMsgArgs)
				
				Set objNqwrap = objMO.GetNQExtWrapper()
				
				'calculation goes as follows:
				'
				'	DELTA(ifInOctets)*8*100
				'	-----------------------
				' IntervalTimeInSec * ifSpeed
				'
				'	DELTA = NewValue ifInOctets - LastValue ifInOctets
				
				iInUtilization = ((oDELTAInOctets(i) * 8 * 100) / (NQExt.GetKPInterval() * oSpeed(i)))
				iOutUtilization = ((oDELTAOutOctets(i) * 8 * 100) / (NQExt.GetKPInterval() * oSpeed(i)))
				
				
				'create events if neccessary
				If PRM_EventIncomming = "y" And iInUtilization > PRM_IncommingThreshold Then
					NQEXT.MSActions PRM_IncommingSeverity, "Incomming traffic reaches threshold" , _
					AKPID, resname, "Incomming traffic(" & iInUtilization & " %) above threshold(" & PRM_IncommingThreshold & " %)."
				End If
				
				If PRM_EventOutgoing = "y" And iOutUtilization > PRM_OutgoingThreshold Then
					NQEXT.MSActions PRM_OutgoingSeverity, "Outgoing traffic reaches threshold" , _
					AKPID, resname, "Outgoing traffic(" & iOutUtilization & " %) above threshold(" & PRM_OutgoingThreshold & " %)."
				End If
				
				objNqwrap.CreateData "InUtilization_ " & gstrCurrentObjectName & i, strLegend, _
	            "", gstrCurrentObjectName, iInUtilization, _
	            strDataDetails, 0
	            
	            formatMsgArgs(0) = GetMachineName(gstrCurrentObjectName)
	        	formatMsgArgs(1) = "Outgoing"
	        	formatMsgArgs(2) = "%"
	        	strLegend        = FormatMessage("MSG_DATASTREAM_LEGEND", formatMsgArgs)
	        	
	        	formatMsgArgs(0) = "Outgoing raw value: " & oDELTAOutOctets(i) & " Octets"
	        	strDataDetails   = FormatMessage("MSG_DATASTREAM_DETAILS", formatMsgArgs)
	            
	            objNqwrap.CreateData "OutUtilization_ " & gstrCurrentObjectName & i, strLegend, _
	            "", gstrCurrentObjectName, iOutUtilization, _
	            strDataDetails, 0
	            
	        	Set objNqwrap = Nothing
        	End If
        
            Set objDynamicResults = Nothing

        Next
        'destroy objects
        Set objResults = Nothing
        Set oDELTAInOctets = Nothing
	 	Set oDELTAOutOctets = Nothing
	 	Set oSpeed = Nothing
        
        boolMoreTreeViewObjects = objMO.MoveToNextTreeViewObject()
    Wend    
End Sub

'##############################################################################
'#
'# GetName
'#
'##############################################################################
Function GetName(Byval printedValue)
	Dim iStart
	Dim iEnd
	Dim strNew

    iStart = InStr(1, printedValue, """") + 1
    iEnd = InStr(iStart, printedValue, """")
    
    GetName = Mid(printedValue, iStart, (iEnd - iStart))
End Function

'##############################################################################
'#
'# GetMachineName
'#
'##############################################################################
Function GetMachineName(Byval ObjectName)
	Dim iStart
	Dim iEnd
	Dim strNew
	
	iStart = Instr(1,ObjectName, "SNMP:")
	If iStart >= 0 Then
		strNew = Mid(ObjectName, iStart, (Len(ObjectName)-iStart)+ 1)
	Else
		strNew = ObjectName
	End If
	GetMachineName = strNew
End Function

'##############################################################################
'#
'# BuildDynamicLegend
'#
'##############################################################################
Function BuildDynamicLegend(ByRef objMO, _
                            ByRef objResults, _
                            strDatastreamName)

    Dim strKSName
    Dim strACApplication
    Dim strACType
    Dim strACInstanceInfo
    Dim strObjectName
    Dim strFullPathObjectName
    Dim strFullPathDelimiter
    Dim strACDescription
    Dim strACUnits
    Dim strDynamicLegend

    strKSName        = "Snmp_SyncGet_Network_Utilization"
    strACApplication = "SNMP"
    strACType        = "Devices"

    strACInstanceInfo = BuildDatastreamInstanceInfo(objMO, objResults, strDatastreamName)
    strACDescription  = objMO.GetDatastreamProperty(strDatastreamName, "_acDescription")
    strACUnits        = objResults.GetDatastreamProperty(strDatastreamName, "_units")
    strObjectName     = objMO.GetCurrentObjectTypeAsString() & " = " & _
                        objMO.GetCurrentTreeViewObjectLeafName()
                                
    If (objMO.GetProperty("_fullpath")) Then
        strFullPathObjectName = objMO.GetCurrentObjectTypeAsString() & " = " & _
                                objMO.GetCurrentTreeViewObjectDetail("_instance")
        strFullPathDelimiter  = objMO.GetProperty("_fullpathDelimiter")    
    Else                               
        strFullPathObjectName = ""
        strFullPathDelimiter  = ""
    End If

    strDynamicLegend = _
        "<?xml version='1.0'?>"                                                      & _
        "<APPMANAGER>"                                                               & _
          "<LEGENDDETAIL>"                                                           & _
            "<ORIGINKSNAME>"       & strKSName             & "</ORIGINKSNAME>"       & _
            "<APPLICATION>"        & strACApplication      & "</APPLICATION>"        & _
            "<ACTYPE>"             & strACType             & "</ACTYPE>"             & _
            "<OBJECTINFO>"         & strACInstanceInfo     & "</OBJECTINFO>"         & _ 
            "<OBJECTNAME>"         & strObjectName         & "</OBJECTNAME>"         & _
            "<FULLPATHOBJECTNAME>" & strFullPathObjectName & "</FULLPATHOBJECTNAME>" & _
            "<FULLPATHDELIM>"      & strFullPathDelimiter  & "</FULLPATHDELIM>"      & _
            "<DESCRIPTION>"        & strACDescription      & "</DESCRIPTION>"        & _
            "<UNIT>"               & strACUnits            & "</UNIT>"               & _      
          "</LEGENDDETAIL>"                                                          & _
        "</APPMANAGER>"

    BuildDynamicLegend = strDynamicLegend

End Function


'##############################################################################
'#
'# BuildDatastreamInstanceInfo
'#
'##############################################################################
Function BuildDatastreamInstanceInfo(ByRef objMO, _
                                     ByRef objResults, _
                                     strDatastreamName)

    Dim strInstanceInfo

    strInstanceInfo = objResults.GetDatastreamProperty(strDatastreamName, "_legendInstance")

    BuildDatastreamInstanceInfo = strInstanceInfo

End Function


'##############################################################################
'#
'# HandleThresholdEvents
'#
'##############################################################################
Sub HandleThresholdEvents(ByRef objMO, _
                          ByRef objResults, _
                          strDatastreamName)
                          
    Dim strEventShortMsg
    Dim strEventDetailMsg
    Dim objNqwrap

    If (objResults.GetDatastreamProperty(strDatastreamName, _
                                         "_thresholdCrossed")) Then
        
        strEventShortMsg = _
            FormatMessage( _
                objResults.GetDatastreamProperty(strDatastreamName, _
                                                 "_eventShortMsgID"), _
                objResults.GetDatastreamProperty(strDatastreamName, _
                                                 "_eventMsgArguments"))

        strEventDetailMsg = _
            FormatThresholdDetailsXML(objMO, objResults, strDatastreamName)
        
        Set objNqwrap = objMO.GetNQExtWrapper()
    
        objNqwrap.CreateEvent _
            objResults.GetDatastreamProperty(strDatastreamName, _
                                             "_eventSeverity"), _
            strEventShortMsg, _
            AKPID, _
            gstrCurrentObjectName, _
            objResults.GetDatastreamProperty(strDatastreamName, _
                                             "_value"), _
            strEventDetailMsg, _
            "", _
            0, _
            False, _
            False

        Set objNqwrap = Nothing

    End If

End Sub


'##############################################################################
'#
'# HandleEventOnCurrentObject
'#
'##############################################################################
Sub HandleEventOnCurrentObject(ByRef objMO, ByRef objResults)

    Dim eventCode
    Dim strEventShortMsg
    Dim strEventDetailMsg
    Dim objNqwrap

    eventCode = objResults.GetProperty("_eventCode")

    strEventShortMsg = _
        FormatMessage( _
            objResults.GetProperty("_eventShortMsgID"), _
            objResults.GetProperty("_eventMsgArguments"))

    strEventDetailMsg = _
        FormatMessage( _
            objResults.GetProperty("_eventDetailMsgID"), _
            objResults.GetProperty("_eventMsgArguments"))
            
    Set objNqwrap = objMO.GetNQExtWrapper()

    If eventCode <> EVENT_CODE_SNMP_FAILURE Then
        objNqwrap.CreateEvent _
            objResults.GetProperty("_eventSeverity"), _
            strEventShortMsg, _
            AKPID, _
            gstrCurrentObjectName, _
            0, _
            strEventDetailMsg, _
            "", _
            0, _
            False, _
            False
    Else
        objNqwrap.AbortScript _
            gstrCurrentObjectName, _
            strEventDetailMsg, _
            objResults.GetProperty("_eventSeverity"), _
            True
    End If

    Set objNqwrap = Nothing

End Sub


'##############################################################################
'#
'# HandleEventOnDatastream
'#
'##############################################################################
Sub HandleEventOnDatastream(ByRef objMO, ByRef objResults, strDatastreamName)
    Dim strEventShortMsg
    Dim strEventDetailMsg
    Dim objNqwrap

    strEventShortMsg = _
        FormatMessage( _
            objResults.GetDatastreamProperty(strDatastreamName, _
                                             "_eventShortMsgID"), _
            objResults.GetDatastreamProperty(strDatastreamName, _
                                             "_eventMsgArguments"))

    strEventDetailMsg = _
        FormatMessage( _
             objResults.GetDatastreamProperty(strDatastreamName, _
                                              "_eventDetailMsgID"), _
             objResults.GetDatastreamProperty(strDatastreamName, _
                                              "_eventMsgArguments")) 
             
    Set objNqwrap = objMO.GetNQExtWrapper()

    objNqwrap.CreateEvent _
        objResults.GetDatastreamProperty(strDatastreamName, _
                                         "_eventSeverity"), _
        strEventShortMsg, _
        AKPID, _
        gstrCurrentObjectName, _
        0, _
        strEventDetailMsg, _
        "", _
        0, _
        False, _
        False

    Set objNqwrap = Nothing

End Sub


'##############################################################################
'#
'# HandleCreateMOError
'#
'##############################################################################
Sub HandleCreateMOError()

    Dim formatMsgArgs()

    NQExt.AbortScript gstrCurrentObjectName, _
                      FormatMessage("MSG_NOT_INSTALLED", formatMsgArgs), _
                      10, _
                      1

End Sub


'##############################################################################
'#
'# HandleInvalidScriptParams
'#
'##############################################################################
Sub HandleInvalidScriptParams(ByRef objMO, strInvalidParams)

    Dim formatMsgArgs(0)
    Dim objNqwrap 

    formatMsgArgs(0) = strInvalidParams

    Set objNqwrap = objMO.GetNQExtWrapper()

    objNqwrap.AbortScript gstrCurrentObjectName, _
                          FormatMessage("MSG_INVALID_KS_PARMS_DETAIL", _
                                        formatMsgArgs), _
                          10, _
                          1

    Set objNqwrap = Nothing
                       
End Sub


'##############################################################################
'#

'##############################################################################
'#
'# HandleVersionCheckMOError
'#
'##############################################################################
Sub HandleVersionCheckMOError(ByRef objMO, actualVersion, requiredVersion)

  Dim formatMsgArgs(1)
  Dim objNqwrap 

  formatMsgArgs(0) = actualVersion
  formatMsgArgs(1) = requiredVersion

  Set objNqwrap = objMO.GetNQExtWrapper()

  objNqWrap.AbortScript gstrCurrentObjectName, _
                        FormatMessage("MSG_VERSION_CHECK_FAILED", _
                                      formatMsgArgs), _
                        10, _
                        1

  Set objNqwrap = Nothing

End Sub


'##############################################################################
'#
'# HandleVersionCheckObjectError
'#
'##############################################################################
Sub HandleVersionCheckObjectError(ByRef objMO, objName, requiredVersion)

  Dim formatMsgArgs(2)
  Dim objNqwrap 

  formatMsgArgs(0) = objName
  formatMsgArgs(1) = requiredVersion
  formatMsgArgs(2) = requiredVersion

  Set objNqwrap = objMO.GetNQExtWrapper()

  objNqWrap.AbortScript gstrCurrentObjectName, _
                        FormatMessage("MSG_SNMP_OBJECT_VERSION_MISMATCH", _
                                      formatMsgArgs), _
                        10, _
                        1

  Set objNqwrap = Nothing

End Sub


'# HandleRunTimeError
'#
'##############################################################################
Sub HandleRunTimeError()

    Dim formatMsgArgs(0)
    Dim strDescription
    
    'By default, use only the Err.Description in the detail message 
    strDescription = Err.Description 

    'If the Err.Description is blank,
    '    build a string with any available error information 
    If (StrComp(strDescription, "", vbTextcompare) = 0) Then
        strDescription = "Error number: "       & CStr(Err.Number) & vbLf & _
                         "Error source: "       & Err.Source       & vbLf & _
                         "Error help context: " & Err.HelpContext  & vbLf & _
                         "Error help file: "    & Err.HelpFile     & vbLf & _
                         "Error description: "  & Err.Description
    End If
    
    formatMsgArgs(0) = strDescription
                   
    NQExt.CreateEvent _
        10, _ 
        FormatMessage("MSG_INTERNAL_FAILURE_SHORT", formatMsgArgs), _ 
        AKPID, _ 
        gstrCurrentObjectName, _ 
        0.0, _
        FormatMessage("MSG_INTERNAL_FAILURE_DETAIL", formatMsgArgs), _ 
        "", _ 
        0, _ 
        0

End Sub


'##############################################################################
'#
'# FormatMessage
'#
'##############################################################################
Function FormatMessage(ByRef strTemplateId, _
                       ByRef arrReplacements())

    Dim strMessage 
    Dim i
    Dim objRegEx
    
    '#
    '# First function parameter is the message template id
    '#    any remaining elements are contained in the array  
    '#    passed as the second parameter
    '#
    strMessage = gobjMessageTemplates.Item(strTemplateId)

    '# Handle the case where there are no array elements
    If (ArrayHasElements(arrReplacements)) Then

        '#
        '# Create a regular expression
        '#
        Set objRegEx = New RegExp   
    
        '#
        '# Loop over any items to be substituted
        '#
        For i = UBound(arrReplacements) To 0 Step -1
            objRegEx.Pattern = "%" & CStr(i+1)
            strMessage = objRegEx.Replace(strMessage, arrReplacements(i))
        Next

        Set objRegEx = Nothing

    End If

    FormatMessage = strMessage
    
End Function


'##############################################################################
'#
'# FormatThresholdDetailsXML
'#
'##############################################################################
Function FormatThresholdDetailsXML(ByRef objMO, _
                                   ByRef objResults, _
                                   strDatastreamName)

    Dim strDatastreamType
    Dim intValueCellType
    Dim objXmlBuilder
    Dim strThresholdXML

    strDatastreamType = objMO.GetDatastreamProperty(strDatastreamName, _
                                                    "_type")
    
    If (StrComp(strDatastreamType, "Integer", vbTextcompare) = 0) Then
        intValueCellType = gintNQ_CELL_TYPE_LONG
    Else
        intValueCellType = gintNQ_CELL_TYPE_DOUBLE
    End If 
    
    Set objXmlBuilder = CreateObject("QSnmpMOa.NQXmlDetailBuilder")

    objXmlBuilder.Initialize gintNQ_EVENT_DETAIL, False

    objXmlBuilder.StartNewTable _
        "Threshold", _
        objMO.GetThresholdProperty( _
            strDatastreamName, _
            objResults.GetDatastreamProperty( _
                strDatastreamName, "_thresholdIndex"), _
            "_xmlGUID"), _
        gintNQ_TABLE_TYPE_ROW_BASED, _
        "", "Threshold Crossed"
        
    objXmlBuilder.AddColumnDefinition _
        objMO.GetDatastreamProperty(strDatastreamName, _
                                    "_legendPrefix"), _
        gintNQ_CELL_TYPE_STRING, 64, NULL, NULL, 0, 4
    objXmlBuilder.AddColumnDefinition "Raw Value", _
        gintNQ_CELL_TYPE_STRING, 64, NULL, NULL, 0, 4
    objXmlBuilder.AddColumnDefinition "Value", _
        intValueCellType, 64, NULL, NULL, 0, 4
    objXmlBuilder.AddColumnDefinition "Threshold", _
        intValueCellType, 64, NULL, NULL, 0, 4
    objXmlBuilder.AddColumnDefinition "Units", _
        gintNQ_CELL_TYPE_STRING, 64, NULL, NULL, 0, 4
        
    objXmlBuilder.StartRow

    objXmlBuilder.AddCell _
        objResults.GetDatastreamProperty(strDatastreamName, _
                                         "_legendInstance"), ""  
    objXmlBuilder.AddCell _
        objResults.GetDatastreamProperty(strDatastreamName, _
                                         "_printedValue"), "" 
    objXmlBuilder.AddCell _
        objResults.GetDatastreamProperty(strDatastreamName, _
                                         "_value"), ""  
    objXmlBuilder.AddCell _
        objResults.GetDatastreamProperty(strDatastreamName, _
                                         "_threshold"), ""    
    objXmlBuilder.AddCell _
        objResults.GetDatastreamProperty(strDatastreamName, _
                                         "_units"), "" 

    objXmlBuilder.FinishRow

    objXmlBuilder.FinishTable

    strThresholdXML = objXmlBuilder.AsXml() 

    Set objXmlBuilder = Nothing

    FormatThresholdDetailsXML = strThresholdXML
                                  
End Function 


'##############################################################################
'#
'# ConvertToBool
'#
'##############################################################################
Function ConvertToBool(strYN)
    Dim boolVal
    If (StrComp(LCase(strYN), "y", vbTextcompare) = 0) Then
        boolVal = True
    Else
        boolVal = False
    End If
    ConvertToBool = boolVal
End Function


'##############################################################################
'#
'# NewDictionaryObject
'#
'##############################################################################
Function NewDictionaryObject()

    Set NewDictionaryObject = CreateObject("Scripting.Dictionary")
    
End Function


'##############################################################################
'#
'# ArrayHasElements
'#
'# Note - VBScript does not provide a means to determine if an array has any
'#        elements, other than to catch a run-time error when attempting to 
'#        determine the array's lower and/or upper bounds.
'#
'# Ex. Dim testArr()
'#     IsArray(testArr)  -> True
'#     IsEmpty(testArr)  -> False
'#     LBound(testArr)   -> ERROR: Number=9; Desc=Subscript out of range
'#     UBound(testArr)   -> ERROR: Number=9; Desc=Subscript out of range 
'#
'##############################################################################
Function ArrayHasElements(ByRef arrTest())

    On Error Resume Next

    Dim boolHasElements
    Dim intUpperBound

    '# Assume the array does have at least one element
    boolHasElements = True

    If (Not IsArray(arrTest)) Then

        '# Ignore non-array argument
        boolHasElements = False
  
    Else

        '# Check if this is an empty array
        intUpperBound = UBound(arrTest)

        If (Err.Number <> 0) Then
            If (Err.Number = 9) Then
                boolHasElements = False
                Err.Clear
            Else
                '# Some other error occurred, 
                '#     so throw it to the top-level error handler

                '# Disable local error handling
                On Error GoTo 0 

                '# And raise the same error again
                Err.Raise  Err.Number, _
                           Err.Source, _
                           Err.Description, _
                           Err.HelpFile, _
                           Err.HelpContext
            End If
        End If  
    End If  

    ArrayHasElements = boolHasElements 

End Function


'##############################################################################


]]>
</Script>
</ScriptDef>

