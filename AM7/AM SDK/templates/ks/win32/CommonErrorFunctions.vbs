'##############################################################################
'#
'# HandleCreateMOError
'#
'##############################################################################
Sub HandleCreateMOError(longSeverity)

    Dim arrFormatMsgArgs(0)
    Dim strDetailXML
    Dim strTitle
    Dim strHeaderLabel
    Dim strCellValue

    arrFormatMsgArgs(0) = gstrApplicationName

    strTitle = FormatMessageXML("MSG_NOT_INSTALLED_TITLE", arrFormatMsgArgs)
    strHeaderLabel = FormatMessageXML("MSG_NOT_INSTALLED_HEADER", arrFormatMsgArgs)
    strCellValue = FormatMessageXML("MSG_NOT_INSTALLED_CELL", arrFormatMsgArgs)

    strDetailXML = "<?xml version='1.0'?>" & _
                   "<APPMANAGER>"    & _
                     "<EVENTDETAIL>" & _
                       "<TABLE NAME=""" & strTitle & """ TRANSPOSED=""1"" UUID=""{E5E3FA36-07F2-4c3b-8A19-20C790D1EA08}"">" & _
                         "<RDEF>" & _
                           "<R1 NAME=""" & strHeaderLabel & """ TYPE=""String""/>" & _
                         "</RDEF>" & _
                         "<C>" & _
                           "<R1>" & _
                             strCellValue & _
                           "</R1>" & _
                         "</C>" & _
                       "</TABLE>" & _
                     "</EVENTDETAIL>" & _
                   "</APPMANAGER>" 

    CreateEvent _
        "AppManager/@@MODULE_NAME@@//Event/NotInstalled", _
        longSeverity, _ 
        FormatMessage("MSG_NOT_INSTALLED2", arrFormatMsgArgs), _ 
        AKPID, _ 
        gstrCurrentObjectName, _ 
        0.0, _
        strDetailXML, _
        "", _ 
        0, _ 
        False, _
        False

End Sub


