<PROLOGUE>
<![CDATA[
	(c) 2002 NetIQ Corporation.  All rights reserved.
]]>
</PROLOGUE>


<KSID>
  <Type>Action</Type>
  <Name>Action_Messenger</Name>
  <Desc>Use the Windows Messenger service to send a message with AppManager event information to a list of computers.</Desc>
  <Version>
    <AppManID>4.3.20.10.6</AppManID>
    <KSVerID>1.0</KSVerID>
  </Version>
  <NeedPWD>0</NeedPWD>
  <AdminOnly>0</AdminOnly>
  <UnixOnly>0</UnixOnly>
  <DataSrcID>0</DataSrcID>
  <Platform>-1</Platform>
</KSID>

<ObjType v3style="1" fullpath="0" dropfolderlist="0">
  <Type name="NT_MachineFolder"></Type>
</ObjType>

<Schedule>
  <Default type="runonce" runmode="sched"></Default>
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
  <Desc>Use the Windows Messenger service to send a message with AppManager event information to a list of computers. You can specify a custom message, or leave the field blank to send the default message.</Desc>
  <Param name="Recipient">
    <Desc>List of computers to receive message</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>200</Size>
    <ReqInput>1</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="Message">
    <Desc>Custom message</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>200</Size>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PrependMsg">
    <Desc>Append default message to custom message? (y/n)</Desc>
    <Delim></Delim>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Unit></Unit>
    <Value>n</Value>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
</Parameter>

<ActionDef></ActionDef>

<ScriptDef>
  <Script language="BasicScript">
<![CDATA[Const QUO = chr$(34)    ' a double quote
Const NL = chr$(10)	 	' newline
Const MAX_RETRY = 5		' maximum number of times to retry sending the message

Declare Function NetMessageBufferSend Lib "netapi32.dll" _
    (ByVal pszServer As String, ByVal pszRecipient As String, ByVal pszSender As String, _
     ByVal pbBuffer As String, ByVal cbBuffer As Long) _
As Long

Const V3GSP1 = "3.0.370.0"
Const MIN_MC_VERSION = "4.5"

Dim sAgtVersion$ ' The NetIQmc agent version

Function PreProcessForXML (sXMLMsg As String) As String
	Dim sProcessedMsg As String
	Dim lRetCode As Long

	If (sAgtVersion >= MIN_MC_VERSION) Then
	    lRetCode = EventXMLToPlainText(sXMLMsg, sProcessedMsg)
	    Select Case lRetCode
		Case 0
			PreProcessForXML = sProcessedMsg

		Case -1 'Malformed XML Doc
	 		MSActions 2, "EventXMLToPlainText Failed.", "AKP_COMPLETE", "", _
	 			"The XML is a malformed XML document" 
			PreProcessForXML = sXMLMsg
			
		Case -2 'Not event XML Doc
			PreProcessForXML = sXMLMsg

		Case -3 ' Miscellaneous
	 		MSActions 2, "EventXMLToPlainText Failed.", "AKP_COMPLETE", "", _
	 			"XML Translation failed with unknown reason" 
			PreProcessForXML = sXMLMsg

		Case Else
			PreProcessForXML = sXMLMsg
	    End Select
	Else
	    PreProcessForXML = sXMLMsg
	End If
End Function


Sub Main()
	Const vbUnicode = 64

 	Dim lResult As Long
	Dim lMsgLen As Long
	Dim	lRetry As Long
	Dim sTargetName As String
	Dim sMessage As String
	Dim sHostname As String
	Dim sErrMsg As String
	Dim bError As Boolean

	'Get MC version
	sAgtVersion = ""
	MCVersion "netiqmc.exe", sAgtVersion

	sErrMsg = "Obj/Err: "
	bError = False

	If Message = "" Or PrependMsg = "y" Then
		' Prepend the custom message to the default message
		sMessage = Message + NL + _
			"JobID = " + JobID + NL + _
			"KSName = " + KPName + NL + _
			"MC MachineName = " + MachineName + NL + _
			"Object Name = <" + ObjList + "> " + NL + _
			"EventMsg = " + EventMsg + NL + _
			"LongMsg = " + PreProcessForXML (AgentMsg) + NL
	Else
		' Use the messaged that was supplied
	 	sMessage = Message
	End If

	For I = 1 To ItemCount(Recipient, ",")
		sTargetName = Item$(Recipient, I,, ",")
		lMsgLen = Len(sMessage)
		lRetry = 0
		'Truncate message if too long
		If lMsgLen > 1024 Then 
			lMsgLen  = 1024
			sMessage = Mid(sMessage, 1, lMsgLen) & "..."
		End If

		sHostname = GetMachName 
resend:
		If sAgtVersion < V3GSP1 Then
 			lResult = NetMessageBufferSend (StrConv("",vbUnicode), _
   						StrConv(sTargetName,vbUnicode), _
   						StrConv(sHostname,vbUnicode),_
   						StrConv(sMessage,vbUnicode), _ 
   						Len(StrConv(sMessage,vbUnicode)))
		Else
			lResult = MCNetMessageBufferSend ("", _
   						sTargetName, _
   						sHostname,_
   						sMessage)
		End If

		If lResult <> 0 Then
			lRetry = lRetry + 1
			If (lRetry < MAX_RETRY) Then
				MCSleep 100
				GoTo resend
			End If

			If (bError = True) Then
				sErrMsg = sErrMsg & ","
			Else
				bError = True
			End If
			sErrMsg = sErrMsg & sTargetName & "/" & CStr(lResult)
		End If
	Next I

	If bError=True Then
		MSActions 2, sErrMsg, "AKP_COMPLETE", "", ""
		MSActions 2, "Action_Messenger failed", "AKP_NULL", "", sErrMsg
	Else
		MSActions 2, "", "AKP_COMPLETE", "", ""
	End If
	Exit Sub

End Sub




]]>
</Script>
</ScriptDef>

