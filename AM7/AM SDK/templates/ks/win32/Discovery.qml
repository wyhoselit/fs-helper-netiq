<PROLOGUE>
<![CDATA[

'###
'### Copyright (c) 2004  NetIQ Corporation. All rights reserved.
'### 

]]>
</PROLOGUE>


<KSID>
  <Type>Regular</Type>
  <Name>@@FILE_NAME@@</Name>
  <Desc>@@SCRIPT_DESC@@</Desc>
  <Version>
    <AppManID>4.6.204.0</AppManID>
    <KSVerID>1.0</KSVerID>
  </Version>
  <NeedPWD>0</NeedPWD>
  <AdminOnly>0</AdminOnly>
  <UnixOnly>0</UnixOnly>
  <DataSrcID>0</DataSrcID>
</KSID>

<ObjType fullpath="1" dropfolderlist="0" styleversion="4">
@@OBJECT_TYPES@@</ObjType>

@@SCHEDULE@@

<DataSrc></DataSrc>

<Parameter>
  <Desc>@@PARAMS_DESC@@</Desc>
@@PARAMETERS@@
  <Param name="AKPID">
    <Desc>Action taken</Desc>
    <Value>AKP_NULL</Value>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
</Parameter>

<ActionDef></ActionDef>

<ScriptDef>
  <Script language="VBScript">
