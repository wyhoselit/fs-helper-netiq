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
    
    SetDatastreamProperties objMO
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
'# SetDatastreamProperties
'#
'##############################################################################
Sub SetDatastreamProperties(ByRef objMO)

    PushTraceLabel "SetDatastreamProperties"
    objMO.Trace 1, "==> SetDatastreamProperties"

    '#
    '# This structure tells the MO about properties of each of the 
    '# datastreams.  
    '#
    '# You may change the values for any of the inner Dictionary objects.
    '#
    '# Do not change the keys for the inner or outer Dictionary objects, 
    '# since the MO is expecting these labels.
    '#

    Dim objDatastreamProperties
    Set objDatastreamProperties = NewDictionaryObject()
    
    Dim arrThresholdList()
        
@@DATASTREAM_SET_DETAILS@@
    objMO.SetProperty "_datastreams", objDatastreamProperties
               
    Set objDatastreamProperties = Nothing

    objMO.Trace 1, "<== SetDatastreamProperties"
    PopTraceLabel
End Sub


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
'# HandleResults
'#
'##############################################################################
Sub HandleResults(ByRef objMO, ByRef objResults)

    Dim intNumDatastreams
    Dim strDatastreamName
    Dim i

    PushTraceLabel "HandleResults"
    objMO.Trace 2, "==> HandleResults"

    intNumDatastreams = objResults.GetNumberOfDatastreams()

    '#
    '# Loop through the datastreams for this result
    '#
    For i = 0 to (intNumDatastreams-1)

        strDatastreamName = objResults.GetDatastreamName(i)
        objMO.Trace 2, "    strDatastreamName = " & strDatastreamName

        If (StrComp(objResults.GetDatastreamProperty(strDatastreamName, _
                                                     "_eventCode"), _
                    EVENT_CODE_NO_EVENT, _
                    vbTextcompare) <> 0) Then
            If (objResults.GetDatastreamProperty(strDatastreamName, _
                                                 "_doEvent")) Then
                HandleEventOnDatastream _
                    objMO, objResults, strDatastreamName
            End If
        Else
            '#
            '# Create threshold events as needed
            '#
            HandleThresholdEvents objMO, objResults, strDatastreamName
            
            '#
            '# Create datastreams as needed
            '#
            HandleCreateData objMO, objResults, strDatastreamName
        End If

    Next

    objMO.Trace 2, "<== HandleResults"
    PopTraceLabel
End Sub


'##############################################################################
'#
'# HandleCreateData
'#
'##############################################################################
Sub HandleCreateData(ByRef objMO, _
                     ByRef objResults, _
                     strDatastreamName)
                     
    Dim formatMsgArgs(2)
    Dim strLegend
    Dim strDynamicLegend
    Dim strDataDetails
    Dim strSdkVersionForMO
    Dim strKBID
    Dim objNqwrap

    PushTraceLabel "HandleCreateData"
    objMO.Trace 2, "==> HandleCreateData"

    If (objMO.GetDatastreamProperty(strDatastreamName, "_collectData")) Then

        formatMsgArgs(0) = objMO.GetDatastreamProperty(strDatastreamName, _
                                                       "_legendPrefix")
        formatMsgArgs(1) = objResults.GetDatastreamProperty(strDatastreamName, _
                                                        "_legendInstance")
        formatMsgArgs(2) = objMO.GetDatastreamProperty(strDatastreamName, _
                                                       "_units")

        strLegend        = FormatMessage("MSG_DATASTREAM_LEGEND", formatMsgArgs)
        strDynamicLegend = BuildDynamicLegend(objMO, objResults, strDatastreamName)   
        strDataDetails   = ""

        strSdkVersionForMO = objMO.GetProperty("_amsdkVersionForMO")

        Set objNqwrap = objMO.GetNQExtWrapper()

        If (StrComp(strSdkVersionForMO, "", vbTextcompare) <> 0) Then
            strKBID = "@@KBID_PREFIX@@" & "/Datastream/" & strDatastreamName
 
            objNqwrap.CreateDataEx _
                strKBID, _
                "", _
                objResults.GetDatastreamProperty(strDatastreamName, _
                                                 "_datastreamID"), _
                strLegend, _
                strDynamicLegend, _
                gstrCurrentObjectName, _
                objResults.GetDatastreamProperty(strDatastreamName, _
                                                 "_value"), _
                strDataDetails, _
                0
        Else
            objNqwrap.CreateData _
                objResults.GetDatastreamProperty(strDatastreamName, _
                                                 "_datastreamID"), _
                strLegend, _
                strDynamicLegend, _
                gstrCurrentObjectName, _
                objResults.GetDatastreamProperty(strDatastreamName, _
                                                 "_value"), _
                strDataDetails, _
                0
        End If

        Set objNqwrap = Nothing

    End If

    objMO.Trace 2, "<== HandleCreateData"
    PopTraceLabel
End Sub

