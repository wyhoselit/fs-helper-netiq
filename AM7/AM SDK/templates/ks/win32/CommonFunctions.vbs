'##############################################################################
'#
'# CreateMO
'#
'##############################################################################
Function CreateMO(ByRef objMO, strDllName, strClassName)

    Dim strMoVersion

    PushTraceLabel "CreateMO"

    '#
    '# Assume the MO dll is present and can be instantiated
    '#
    CreateMO = true
    
    '#
    '# Attempt to locate the MO dll
    '#
    NQExt.MCVersion strDllName & ".dll", strMoVersion
    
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
        Set objMO = CreateObject(strDllName & "." & strClassName)
        
        '#
        '# Check that MO was instantiated
        '#
        If (Err.Number <> 0) Then
            CreateMO = false
        End If
        
    End If

    PopTraceLabel
End Function


'##############################################################################
'#
'# SetObjectDetails
'#
'##############################################################################
Sub SetObjectDetails(ByRef objMO)

    PushTraceLabel "SetObjectDetails"
    objMO.Trace 1, "==> SetObjectDetails"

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

@@OBJECT_SET_DETAILS@@
    objMO.SetProperty "_objectDetails", objObjDetails

    Set objObjDetails = Nothing

    objMO.Trace 1, "<== SetObjectDetails"
    PopTraceLabel
End Sub


'##############################################################################
'#
'# SetEventProperties
'#
'##############################################################################
Sub SetEventProperties(ByRef objMO)

    PushTraceLabel "SetEventProperties"
    objMO.Trace 1, "==> SetEventProperties"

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
        .Add "_doEvent",          True
        .Add "_eventSeverity",    PRM_SeverityJobFailure
        .Add "_eventShortMsgID",  "MSG_INTERNAL_FAILURE_SHORT"
        .Add "_eventDetailMsgID", "MSG_INTERNAL_FAILURE_DETAIL"
        .Add "_doDatastreams",    False
    End With
    
@@EVENT_SET_DETAILS@@
    objMO.SetProperty "_eventFlags", objEventDetails

    Set objEventDetails = Nothing

    objMO.Trace 1, "<== SetEventProperties"
    PopTraceLabel
End Sub


'##############################################################################
'#
'# SetParameterProperties
'#
'##############################################################################
Sub SetParameterProperties(ByRef objMO)

    PushTraceLabel "SetParameterProperties"
    objMO.Trace 1, "==> SetParameterProperties"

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
    
@@MISC_PARAMS_SET_DETAILS@@
    objMO.SetProperty "_ksParameters", objParamDetails

    Set objParamDetails = Nothing

    objMO.Trace 1, "<== SetParameterProperties"
    PopTraceLabel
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

    PushTraceLabel "SetMessageTemplates"

    Set gobjMessageTemplates = NewDictionaryObject()

    With gobjMessageTemplates
@@MESSAGE_SET_DETAILS@@
    End With

    PopTraceLabel
End Sub


'##############################################################################
'#
'# AreScriptParametersValid
'#
'##############################################################################
Function AreScriptParametersValid(ByRef objMO)

    Dim boolParametersValid
    Dim strInvalidParams

    PushTraceLabel "AreScriptParametersValid"
    objMO.Trace 1, "==> AreScriptParametersValid"
    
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
    '# Add any custom validations here.
    '#
    '# If any setting is invalid,
    '# add it to the end of the strInvalidParams string
    '#

    If (StrComp(strInvalidParams, "", vbTextcompare) <> 0) Then
        boolParametersValid = False
        
        '#
        '# Call function to abort script
        '# 
        HandleInvalidScriptParams objMO, strInvalidParams
             
    End If

    AreScriptParametersValid = boolParametersValid

    objMO.Trace 1, "<== AreScriptParametersValid"
    PopTraceLabel
End Function


