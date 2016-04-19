<PROLOGUE>
<![CDATA[
	(c) 2002 NetIQ Corporation.  All rights reserved.
]]>
</PROLOGUE>


<KSID>
  <Type>Action</Type>
  <Name>Action_WriteToFile</Name>
  <Desc>Writes a custom message or the event information into a specified file.</Desc>
  <Version>
    <AppManID>4.5.78.0.8</AppManID>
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
  <Desc>Writes a message to the specified file. You can specify a custom message or leave the field blank to write the default message which contains the event information. You can also prepend your custom message to the default message. You can also specify whether you wish to append the message to the specified file or create a new file. If the specified file does not exist, then a new file will be created.</Desc>
  <Param name="Filename">
    <Desc>Name of the file to write to.</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>256</Size>
    <ReqInput>1</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="Message">
    <Desc>Message to write to the file. Leave blank for default message.</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>256</Size>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="Append">
    <Desc>Append to file? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PrependMsg">
    <Desc>Prepend custom message to default message? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>n</Value>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
</Parameter>

<ActionDef></ActionDef>

<ScriptDef>
  <Script language="VBScript">
<![CDATA[
Const MIN_MC_VERSION = "4.5"

Dim strAgtVersion ' The NetIQmc agent version

' Converts the detail message from XML into normal text if needed
Function PreProcessForXML (strXMLMsg)
	Dim strProcessedMsg
	Dim lngRetCode

	NQEXT.GetVersion "netiqmc.exe", strAgtVersion

	' Conversion of XML text to normal text is only supported in AppManager agent version
	' 5.0 and higher
	If (strAgtVersion >= MIN_MC_VERSION) Then
	    lngRetCode = NQEXT.EventXMLToPlainText(strXMLMsg, strProcessedMsg)
	    Select Case lngRetCode
		Case 0
			PreProcessForXML = strProcessedMsg

		Case -1 'Malformed XML Doc
	 		MSActions 2, "EventXMLToPlainText Failed.", "AKP_COMPLETE", "", _
	 			"The XML is a malformed XML document" 
			PreProcessForXML = strXMLMsg
			
		Case -2 'Not event XML Doc
			PreProcessForXML = strXMLMsg

		Case -3 ' Miscellaneous
	 		MSActions 2, "EventXMLToPlainText Failed.", "AKP_COMPLETE", "", _
	 			"XML Translation failed with unknown reason" 
			PreProcessForXML = strXMLMsg

		Case Else
			PreProcessForXML = strXMLMsg
	    End Select
	Else
	    PreProcessForXML = strXMLMsg
	End If
End Function



Sub Main
	Dim objFso, objFile
	Dim lngIoMode
	
	Const ForReading = 1
	Const ForWriting = 2
	Const ForAppending = 8

	' Check to see if we would like to append to the file or overwrite it
	If Append = "y" Then
		lngIoMode = ForAppending
	Else
		lngIoMode = ForWriting
	End If

	If Filename = "" Then
		NQEXT.CreateEvent 2, "No file name was specified to write to.", _
			"AKP_COMPLETE", "", 0, "", "", 0, 0
		Exit Sub
	End If		

	On Error Resume Next
	Set objFso = CreateObject("Scripting.FileSystemObject")
	If Err.Number <> 0 Then
		NQEXT.CreateEvent 2, "Failed to create file system object: " & Err.Description, _
			"AKP_COMPLETE", "", 0, "", "", 0, 0
		Exit Sub
	End If

	' Open the text file or create it if necessary
	Set objFile = objFso.OpenTextFile(Filename, lngIoMode, True)
	If Err.Number <> 0 Then
		NQEXT.CreateEvent 2, "Failed to create file: " & Filename & " Error: " & Err.Description, _
			"AKP_COMPLETE", "", 0, "", "", 0, 0
		Exit Sub
	End If
	On Error Goto 0

	If Message = "" Or PrependMsg = "y" Then
		' No message was supplied so use the default message
		objFile.WriteLine(Message)
		objFile.WriteLine("JobID = " + JobID)
		objFile.WriteLine("KSName = " + KPName)
		objFile.WriteLine("KSName = " + KPName)
		objFile.WriteLine("Object Name = <" + ObjList + ">")
		objFile.WriteLine("EventMsg = " + EventMsg)
		objFile.WriteLine("LongMsg = " + PreProcessForXML (AgentMsg))
	Else
		' Use the messaged that was supplied
		objFile.WriteLine(Message)
	End If

	objFile.Close

	NQEXT.CreateEvent 2, "", "AKP_COMPLETE", "", 0, "", "", 0, 0
End Sub




]]>
</Script>
</ScriptDef>

