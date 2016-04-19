'##############################################################################
'#
'# BuildEventDetailMessage
'#
'##############################################################################

Function BuildEventDetailMessage(ByRef objMO, _
                                 strEventCode, _
                                 ByRef arrEventMsgArgs())

    Dim intTableNumber
    Dim intDetailNumber
    Dim strTitleID
    Dim strDescriptionID
    Dim strHeaderID
    Dim strCellID
    Dim strTitle
    Dim strDescription
    Dim strGuid
    Dim strHeaderLabel
    Dim strCellValue
    Dim strDetailXML
    Dim strDefType
    Dim strDefElement
    Dim strGroupFlag
    Dim intColumnBased
    Dim boolAnyDetailsAdded

    PushTraceLabel "BuildEventDetailMessage"
    objMO.Trace 2, "==> BuildEventDetailMessage"

    boolAnyDetailsAdded = False

    strDetailXML = _
        "<?xml version='1.0'?>" & _
          "<APPMANAGER>"    & _
            "<EVENTDETAIL>"

    intTableNumber = 1
    strTitleID = objMO.GetEventFlagsProperty(strEventCode, "_table" & CStr(intTableNumber) & "_title")

    While (StrComp(strTitleID, "", vbTextcompare) <> 0)
        boolAnyDetailsAdded = True
        strDescriptionID = objMO.GetEventFlagsProperty(strEventCode, "_table" & CStr(intTableNumber) & "_description")

        strTitle = FormatMessageXML(strTitleID, arrEventMsgArgs)
        strDescription = FormatMessageXML(strDescriptionID, arrEventMsgArgs)
        strGuid = objMO.GetEventFlagsProperty(strEventCode, "_table" & CStr(intTableNumber) & "_guid")

        strDefType     = "RDEF"
        strDefElement  = "R"
        strGroupFlag   = "C"
        intColumnBased = 1

        If (objMO.GetEventFlagsProperty(strEventCode, "_table" & CStr(intTableNumber) & "_columnBased") = False) Then
            strDefType     = "CDEF"
            strDefElement  = "C"
            strGroupFlag   = "R"
            intColumnBased = 0
        End If

        strDetailXML = strDetailXML & _
            "<TABLE NAME=""" & strTitle & """ DESCRIPTION=""" & strDescription & """ TRANSPOSED=""" & CStr(intColumnBased) & """ UUID=""" & strGuid & """>" & _
              "<" & strDefType & ">"

        intDetailNumber = 1
        strHeaderID = objMO.GetEventFlagsProperty(strEventCode, "_table" & CStr(intTableNumber) & "_detail" & CStr(intDetailNumber) & "_headerID")

        While (StrComp(strHeaderID, "", vbTextCompare) <> 0)
            strHeaderLabel = FormatMessageXML(strHeaderID, arrEventMsgArgs)
            strDetailXML = strDetailXML & _
                "<" & strDefElement & CStr(intDetailNumber) & " NAME=""" & strHeaderLabel & """ TYPE=""String""/>"

            intDetailNumber = intDetailNumber + 1
            strHeaderID = objMO.GetEventFlagsProperty(strEventCode, "_table" & CStr(intTableNumber) & "_detail" & CStr(intDetailNumber) & "_headerID")
        Wend

        strDetailXML = strDetailXML & _
                       "</" & strDefType & ">" & _
                       "<" & strGroupFlag & ">"

        intDetailNumber = 1
        strCellID = objMO.GetEventFlagsProperty(strEventCode, "_table" & CStr(intTableNumber) & "_detail" & CStr(intDetailNumber) & "_cellID")

        While (StrComp(strCellID, "", vbTextCompare) <> 0)
            strCellValue = FormatMessageXML(strCellID, arrEventMsgArgs)

            strDetailXML = strDetailXML & _
                "<" & strDefElement & CStr(intDetailNumber) & ">" & strCellValue & "</R" & CStr(intDetailNumber) & ">"

            intDetailNumber = intDetailNumber + 1
            strCellID = objMO.GetEventFlagsProperty(strEventCode, "_table" & CStr(intTableNumber) & "_detail" & CStr(intDetailNumber) & "_cellID")
        Wend

        strDetailXML = strDetailXML & _
            "</" & strGroupFlag & ">" & _
            "</TABLE>"

        intTableNumber = intTableNumber + 1
        strTitleID = objMO.GetEventFlagsProperty(strEventCode, "_table" & CStr(intTableNumber) & "_title")
    Wend

    strDetailXML = strDetailXML & _
        "</EVENTDETAIL>" & _
        "</APPMANAGER>" 

    If (boolAnyDetailsAdded <> True) Then
        strDetailXML = ""
    End If

    BuildEventDetailMessage = strDetailXML

    objMO.Trace 2, "<== BuildEventDetailMessage"
    PopTraceLabel
End Function