'##############################################################################
'#
'# HandleInvalidScriptParams
'#
'##############################################################################
Sub HandleInvalidScriptParams(ByRef objMO, strInvalidParams)

    Dim arrFormatMsgArgs(0)
    Dim strDetailXML
    Dim strExplanation

    arrFormatMsgArgs(0) = strInvalidParams
    strExplanation = FormatMessageXML("MSG_INVALID_KS_PARMS_DETAIL", arrFormatMsgArgs)

    strDetailXML = "<?xml version='1.0'?>" & _
                   "<APPMANAGER>"    & _
                     "<EVENTDETAIL>" & _
                       "<TABLE NAME=""Invalid Parameter Value(s)"" TRANSPOSED=""1"" UUID=""{E5E3FA36-07F2-4c3b-8A19-20C790D1EA08}"">" & _
                         "<RDEF>" & _
                           "<R1 NAME=""Details"" TYPE=""String""/>" & _
                         "</RDEF>" & _
                         "<C>" & _
                           "<R1>" & _
                             strExplanation & _
                           "</R1>" & _
                         "</C>" & _
                       "</TABLE>" & _
                     "</EVENTDETAIL>" & _
                   "</APPMANAGER>" 

    WrapperAbortScript objMO, "@@KBID_PREFIX@@/Event/InvalidParams", _
                       gstrCurrentObjectName, strDetailXML, PRM_SeverityJobFailure, 1    

End Sub


'##############################################################################
'#
'# HandleRunTimeError
'#
'##############################################################################
Sub HandleRunTimeError(ByRef objMO)

    Dim arrFormatMsgArgs(0)
    Dim strDescription
    Dim strDetailMessage
    Dim strDetailMessageXML
    
    strDescription = Err.Description 

    If (StrComp(strDescription, "<MO detected error>", vbTextcompare) = 0) Then
        strDetailMessageXML = objMO.GetLastException()
    Else
        strDescription = "Error number: "       & CStr(Err.Number) & vbLf & _
                         "Error source: "       & Err.Source       & vbLf & _
                         "Error help context: " & Err.HelpContext  & vbLf & _
                         "Error help file: "    & Err.HelpFile     & vbLf & _
                         "Error description: "  & Err.Description  & vbLf & vbLf & _
                         GetTraceLabels()

        arrFormatMsgArgs(0) = strDescription
        Err.Clear

        strDetailMessage = FormatMessage("MSG_INTERNAL_FAILURE_DETAIL", arrFormatMsgArgs)
        strDetailMessageXML = FormatErrorDetailsXML(strDetailMessage)
    End If
                   
    CreateEvent _
        "AppManager///Event/InternalFailure", _
        PRM_SeverityJobFailure, _ 
        FormatMessage("MSG_INTERNAL_FAILURE_SHORT", arrFormatMsgArgs), _ 
        AKPID, _ 
        gstrCurrentObjectName, _ 
        0.0, _
        strDetailMessageXML, _
        "", _ 
        0, _ 
        False, _
        False

End Sub


'##############################################################################
'#
'# FormatErrorDetailsXML
'#
'##############################################################################
Function FormatErrorDetailsXML(strErrorMessage)

    Dim objXmlBuilder
    Dim strDetailsXML
    Dim strSafeErrorMessage

    Set objXmlBuilder = CreateObject("SDKVehicle.NQXmlDetailBuilder")

    objXmlBuilder.Initialize gintNQ_EVENT_DETAIL, False

    objXmlBuilder.StartNewTable _
        "Job Error Report", _
        gintNQ_INTERNAL_FAILURE_GUID, _
        gintNQ_TABLE_TYPE_COLUMN_BASED, _
        "Internal failure occurred", ""
        
    objXmlBuilder.AddRowDefinition "Error Message", _
        gintNQ_CELL_TYPE_STRING, 64, NULL, NULL, 0, 4

    strSafeErrorMessage = Replace(strErrorMessage, vbLf, "<BR>")
    
    objXmlBuilder.StartColumn
    objXmlBuilder.AddCell strSafeErrorMessage
    objXmlBuilder.FinishColumn
    objXmlBuilder.FinishTable

    strDetailsXML = objXmlBuilder.AsXml() 

    Set objXmlBuilder = Nothing

    FormatErrorDetailsXML = strDetailsXML

