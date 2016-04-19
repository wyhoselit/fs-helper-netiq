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
'# - Changing a datastream legend:
'#
'#   A datastream legend is created by taking a prefix for the legend, 
'#   adding instance-specific qualifiers, and finally adding units for the
'#   datastream.  
'#
'#   The legend is built using the MSG_DATASTREAM_LEGEND message template.
'#   You may change this template to change the text that separates the
'#   legend prefix, the instance-specific qualifiers, and the units.  You
'#   may even switch the order of the legend prefix and instance-specific
'#   qualifiers.  
'#
'#   To change a legend prefix, look in the SetDatastreamProperties
'#   function for the legend prefix and change it as you see fit.
'#
'#   If the combination of these two steps does not produce the legend that
'#   you would like, you will need to make the following change:
'#
'#   - In the HandleCreateData sub, add your customized code to
'#     build the datastream legend and pass it as the second parameter
'#     in the call to CreateData.
'#
'##############################################################################

#include "CommonVariables.vbs"
#include "CommonMonitorVariables.vbs"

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
            '# Collect data and create events
            '#
            CollectDataAndHandleResults objMO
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
'# CollectDataAndHandleResults
'#
'##############################################################################
Sub CollectDataAndHandleResults(ByRef objMO)

    Dim boolMoreTreeViewObjects
    Dim objResults
    Dim intNumDynamicResults
    Dim objDynamicResults
    Dim i

    PushTraceLabel "CollectDataAndHandleResults"
    objMO.Trace 1, "==> CollectDataAndHandleResults"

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
        '# Retrieve raw values from the application being monitored
        '#
@@MO_FUNCTION_CALLS@@
        '#
        '# Check the results to make sure the required datastreams 
        '# are present and the values are of the correct type
        '#
        objMO.ValidateResults objResults
        
        '#
        '# Get the number of dynamic object results
        '#
        intNumDynamicResults = objResults.GetNumberOfDynamicObjectResults

        '#
        '# Loop through the dynamic object results
        '#
        For i = 0 to (intNumDynamicResults - 1)
            Set objDynamicResults = objResults.GetDynamicObjectResults(i)

            '#
            '# If any events occurred while collecting data,
            '# create the appropriate events
            '#
            If (StrComp(objDynamicResults.GetProperty("_eventCode"), _
                        EVENT_CODE_NO_EVENT, _
                        vbTextcompare) <> 0) Then
                If (objDynamicResults.GetProperty("_doEvent")) Then
                    HandleEventOnCurrentObject objMO, objDynamicResults
                End If
            End If

            '#
            '# If the data was collected successfully,
            '#     calculate delta values as needed
            '#     check for threshold crossings
            '#     create datastreams and threshold events as needed
            '#
            If (objDynamicResults.GetProperty("_doDatastreams")) Then
                objMO.CalculateDeltaBetweenIterations objDynamicResults
                objMO.CheckIfThresholdsCrossed objDynamicResults 
                HandleResults objMO, objDynamicResults
            End If
        
            Set objDynamicResults = Nothing

        Next

        Set objResults = Nothing
        
        boolMoreTreeViewObjects = objMO.MoveToNextTreeViewObject()
        
    Wend

    objMO.Trace 1, "<== CollectDataAndHandleResults"
    PopTraceLabel    
End Sub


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
    Dim arrMessageArguments

    PushTraceLabel "FormatThresholdDetailsXML"
    objMO.Trace 2, "==> FormatThresholdDetailsXML"

    strDatastreamType = objMO.GetDatastreamProperty(strDatastreamName, _
                                                    "_type")
    
    If (StrComp(strDatastreamType, "Integer", vbTextcompare) = 0) Then
        intValueCellType = gintNQ_CELL_TYPE_LONG
    Else
        intValueCellType = gintNQ_CELL_TYPE_DOUBLE
    End If 
    
    Set objXmlBuilder = CreateObject("@@MO_PACKAGE_NAME@@.NQXmlDetailBuilder")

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
        
    objXmlBuilder.AddColumnDefinition "Object", _
        gintNQ_CELL_TYPE_STRING, 64, NULL, NULL, 0, 4
    objXmlBuilder.AddColumnDefinition _
        objMO.GetDatastreamProperty(strDatastreamName, _
                                    "_legendPrefix"), _
        intValueCellType, 64, NULL, NULL, 0, 4
    objXmlBuilder.AddColumnDefinition "Threshold", _
        intValueCellType, 64, NULL, NULL, 0, 4
    objXmlBuilder.AddColumnDefinition "Units", _
        gintNQ_CELL_TYPE_STRING, 64, NULL, NULL, 0, 4
        
    objXmlBuilder.StartRow

    arrMessageArguments = _
        objResults.GetDatastreamProperty(strDatastreamName, _
                                         "_eventMsgArguments")

    objXmlBuilder.AddCell arrMessageArguments(1), ""

    objXmlBuilder.AddCell _
        objResults.GetDatastreamProperty(strDatastreamName, _
                                         "_value"), ""  
    objXmlBuilder.AddCell _
        objResults.GetDatastreamProperty(strDatastreamName, _
                                         "_threshold"), ""    
    objXmlBuilder.AddCell _
        objMO.GetDatastreamProperty(strDatastreamName, _
                                    "_units"), "" 

    objXmlBuilder.FinishRow

    objXmlBuilder.FinishTable

    strThresholdXML = objXmlBuilder.AsXml() 

    Set objXmlBuilder = Nothing

    FormatThresholdDetailsXML = strThresholdXML

    objMO.Trace 2, "<== FormatThresholdDetailsXML"
    PopTraceLabel                                  
End Function 

#include "CommonFunctions.vbs"
#include "CommonDetailFunction.vbs"
#include "CommonErrorFunctions.vbs"
#include "CommonMonitorFunctions.vbs"
@@INCLUDE_FILES@@
]]>
</Script>
</ScriptDef>
