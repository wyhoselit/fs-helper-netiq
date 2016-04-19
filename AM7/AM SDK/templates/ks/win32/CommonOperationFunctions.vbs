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
'# HandleEventOnCurrentObject
'#
'##############################################################################
Sub HandleEventOnCurrentObject(ByRef objMO, ByRef objResults)

    Dim strEventShortMsg
    Dim strEventDetailMsg
    Dim objNqwrap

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

End Sub