'##############################################################################
'#
'# BuildDynamicLegend
'#
'##############################################################################
Function BuildDynamicLegend(ByRef objMO, _
                            ByRef objResults, _
                            strDatastreamName)

    Dim strKSName
    Dim strStaticDescription
    Dim strDynamicDescription
    Dim strObjectName
    Dim strFullPathObjectName
    Dim strFullPathDelimiter
    Dim strACApplication
    Dim strACUnits
    Dim strDynamicLegend
    Dim objDynamicLegend

    PushTraceLabel "BuildDynamicLegend"
    objMO.Trace 3, "==> BuildDynamicLegend"

    strKSName        = "@@FILE_NAME@@"
    strACApplication = "@@AC_APPLICATION@@"

    strDynamicDescription = BuildDynamicDataDescription(objMO, objResults, strDatastreamName)
    strStaticDescription  = objMO.GetDatastreamProperty(strDatastreamName, "_acDescription")
    strACUnits        = objMO.GetDatastreamProperty(strDatastreamName, "_units")
    strObjectName     = objMO.GetCurrentObjectTypeAsString() & " = " & _
                        objMO.GetCurrentTreeViewObjectLeafName()
                                
    If (objMO.GetProperty("_fullpath")) Then
        strFullPathObjectName = objMO.GetCurrentTreeViewObjectDetail("_instance")
        strFullPathDelimiter  = objMO.GetProperty("_fullpathDelimiter")    
    Else                               
        strFullPathObjectName = ""
        strFullPathDelimiter  = ""
    End If

    strDynamicLegend = ""

    If (CreateMO(objDynamicLegend, "NQACUtil", "NQDynamicLegend")) Then
        objDynamicLegend.Initialize _
            strStaticDescription, _
            strDynamicDescription, _
            strKSName, _
            strACApplication, _
            strObjectName, _
            strACUnits, _
            strFullpathObjectName, _
            strFullpathDelimiter

        strDynamicLegend = objDynamicLegend.AsXML()
    End If

    BuildDynamicLegend = strDynamicLegend

    objMO.Trace 3, "<== BuildDynamicLegend"
    PopTraceLabel
End Function

'##############################################################################
'#
'# BuildDynamicDataDescription
'#
'##############################################################################
Function BuildDynamicDataDescription(ByRef objMO, _
                                     ByRef objResults, _
                                     strDatastreamName)

    Dim arrReplacements(0)
    Dim strTemplate
    Dim objRegEx

    PushTraceLabel "BuildDynamicDataDescription"
    objMO.Trace 4, "==> BuildDynamicDataDescription"

    arrReplacements(0) = objResults.GetDatastreamProperty(strDatastreamName, "_legendInstance")
    strTemplate = objMO.GetDatastreamProperty(strDatastreamName, "_dynamicDataTemplate")

    '#
    '# Create a regular expression
    '#
    Set objRegEx = New RegExp   
    
    objRegEx.Pattern = "%1"
    strTemplate = objRegEx.Replace(strTemplate, arrReplacements(0))

    Set objRegEx = Nothing

    BuildDynamicDataDescription = strTemplate

    objMO.Trace 4, "<== BuildDynamicDataDescription"
    PopTraceLabel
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
    Dim strSpecialEventCode

    PushTraceLabel "HandleThresholdEvents"
    objMO.Trace 2, "==> HandleThresholdEvents"

    If (objResults.GetDatastreamProperty(strDatastreamName, _
                                         "_thresholdCrossed")) Then
        strSpecialEventCode = _
            objResults.GetDatastreamProperty(strDatastreamName, _
                                             "_specialEventCode")

        If (StrComp(strSpecialEventCode, "", vbTextcompare) = 0) Then
            strEventShortMsg = _
                FormatMessage( _
                    objResults.GetDatastreamProperty(strDatastreamName, _
                                                     "_eventShortMsgID"), _
                    objResults.GetDatastreamProperty(strDatastreamName, _
                                                     "_eventMsgArguments"))

            strEventDetailMsg = _
                FormatThresholdDetailsXML(objMO, objResults, strDatastreamName)
        
            WrapperCreateEvent _
                objMO, _
                "@@KBID_PREFIX@@" & "/Event/" & strDatastreamName, _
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
        Else
            objResults.SetDatastreamProperty strDatastreamName, "_eventCode", strSpecialEventCode
            HandleEventOnDatastream objMO, objResults, strDatastreamName
        End If

    End If

    objMO.Trace 2, "<== HandleThresholdEvents"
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

    PushTraceLabel "HandleEventOnCurrentObject"
    objMO.Trace 2, "==> HandleEventOnCurrentObject"

    strEventShortMsg = _
        FormatMessage( _
            objResults.GetProperty("_eventShortMsgID"), _
            objResults.GetProperty("_eventMsgArguments"))

    strEventDetailMsg = BuildEventDetailMessage( _
        objMO, _
        objResults.GetProperty("_eventCode"), _
        objResults.GetProperty("_eventMsgArguments"))
            
    WrapperCreateEvent _
        objMO, _
        objResults.GetProperty("_eventKBID"), _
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

    objMO.Trace 2, "<== HandleEventOnCurrentObject"
    PopTraceLabel
End Sub


'##############################################################################
'#
'# HandleEventOnDatastream
'#
'##############################################################################
Sub HandleEventOnDatastream(ByRef objMO, _
                            ByRef objResults, _
                            strDatastreamName)

    Dim strEventShortMsg
    Dim strEventDetailMsg

    PushTraceLabel "HandleEventOnDatastream"
    objMO.Trace 2, "==> HandleEventOnDatastream"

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
             
    WrapperCreateEvent _
        objMO, _
        objResults.GetDatastreamProperty(strDatastreamName, _
                                         "_eventKBID"), _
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

    objMO.Trace 2, "<== HandleEventOnDatastream"
    PopTraceLevel
End Sub


