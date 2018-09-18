<PROLOGUE>
<![CDATA[

]]>
</PROLOGUE>


<KSID>
  <Type>Regular</Type>
  <Name>FS_NT_PortHealth_SrvGroup-A</Name>
  <Desc>Checks whether system ports are working properly.</Desc>
  <Version>
    <AppManID>9.18.0918.013</AppManID>
    <KSVerID>1.1</KSVerID>
  </Version>
  <NeedPWD>0</NeedPWD>
  <AdminOnly>0</AdminOnly>
  <UnixOnly>0</UnixOnly>
  <DataSrcID>0</DataSrcID>
  <Platform>-1</Platform>
  <OptionExplicit>1</OptionExplicit>
  <OriginKSName>NT_PortHealth</OriginKSName>
</KSID>

<ObjType fullpath="0" dropfolderlist="0" styleversion="3">
  <Type name="NT_MachineFolder"></Type>
</ObjType>

<Schedule>
  <Default type="interval" runmode="sched">
    <Interval>
      <Hour>0</Hour>
      <Minute>0</Minute>
      <Second>600</Second>
    </Interval>
  </Default>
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
  <Desc>Monitors whether system ports are operating properly. Raises an event if a specified port is not operating properly. For TCP, a connection attempt to the remote host and port specified is made.  For UDP, a datagram is sent to the remote host and port specified.</Desc>
  <Param name="FOLDER_EVENT">
    <Desc>Event Notification</Desc>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_FAILURE_SEVERITY">
    <Desc>Event severity when job fails</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>5</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FOLDER_EVENT</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_EVENT_PORT_AVAIL">
    <Desc>Raise event if port appears unavailable?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FOLDER_EVENT</Parent>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_PORT_SEVERITY">
    <Desc>Event severity when port appears unavailable</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>5</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>PRM_EVENT_PORT_AVAIL</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_EVENT_USE_TARGET">
    <Desc>Use monitored address as event source?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>PRM_EVENT_PORT_AVAIL</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="FDR_Monitoring">
    <Desc>Monitoring</Desc>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="AddressList">
    <Desc>Network addresses to monitor (comma separated)</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>1000</Size>
    <Value>vm89n012:9998,vm89n013:9998</Value>
    <ReqInput>1</ReqInput>
    <Parent>FDR_Monitoring</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="Protocol">
    <Desc>Network Protocol</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>10</Size>
    <Value>TCP</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_COMBOBOX("TCP","UDP")</I_Type>
    <Parent>FDR_Monitoring</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="FOLDER_DATA">
    <Desc>Data Collection</Desc>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_DATA">
    <Desc>Collect data for port health?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FOLDER_DATA</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="AKPID">
    <Desc>Action Taken</Desc>
    <Value>AKP_NULL</Value>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="cintTraceLevel">
    <Desc>Tracing Level: Set to 1 for global ks tracing to the mctrace.log, 2 for Event and mctrace.log</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>2</Max>
    <Value>1</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FDR_Monitoring</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
</Parameter>

<ActionDef></ActionDef>

<AdvanceConfig>
  <EventOp>
    <OccurCnt nCount="1" nInterval="1">0</OccurCnt>
  </EventOp>
  <DataOp>
    <CollectIter>1</CollectIter>
    <CollectUponEvt pauseonevtstop="0">0</CollectUponEvt>
    <CollectDetail>1</CollectDetail>
    <NoArchiveDetail>0</NoArchiveDetail>
    <ReportArchive>0</ReportArchive>
  </DataOp>
</AdvanceConfig>

<ScriptDef>
  <Script language="VBScript">
