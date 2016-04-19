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

'##############################################################################
'#
'# Global Constants and Variables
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
    
    Dim objMO

    PushTraceLabel "Main"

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
            '# Perform operation and create events
            '#
            PerformOperationAndHandleResults objMO
        End If
    
        '#
        '# Delete the MO
        '#
        Set objMO = Nothing
        
    Else
        HandleCreateMOError PRM_SeverityJobFailure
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
    
    SetObjectDetails objMO
    SetEventProperties objMO
    SetParameterProperties objMO
       
    objMO.SetProperty "_objectTypeDelimiter", ","
    objMO.SetProperty "_fullpath", true
    objMO.SetProperty "_fullpathDelimiter", ":"

    Dim strRequiredObjectTypeOrder
    strRequiredObjectTypeOrder = _
        "@@OBJECT_SET_ORDER@@"

    objMO.SetProperty "_requiredObjectTypeOrder", strRequiredObjectTypeOrder

    objMO.Trace 1, "<== SetProperties"
    PopTraceLabel    
End Sub


'##############################################################################
'#
'# PerformOperationAndHandleResults
'#
'##############################################################################
Sub PerformOperationAndHandleResults(ByRef objMO)

    Dim boolMoreTreeViewObjects
    Dim objResults

    PushTraceLabel "PerformOperationAndHandleResults"
    objMO.Trace 1, "==> PerformOperationAndHandleResults"

    boolMoreTreeViewObjects = objMO.MoveToFirstTreeViewObject()

    '#
    '# Loop through the list of TreeView objects on which
    '# the KS was dropped
    '#
    While (boolMoreTreeViewObjects) 

        '# 
        '# Update current tree view object
        '# 
        gstrCurrentObjectName = objMO.GetCurrentTreeViewObjectName()
        objMO.Trace 2, "    gstrCurrentObjectName = " & gstrCurrentObjectName

        '#
        '# Create the results object
        '#
        Set objResults = CreateObject("@@MO_PACKAGE_NAME@@.NQTreeViewObjectResults")

        '#
        '# Perform the operation on the application
        '#
@@MO_FUNCTION_CALLS@@
        '#
        '# Check the results to make sure the required properties
        '# are present and the values are of the correct type
        '#
        objMO.ValidateResults objResults
        
        '#
        '# If any events occurred while performing the operation,
        '# create the appropriate events
        '#
        If (StrComp(objResults.GetProperty("_eventCode"), _
                    EVENT_CODE_NO_EVENT, _
                    vbTextcompare) <> 0) Then
            If (objResults.GetProperty("_doEvent")) Then
                HandleEventOnCurrentObject objMO, objResults
            End If
        End If

        Set objResults = Nothing
        
        boolMoreTreeViewObjects = objMO.MoveToNextTreeViewObject()
        
    Wend

    objMO.Trace 1, "<== PerformOperationAndHandleResults"
    PopTraceLabel    
End Sub

#include "CommonFunctions.vbs"
#include "CommonDetailFunction.vbs"
#include "CommonErrorFunctions.vbs"
#include "CommonOperationFunctions.vbs"
@@INCLUDE_FILES@@
]]>
</Script>
</ScriptDef>