End Function 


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
'# FormatMessageXML
'#
'##############################################################################
Function FormatMessageXML(ByRef strTemplateId, _
                          ByRef arrReplacements())

    Dim strMessage

    strMessage = FormatMessage(strTemplateId, arrReplacements)

    '#
    '# Escape XML sensitive characters
    '#
    strMessage = Replace(strMessage, vbLf, "<BR>")
    strMessage = Replace(strMessage, "&", "&amp;")
    strMessage = Replace(strMessage, "<", "&lt;")
    strMessage = Replace(strMessage, ">", "&gt;")
    strMessage = Replace(strMessage, "'", "&apos;")
    strMessage = Replace(strMessage, """", "&quot;")

    FormatMessageXML = strMessage
    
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
'# PushTraceLabel
'#
'##############################################################################
Sub PushTraceLabel(strTraceLabel)
    gintIndex = gintIndex + 1
    If (gintIndex >= UBound(garrTraceLabels)) Then
        Redim Preserve garrTraceLabels(UBound(garrTraceLabels) + 10)
    End If
    
    garrTraceLabels(gintIndex) = strTraceLabel
End Sub

'##############################################################################
'#
'# PopTraceLabel
'#
'##############################################################################
Sub PopTraceLabel()
    gintIndex = gintIndex - 1    
End Sub

'##############################################################################
'#
'# GetTraceLabels
'#
'##############################################################################
Function GetTraceLabels()
    Dim i
    Dim strTraceLabels
    
    strTraceLabels = "Trace label stack:" & vbLf
    
    For i = gintIndex To 0 Step -1
        strTraceLabels = strTraceLabels & "  " & CStr(i) & ": " & garrTraceLabels(i) & vbLf
    Next
    
    GetTraceLabels = strTraceLabels
    
End Function

'##############################################################################
'#
'# CreateEvent
'#
'##############################################################################
Sub CreateEvent(strKBID, longSeverity, strShortMessage, strAction, strTreeViewObject, _
                dblValue, strDetailMessage, strEventSource, longEventID, longAreDetailsInFile, longDeleteDetailsFile)

    Dim strMoVersion

    NQExt.MCVersion "netiqmc.dll", strMoVersion

    If (CInt(strMoVersion) > 5) Then
        NQExt.CreateEventEx strKBID, "", longSeverity, strShortMessage, _
                            strAction, strTreeViewObject, dblValue, strDetailMessage, _
                            strEventSource, longEventID, longAreDetailsInFile, longDeleteDetailsFile
    Else
        NQExt.CreateEvent   longSeverity, strShortMessage, _
                            strAction, strTreeViewObject, dblValue, strDetailMessage, _
                            strEventSource, longEventID, longAreDetailsInFile, longDeleteDetailsFile
    End If

End Sub

'##############################################################################
'#
'# WrapperCreateEvent
'#
'##############################################################################
Sub WrapperCreateEvent(ByRef objMO, strKBID, longSeverity, strShortMessage, strAction, strTreeViewObject, _
                       dblValue, strDetailMessage, strEventSource, longEventID, longAreDetailsInFile, longDeleteDetailsFile)

    Dim strSdkVersionForMO
    Dim objNqwrap

    strSdkVersionForMO = objMO.GetProperty("_amsdkVersionForMO")
    Set objNqwrap = objMO.GetNQExtWrapper()

    If (StrComp(strSdkVersionForMO, "", vbTextcompare) <> 0) Then
        objNqwrap.CreateEventEx strKBID, "", longSeverity, strShortMessage, _
                                strAction, strTreeViewObject, dblValue, strDetailMessage, _
                                strEventSource, longEventID, longAreDetailsInFile, longDeleteDetailsFile
    Else
        objNqwrap.CreateEvent   longSeverity, strShortMessage, _
                                strAction, strTreeViewObject, dblValue, strDetailMessage, _
                                strEventSource, longEventID, longAreDetailsInFile, longDeleteDetailsFile
    End If

    Set objNqwrap = Nothing

End Sub

'##############################################################################
'#
'# AbortScript
'#
'##############################################################################
Sub AbortScript(strKBID, strTreeViewObject, strAbortMessage, longSeverity, longRaiseError)

    Dim strMoVersion

    NQExt.MCVersion "netiqmc.dll", strMoVersion

    If (CInt(strMoVersion) > 5) Then
        NQExt.AbortScriptEx strKBID, "", strTreeViewObject, strAbortMessage, longSeverity, longRaiseError
    Else
        NQExt.AbortScript   strTreeViewObject, strAbortMessage, longSeverity, longRaiseError
    End If

End Sub

'##############################################################################
'#
'# WrapperAbortScript
'#
'##############################################################################
Sub WrapperAbortScript(ByRef objMO, strKBID, strTreeViewObject, strAbortMessage, longSeverity, longRaiseError)

    Dim strSdkVersionForMO
    Dim objNqwrap

    strSdkVersionForMO = objMO.GetProperty("_amsdkVersionForMO")
    Set objNqwrap = objMO.GetNQExtWrapper()

    If (StrComp(strSdkVersionForMO, "", vbTextcompare) <> 0) Then
        objNqwrap.AbortScriptEx strKBID, "", strTreeViewObject, strAbortMessage, longSeverity, longRaiseError
    Else
        objNqwrap.AbortScript   strTreeViewObject, strAbortMessage, longSeverity, longRaiseError
    End If

End Sub