<![CDATA[
'### Please do not remove the following comments.
'### Version string added by setQMLVersion.exe during build process.
'### Copyright (c) 2017 NetIQ Corporation. All rights reserved.
'### VERSION: 8.1.139.0


'Globals
Const cstrAMWindows = "AMWindowsOS.WindowsOS"
Const cstrAMWinUDPPortHealth = "8.1.81.0"
'Const cintTraceLevel = 0         ' Set to 1 for global ks tracing to the mctrace.log


Const cLngTCPTest = 0
Const cLngUDPTest = 1

Private gobjNT
Private gobjNTNetwork
Private glngJobIteration
Private glngJobID
Private gstrAgentResourceName
Private gstrAgentMachineName

Private gobjAMWindows
Private verAMWindows
Private gbUseDotNetMO


' Turn on QTrace debugging on KS level

' Turn on QTrace debugging on KS level
Sub NQTrace(strMessage)
	Dim  gstrResourceName
      gstrResourceName = "NT_MachineFolder = " & NT_MachineFolder
      
  If cintTraceLevel > 0 Then
              NQExt.QTrace "FS_NT_PortHealth - " & strMessage 
     If cintTraceLevel > 1 Then 
		eventMsgShort = "FSRD: "& strMessage
		NQExt.CreateEvent 40, eventMsgShort, AKPID, gstrResourceName, 0.0, eventMsgShort, "", 0, 0
	 End If
	
  End If
End Sub


' CompVal: this function does a string compare and is used to compare
' two version strings, indicating which one is greater
Function CompVal(Str1, Str2)
  Dim item1
  Dim item2
  Dim nCount1
  Dim nCount2
  Dim i

  nCount1 = NQExt.ItemCount(Str1, ".")
  nCount2 = NQExt.ItemCount(Str2, ".")

  CompVal = 0
  i = 1
  While (i <= nCount1 Or i <= nCount2)
      If (i > nCount1) Then
          item1 = "0"
      Else
          item1 = NQExt.Item(Str1, i, ".")
      End If

      If (i > nCount2) Then
          item2 = "0"
      Else
          item2 = NQExt.Item(Str2, i, ".")
      End If
      If CLng(item1) > Clng(item2) Then
          CompVal = 1
          Exit Function
      Elseif CLng(item1) < CLng(item2) Then
          CompVal = 2
          Exit Function
      End If
      i = i + 1
  Wend

End Function

class PortResult
	Public Result
	Public Message
	Public strNetworkAddress
	Public Port
End class

Function CheckPort(AddrAndPort)
'https://stackoverflow.com/questions/3403581/qtp-how-can-i-return-multiple-values-from-a-function
	Dim result, thisResult
	Set result = new PortResult
	
	If InStr(AddrAndPort, "&") > 1 Then
		NQTrace "CheckPort: Group Check AddrAndPort=" & AddrAndPort
		Dim errMsg, x
		For Each x In Split(AddrAndPort, "&")
			NQTrace "CheckPort: Group Check x=" & x
			If Len(x) > 0 Then
				Set thisResult = CheckPort(x)
				If thisResult.Result = 100 Then
					Set CheckPort = thisResult
					Exit Function
				End If
				errMsg = errMsg & thisResult.Message & vbCrlf
			End If
		Next
		thisResult.Message = errMsg
		Set CheckPort = thisResult
		Exit Function
	End If
	Dim lngFlags
	Dim strEventMsg,strDetailMsg
	
      ' Set protocol
      If Protocol = "TCP" Then
              ' TCP
              lngFlags = 1
      ELse
              ' UDP
              lngFlags = 2
      End If
	
	NQTrace "CheckPort: AddrAndPort=" & AddrAndPort

	  If InStr(AddrAndPort, ":" ) < 1 Then
	          strEventMsg = "Invalid network address to monitor was specified."
	          strDetailMsg = "Invalid network address specified: " & CStr(AddrAndPort) & "."
	          strDetailMsg = strDetailMsg & vbCrLf & vbCrLf & "The format to use is <host>:<port>."
			NQTrace "CheckPort: Invalid Address AddrAndPort=" & AddrAndPort
			
	          NQExt.CreateEvent PRM_FAILURE_SEVERITY, strEventMsg, AKPID, gstrAgentResourceName, 0, strDetailMsg, "", 0, 0
			result.Result = 0
			result.Message = strDetailMsg
			result.strNetworkAddress = AddrAndPort
	          
	      Set CheckPort = result
	  Else
	  	Dim thisCheck: thisCheck = Split(AddrAndPort, ":")
	  	Dim strNetworkAddress : strNetworkAddress =  Trim(thisCheck(0))
	  	result.strNetworkAddress = strNetworkAddress
	  	
	  	Dim lngPort : lngPort = CLng(thisCheck(1))
 		Dim strDetailResult, PortAvailability
 		
 		NQTrace "CheckPort: strNetworkAddress="& strNetworkAddress
 		NQTrace "CheckPort: lngPort=" & lngPort
 		            	
'                          strPort = Right(AddrAndPort, Len(AddrAndPort) - lngColonPos)
'                          lngPort = CLng(strPort)

          ' Call desired MO method
          If gbUseDotNetMO = True Then
                  NQTrace "CheckPort: Calling AMWindows.PortHealth() with network address = " & CStr(strNetworkAddress) & " and Port = " & CStr(lngPort)
                  PortAvailability = gobjAMWindows.PortHealth(lngFlags, strNetworkAddress, lngPort, strDetailResult)
                  NQTrace "CheckPort: PortAvailability returned by AMWindowsOS.PortHealth() = " & CStr(PortAvailability)
                  
          Else
                  NQTrace "CheckPort: Calling Network.PortHealth() with network address = " & CStr(strNetworkAddress) & " and Port = " & CStr(lngPort)
                  strDetailResult = gobjNTNetwork.PortHealth(strNetworkAddress, lngPort, PortAvailability)
                  NQTrace "CheckPort: PortAvailability returned by Network.PortHealth() = " & CStr(PortAvailability)
                  PortAvailability =  CLng(PortAvailability)

				  NQTrace "CheckPort: Detail result returned by PortHealth() MO function = " & Chr(34) & CStr(strDetailResult) & Chr(34)

                  ' Old MO will return 1 for problems that occurred
                  If PortAvailability = 1 Then
                          ' Some error occurred - connection to port unsuccessful or another networking issue
                          PortAvailability = 0
                  End If
                 
          End If
				NQTrace "CheckPort: Detail result returned by PortHealth() MO function = " & Chr(34) & CStr(strDetailResult) & Chr(34)

		          result.Result =  CLng(PortAvailability)
                  result.Message = strNetworkAddress &":" & CStr(lngPort) & vbCrlf _
                  					& "--------------------------------" & vbCrlf _ 
                  					& strDetailResult & vbCrlf _
                  					& "================================" & vbCrlf
	


		Set CheckPort = result
	End If
	
End Function

Sub Main()
      Dim AddrAndPort
      'Dim strNetworkAddress
      'Dim lngPort
      'Dim PortAvailability
      Dim strDetailResult
      Dim strEventMsg
      Dim strDetailMsg
      'Dim strPort
      Dim lngColonPos
      Dim I
      Dim strResourceName
      Dim lngFlags

      glngJobIteration = NQExt.IterationCount()
      glngJobID = NQExt.GetJobID()
      gstrAgentMachineName = NQExt.GetMachName()
      lngFlags = 0

      NQTrace "Main: Enter for iteration " & CStr(glngJobIteration) & " for job ID = " & CStr(glngJobID)

      gstrAgentResourceName = "NT_MachineFolder = " & NT_MachineFolder
      NQTrace "Main: Agent resource name = " & gstrAgentResourceName & ", MachName = " & gstrAgentMachineName

      ' Use for events and datastreams - change if user wants target machine to have event raised against (ENG290400)
      strResourceName = gstrAgentResourceName

      On Error Resume Next
      If glngJobIteration = 1 Then

              ' Load WinOS .NET managed object
              NQTrace "Main: Attempting to load AMWindowsOS.dll COM interface"
              gbUseDotNetMO = False

              ' Get version and set job properties
              NQExt.MCVersion "AMWindowsOS.dll", verAMWindows
              NQTrace "Main: AMWindowsOS.dll on agent is version " & CStr(verAMWindows)

              If (CompVal(verAMWindows, cstrAMWinUDPPortHealth) = 1) Then

                      ' AMWindowsOS.dll is 8.1 release or later, so has PortHealth functionality
                      Set gobjAMWindows = CreateObject(cstrAMWindows)
                      If (Err.Number <> 0) Then
                              NQExt.QTrace "NT_PortHealth - Main: Error occurred creating handle to AMWindowsOS.WindowsOS .NET assembly. Details => " & Err.Description
                              Err.Clear
                      Else
                              NQTrace "Main: AMWindowsOS.WindowsOS .NET assembly loaded successfully"
                              gbUseDotNetMO = True

                              ' Set Job ID for logging purposes
                              Dim strPropJobID
                              Dim lngRC
                              Dim strErrorMsg
                              strPropJobID = "JobID"
                              lngRC = gobjAMWindows.SetJobProperties(strPropJobID, CStr(glngJobID), strErrorMsg)
                              If lngRC <> 0 Then
                                      NQTrace "Main: Error occurred while setting the job ID in AMWindows.dll on the agent - detail = " & CStr(strErrorMsg)
                                      strEventMsg = "Error occurred setting job properties (JobID) on the agent computer."
                                      strDetailMsg = "An error occurred while settings job properties (JobID) on the agent computer. " & vbCrLf & vbCrLf & _
                                                   "Detail: " & vbCrLf & CStr(strErrorMsg)
                                      NQExt.CreateEvent PRM_FAILURE_SEVERITY, strEventMsg, AKPID, "", 0, strDetailMsg, "", 0, 0
                                      Exit Sub
                              End If

                      End If

              Else
                      NQTrace "Main: Not using .NET MO as it pre-WinOS 8.1 release"
              End If


              If gbUseDotNetMO = False Then
                      NQTrace "Main: Not using .NET MO, so loading qdotneta4.dll"
                      Set gobjNT = CreateObject("NetIQAgent.NT")
                      Set gobjNTNetwork = gobjNT.Network
              End If

              If Err.Number <> 0 Then 
                      NQTrace "Main: Error - unable to load the WinOS MO - detail = " & CStr(Err.Description)
                      strEventMsg = "An error occurred trying to load the WinOS managed object."
                      strDetailMsg = "While attempting to load the WinOS managed object COM interface, an error occurred."
                      strDetailMsg = strDetailMsg & vbCrLf & vbCrLf & "Detail: " & CStr(Err.Description)
                      NQExt.CreateEvent PRM_FAILURE_SEVERITY, strEventMsg, AKPID, gstrAgentResourceName, 0, strDetailMsg, "", 0, 0
                      Exit Sub
              End If

      End If
      On Error GoTo 0

      If ((gbUseDotNetMO = False) And (Protocol = "UDP")) Then
              NQTrace "Main: WinOS installed on the agent is not version 8.1 RTM or later, and UDP is selected for monitoring, so raising an event"
              strEventMsg = "UDP monitoring cannot be configured with backlevel WinOS version."
              strDetailMsg = "The version of WinOS on the agent computer must be 8.1.82.0 or higher to run UDP tests."
              strDetailMsg = strDetailMsg & vbCrLf & vbCrLf & "Please upgrade WinOS on the agent or choose TCP as protocol to use."
              NQExt.CreateEvent PRM_FAILURE_SEVERITY, strEventMsg, AKPID, gstrAgentResourceName, 0, strDetailMsg, "", 0, 0
              Exit Sub
      End If

      If (Len(AddressList) = 0 ) Then
              NQTrace "Main: No addresses were specified, so raising an event"
              strEventMsg = "No network addresses to check were specified."
              strDetailMsg = "No network addresses were specified, so the job cannot proceed."
              NQExt.CreateEvent PRM_FAILURE_SEVERITY, strEventMsg, AKPID, gstrAgentResourceName, 0, strDetailMsg, "", 0, 0
      Else

              ' Process each network address and port
              NQTrace "Main: Iterating through each address and port combination"
              lngColonPos = 0 
              For I = 1 To NQExt.ItemCount(AddressList, ",")
				Dim thisResult
				
              	'PortAvailability = 100
              	AddrAndPort = Trim ( CStr(NQExt.Item(AddressList, I, ","))) 
                If Len(AddrAndPort) > 0 Then
                      
                      
                      NQTrace "Main: Next address/port combination to monitor => " & Chr(34) & CStr(AddrAndPort) & Chr(34)
                      
                      Set thisResult = CheckPort(AddrAndPort)
			                      
			                    
			          ' Ensure values of arguments returned are of proper type
			          strDetailResult = "Detail: "& vbCrlf & CStr(thisResult.Message)           
			
			          ' ENG290400: Raise event against proxy/this computer versus target, if user desires
			          If PRM_EVENT_USE_TARGET = "y" Then
			                  ' Warn: Assumes target is a Windows computer, as using NT_MachineFolder, and not a Unix computer
			                  strResourceName = "NT_MachineFolder = " & UCase(thisResult.strNetworkAddress)
			          End If
			
			
			              ' Event creation
			              If PRM_EVENT_PORT_AVAIL = "y" And thisResult.Result < 100 Then
			  	               ' strEventMsg =  "Port " & thisResult.Port & " is unavailable on host " & strNetworkAddress
								strEventMsg = AddrAndPort & " is unavailable"
			                      ' ENG290400: Raise event against target computer versus localhost, 
			                      ' if user desires
			                      If PRM_EVENT_USE_TARGET = "y" Then
			                              NQTrace "Main: Calling CreateProxyEvent() with strResourceName = " & strResourceName
			                              NQExt.CreateProxyEvent PRM_PORT_SEVERITY, strEventMsg, AKPID, strResourceName, 0.0, strDetailResult, "", 0, 0
			                      Else
			                              NQTrace "Main: Calling CreateEvent() with strResourceName = " & strResourceName
			                              NQExt.CreateEvent PRM_PORT_SEVERITY, strEventMsg, AKPID, strResourceName, 0, strDetailResult, "", 0, 0
			                      End If
			              End If
			
			              ' Data collection
			              If PRM_DATA = "y" Then
			                      NQTrace "Main: Calling CreateData() with strResourceName = " & strResourceName
			                      NQExt.CreateData AddrAndPort & " PortHealth", AddrAndPort & " Health", "", strResourceName, thisResult.Result, strDetailResult, 0, "", -1, -1, -1, 0
			              End If

                 End If   '  Len(AddrAndPort) > 0 
           Next

      End If  ' end if addresses specified in KS

      NQTrace "Main: Exit"

End Sub
]]>
</Script>
</ScriptDef>