<![CDATA[

'##############################################################################
'#
'# How to make typical customizations to this KS:
'#
'# - Changing the text of a short or detailed event message:
'#
'#   Based on the text that you see for the short or detailed event message,
'#   find the message template in the SetMessageTemplates sub that was 
'#   used to produce that text and change it as you see fit.
'#
'##############################################################################

#include "CommonVariables.vbs"

'##############################################################################
'#
'# Main
'#
'##############################################################################
Sub Main()

    On Error Resume Next

    PushTraceLabel "Main"
    
    Dim objMO

    gstrCurrentObjectName = NT_MachineFolder

    '#
    '# Message templates must be available immediately
    '#
    SetMessageTemplates

    '#
    '# Perform body of the script
    '#
    DoMainProcessing objMO

    '#
    '# Handle any run time errors in the code that occurred
    '#
    If (Err.Number <> 0) Then
        HandleRunTimeError objMO
    End If
    
    Set gobjMessageTemplates = Nothing
@@ADDITIONAL_MO_DELETES@@
    Set objMO = Nothing

    PopTraceLabel
End Sub


'##############################################################################
'#
'# DoMainProcessing
'#
'##############################################################################
Sub DoMainProcessing(ByRef objMO)

    PushTraceLabel "DoMainProcessing"

    '#
    '# Check to make sure the MO has been installed and
    '#     create the MO
    '#
    If (CreateMO(objMO, "@@MO_PACKAGE_NAME@@", "@@MO_CLASS_NAME@@")) Then

        objMO.Initialize

        objMO.SetNQExtPointer(NQExt)

        '#
        '# Change the trace level to a value > 0
        '# to turn on tracing
        '#
        objMO.SetTraceLevel 0
@@ADDITIONAL_MO_CREATES@@
        '#
        '# Tell the MO about the properties for this KS
        '#
        SetProperties objMO
    
        '#
        '# Validate the parameters for the KS
        '#
        If (AreScriptParametersValid(objMO)) Then
            '# 
            '# Discover information and create events
            '#
            DiscoverInfoAndHandleResults objMO
        End If
    
        '#
        '# Delete the MO
        '#
        Set objMO = Nothing
        
    Else
        HandleCreateMOError PRM_SeverityNotInstalled
    End If

    PopTraceLabel
End Sub


'##############################################################################
'#
'# SetProperties
'#
'##############################################################################
Sub SetProperties(ByRef objMO)

    PushTraceLabel "SetProperties"
    objMO.Trace 1, "==> SetProperties"

    objMO.SetProperty "_messageTemplates", gobjMessageTemplates
    objMO.SetProperty "_amsdkVersion", "@@AM_SDK_VERSION@@"
    objMO.SetProperty "_moduleVersion", "@@MODULE_VERSION@@"
    objMO.SetProperty "_fullpath", true
    objMO.SetProperty "_fullpathDelimiter", ":"
    
    SetObjectDetails objMO
    SetEventProperties objMO
    SetParameterProperties objMO

    Dim strRequiredObjectTypeOrder
    strRequiredObjectTypeOrder = _
        "@@OBJECT_SET_ORDER@@"

    objMO.SetProperty "_requiredObjectTypeOrder", strRequiredObjectTypeOrder

    objMO.Trace 1, "<== SetProperties"
    PopTraceLabel
End Sub

'##############################################################################
'#
'# DiscoverInfoAndHandleResults 
'#
'##############################################################################
Sub DiscoverInfoAndHandleResults(ByRef objMO)

    Dim objResults

    PushTraceLabel "DiscoverInfoAndHandleResults"
    objMO.Trace 1, "==> DiscoverInfoAndHandleResults"

    '#
    '# Create the results object
    '#
    Set objResults = CreateObject("@@MO_PACKAGE_NAME@@.NQTreeViewObjectResults")

    '#
    '# Gather the discovery results
    '#
@@MO_FUNCTION_CALLS@@
    '#
    '# Validate discovery results
    '#
    objMO.ValidateResults objResults

    '#
    '# If the discovery was successful,
    '#     insert the results into the AppManager database
    '#     and record the XML in the the log file
    '#
    If (StrComp(objResults.GetProperty("_eventCode"), _
                EVENT_CODE_DISCOVERY_SUCCESSFUL, _
                vbTextcompare) = 0) Then
        HandleDiscoveryResults objMO, objResults
    End If
        
    '#
    '# If any events occurred during discovery,
    '#     create the appropriate AppManager event
    '#
    If (objResults.GetProperty("_doEvent")) Then
        HandleEventOnCurrentObject objMO, objResults 
    End If   
        
    Set objResults = Nothing

    objMO.Trace 1, "<== DiscoverInfoAndHandleResults"
    PopTraceLabel    
End Sub


'##############################################################################
'#
'# HandleDiscoveryResults
'#
'##############################################################################
Sub HandleDiscoveryResults(ByRef objMO, ByRef objResults)

    Dim strDiscoveryResults

    PushTraceLabel "HandleDiscoveryResults"
    objMO.Trace 1, "==> HandleDiscoveryResults"

    strDiscoveryResults = objResults.GetProperty("_xmlDiscoveryDocument") 

    objMO.GetNQExtWrapper.CreateEvent _
        PRM_SeverityDiscoverySuccessful, _
        objMO.GetMOVersion(), _
        "AKP_DISCOVERY", _
        "@@VIEW_NAME@@", _
        0, _
        strDiscoveryResults , _
        "", _
        0, _
        0

    objMO.GetNQExtWrapper.Trace strDiscoveryResults 

    objMO.Trace 1, "<== HandleDiscoveryResults"
    PopTraceLabel
End Sub


'##############################################################################
'#
'# HandleEventOnCurrentObject
'#
'##############################################################################
Sub HandleEventOnCurrentObject(ByRef objMO, ByRef objResults)

    Dim strEventShortMsg
    Dim strEventDetailMsg
    Dim strEventCode
    Dim intTableNumber
    Dim intDetailNumber
    Dim strTitleID
    Dim strDescriptionID
    Dim strHeaderID
    Dim strCellID
    Dim strTitle
    Dim strDescription
    Dim strHeaderLabel
    Dim strCellValue
    Dim strDetailXML

    Dim arrFormatMsgArgs(0)

    PushTraceLabel "HandleEventOnCurrentObject"
    objMO.Trace 1, "==> HandleEventOnCurrentObject"

    arrFormatMsgArgs(0) = gstrApplicationName

    strEventShortMsg = FormatMessage(objResults.GetProperty("_eventShortMsgID"), arrFormatMsgArgs)

    strEventDetailMsg = ""

    strEventCode = objResults.GetProperty("_eventCode")

    If (StrComp(strEventCode, EVENT_CODE_DISCOVERY_SUCCESSFUL, vbTextcompare) <> 0) Then
        strDetailXML = _
            "<?xml version='1.0'?>" & _
              "<APPMANAGER>"    & _
                "<EVENTDETAIL>"

        intTableNumber = 1
        strTitleID = objMO.GetEventFlagsProperty(strEventCode, "_table" & CStr(intTableNumber) & "_title")

        While (StrComp(strTitleID, "", vbTextcompare) <> 0)
            strDescriptionID = objMO.GetEventFlagsProperty(strEventCode, "_table" & CStr(intTableNumber) & "_description")

            If (intTableNumber = 1) Then
                strTitle = FormatMessageXML(strTitleID, arrFormatMsgArgs)
            Else
                strTitle = FormatMessageXML(strTitleID, objResults.GetProperty("_eventMsgArguments"))
            End If

            strDescription = FormatMessageXML(strDescriptionID, objResults.GetProperty("_eventMsgArguments"))

            strDetailXML = strDetailXML & _
                "<TABLE NAME=""" & strTitle & """ DESCRIPTION=""" & strDescription & """ TRANSPOSED=""1"" UUID=""{E5E3FA36-07F2-4c3b-8A19-20C790D1EA08}"">" & _
                  "<RDEF>"

            intDetailNumber = 1
            strHeaderID = objMO.GetEventFlagsProperty(strEventCode, "_table" & CStr(intTableNumber) & "_detail" & CStr(intDetailNumber) & "_headerID")

            While (StrComp(strHeaderID, "", vbTextCompare) <> 0)
                strHeaderLabel = FormatMessageXML(strHeaderID, objResults.GetProperty("_eventMsgArguments"))
                strDetailXML = strDetailXML & _
                    "<R" & CStr(intDetailNumber) & " NAME=""" & strHeaderLabel & """ TYPE=""String""/>"

                intDetailNumber = intDetailNumber + 1
                strHeaderID = objMO.GetEventFlagsProperty(strEventCode, "_table" & CStr(intTableNumber) & "_detail" & CStr(intDetailNumber) & "_headerID")
            Wend

            strDetailXML = strDetailXML & _
                           "</RDEF>" & _
                           "<C>"

            intDetailNumber = 1
            strCellID = objMO.GetEventFlagsProperty(strEventCode, "_table" & CStr(intTableNumber) & "_detail" & CStr(intDetailNumber) & "_cellID")

            While (StrComp(strCellID, "", vbTextCompare) <> 0)
                strCellValue = FormatMessageXML(strCellID, objResults.GetProperty("_eventMsgArguments"))

                strDetailXML = strDetailXML & _
                    "<R" & CStr(intDetailNumber) & ">" & strCellValue & "</R" & CStr(intDetailNumber) & ">"

                intDetailNumber = intDetailNumber + 1
                strCellID = objMO.GetEventFlagsProperty(strEventCode, "_table" & CStr(intTableNumber) & "_detail" & CStr(intDetailNumber) & "_cellID")
            Wend

            strDetailXML = strDetailXML & _
                "</C>" & _
                "</TABLE>"

            intTableNumber = intTableNumber + 1
            strTitleID = objMO.GetEventFlagsProperty(strEventCode, "_table" & CStr(intTableNumber) & "_title")
        Wend

        strDetailXML = strDetailXML & _
            "</EVENTDETAIL>" & _
            "</APPMANAGER>" 

        strEventDetailMsg = strDetailXML

    End If
            
    WrapperCreateEvent _
        objMO, _
        objResults.GetProperty("_eventKBID"), _
        CInt(objResults.GetProperty("_eventSeverity")), _
        strEventShortMsg, _
        AKPID, _
        gstrCurrentObjectName, _
        0, _
        strEventDetailMsg, _
        "", _
        0, _
        False, _
        False

    objMO.Trace 1, "<== HandleDiscoveryResults"
    PopTraceLabel
End Sub


#include "CommonErrorFunctions.vbs"
#include "CommonFunctions.vbs"
@@INCLUDE_FILES@@
]]>
</Script>
</ScriptDef>
