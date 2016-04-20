<PROLOGUE>
<![CDATA[

]]>
</PROLOGUE>


<KSID>
  <Type>Regular</Type>
  <Name>Discovery_Tru64</Name>
  <Desc>Discovery Agentless LINUX</Desc>
  <Version>
    <AppManID>6.0</AppManID>
    <KSVerID>1.1</KSVerID>
  </Version>
  <NeedPWD>0</NeedPWD>
  <AdminOnly>0</AdminOnly>
  <UnixOnly>0</UnixOnly>
  <DataSrcID>0</DataSrcID>
  <Platform>-1</Platform>
  <OptionExplicit>0</OptionExplicit>
</KSID>

<ObjType fullpath="0" dropfolderlist="0" styleversion="3">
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
  <Desc>Discovery Agentless LINUX</Desc>
  <Param name="PRM_FOLDER_GENERAL">
    <Desc>General</Desc>
    <Type>String</Type>
    <Size>128</Size>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="SERVER">
    <Desc>Remote LINUX host name</Desc>
    <Delim></Delim>
    <Type>String</Type>
    <Size>256</Size>
    <Range></Range>
    <Unit></Unit>
    <Value></Value>
    <ReqInput>1</ReqInput>
    <I_Type></I_Type>
    <Parent>PRM_FOLDER_GENERAL</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="USERNAME">
    <Desc>Username</Desc>
    <Type>String</Type>
    <Size>256</Size>
    <Value>root</Value>
    <ReqInput>1</ReqInput>
    <Parent>PRM_FOLDER_GENERAL</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PASSWORD">
    <Desc>Password</Desc>
    <Type>String</Type>
    <Size>256</Size>
    <ReqInput>1</ReqInput>
    <I_Type>I_EDIT(1)</I_Type>
    <Parent>PRM_FOLDER_GENERAL</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="SHELLPROMPT">
    <Desc>Shell Prompt </Desc>
    <Type>String</Type>
    <Size>5</Size>
    <Value>$</Value>
    <ReqInput>1</ReqInput>
    <Parent>PRM_FOLDER_GENERAL</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DO_EVENT">
    <Desc>Raise event? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="Severity">
    <Desc>Event severity level</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>25</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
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
</Parameter>

<ActionDef></ActionDef>

<AdvanceConfig></AdvanceConfig>

<ScriptDef>
  <Script language="VBScript">
<![CDATA[

Dim bCreateProxyEvent
Dim machineName


Sub Main

	If NQEXT.IterationCount() = 1 Then

		version = ""
		NQEXT.MCVersion "qnta.dll", version 'Find which version of this
											'library is installed

		CheckAgentVersion
		machineName = NQExt.GetMachName()  
			
		If Len(SERVER)<1 Or Len(USERNAME) <1 Or Len(PASSWORD) <1 Then

            eventMsg = "No server Infomation define " & SERVER
            
            detailMsg = "Enter SERVER/USERNAME/PASSWORD value and Run Again" & vbCrlf 
            errObj = "NT_MachineFolder=" & machineName
            
  		     NQEXT.CreateEvent 40, eventMsg, AKPID, errObj, 0, detailMsg, "NetIQ::LINUX", EVENT_ID, 0
             NQEXT.MCAbort errObj, eventMsg, 40, False, True

        End If


	End If	
'
'code here
'
  	Set fstelnet= createobject("Foreshow.FsTelnetCom")
      
		fstelnet.hostname = SERVER
		fstelnet.username = USERNAME
		fstelnet.password = PASSWORD
		fstelnet.cmdtimeout = 500000
		fstelnet.shellprompt  = SHELLPROMPT
		
errmsg = fstelnet.telnetsessionconnect() 

If errmsg = "" Then

	strLine = fstelnet.sessionsend("/usr/netiq/aless/discovery.pl")	
	If(InStr(strLine,"+++")) Then	
	
		Dim value
		value = split(strLine,"+++")
		
			title = SERVER & " returnInfo " 
	detailmsg = SERVER &  " value1:" & vbCrlf & _
				value(1)
	 MyCreateEvent Severity, title , detailmsg , "NT_MachineFolder=" & SERVER, AKPID
		'If version < V20SP2 Then
		'	MSActions 25, version, "AKP_DISCOVERY", "LINUX", value(1)
		'Else
			'NQEXT.MSLongActions 25, version, "AKP_DISCOVERY", "LINUX", value(1)
			
		'End If
 	Dim filesys, testfile ,xml
 	
 	xml = "<?xml version='1.0'?>" & vbCrlf & _
	"<APPMANAGER>" & vbCrlf &_
	"  <OBJTYPE COMPONENT_NAME=" & Chr(34) & "LINUX" & Chr(34) & ">" & vbCrlf & _ 
	"   <LINUX_MACHINEFOLDER OBJ_TYPE_NAME=" & Chr(34) & "LINUX_MACHINEFOLDER" & Chr(34) & " IconID=" & Chr(34) & "13" & Chr(34) & " HEADER1=" & Chr(34) & "O.S." & Chr(34) & " HEADER2=" & Chr(34) & "Release" & Chr(34) & " HEADER3=" & Chr(34) & "Architecture" & Chr(34) & " HEADER4=" & Chr(34) & "Kernel ID" & Chr(34) & " HEADER5= " & Chr(34) & "Domain" & Chr(34) & "/> " & vbCrlf & _
	"   <LINUX_CPUFOLDER OBJ_TYPE_NAME=" & Chr(34) & "LINUX_CPUFolder" & Chr(34) & " IconID=" & Chr(34) & "16" & Chr(34) & " HEADER1=" & Chr(34) & "Manufacture" & Chr(34) & " HEADER2=" & Chr(34) & "Architecture" & Chr(34) & " HEADER3=" & Chr(34) & "Speed (MHz)" & Chr(34) & " HEADER4=" & Chr(34) & "Frequency (MHz)" & Chr(34) & " HEADER5=" & Chr(34) & "Cache (MB)" & Chr(34) & " HEADER6=" & Chr(34) & "Vendor" & Chr(34) & " />" & vbCrlf & _
	"   <LINUX_CPUOBJ OBJ_TYPE_NAME=" & Chr(34) & "LINUX_CPUObj" & Chr(34) & " IconID=" & Chr(34) & "16" & Chr(34) & "/>" & vbCrlf & _
	"   <LINUX_MEMORYFOLDER OBJ_TYPE_NAME=" & Chr(34) & "LINUX_MemoryFolder" & Chr(34) & " IconID=" & Chr(34) & "17" & Chr(34) & " HEADER1=" & Chr(34) & "Size (MB)" & Chr(34) & "/>" & vbCrlf & _
	"   <LINUX_PHYSICALMEMORYOBJ OBJ_TYPE_NAME=" & Chr(34) & "LINUX_PhysicalMemoryObj" & Chr(34) & " IconID=" & Chr(34) & "17" & Chr(34) & "/>" & vbCrlf & _
	"   <LINUX_SWAPFOLDER OBJ_TYPE_NAME=" & Chr(34) & "LINUX_SwapFolder" & Chr(34) & " IconID=" & Chr(34) & "18" & Chr(34) & " HEADER1=" & Chr(34) & "Size (KB)" & Chr(34) & "/>" & vbCrlf & _
	"   <LINUX_SWAPOBJ OBJ_TYPE_NAME=" & Chr(34) & "LINUX_SwapObj" & Chr(34) & " IconID=" & Chr(34) & "18" & Chr(34) & "/>" & vbCrlf & _
	"   <LINUX_FILESYSTEMFOLDER OBJ_TYPE_NAME=" & Chr(34) & "LINUX_FilesystemFolder" & Chr(34) & " IconID=" & Chr(34) & "57" & Chr(34) & "/>" & vbCrlf & _
	"   <LINUX_PHYSICALDISKFOLDER OBJ_TYPE_NAME=" & Chr(34) & "LINUX_PhysicalDiskFolder" & Chr(34) & " IconID=" & Chr(34) & "23" & Chr(34) & " HEADER1=" & Chr(34) & "Model" & Chr(34) & " HEADER2=" & Chr(34) & "Total Size (KB)" & Chr(34) & " HEADER3=" & Chr(34) & "Cylinder" & Chr(34) & " HEADER4=" & Chr(34) & "Head" & Chr(34) & " HEADER5=" & Chr(34) & "Sector" & Chr(34) & "/>" & vbCrlf & _
	"   <LINUX_PHYSICALDISKOBJ OBJ_TYPE_NAME=" & Chr(34) & "LINUX_PhysicalDiskObj" & Chr(34) & " IconID=" & Chr(34) & "23" & Chr(34) & "/>" & vbCrlf & _
	"   <LINUX_LOGICALDISKFOLDER OBJ_TYPE_NAME=" & Chr(34) & "LINUX_LogicalDiskFolder" & Chr(34) & " IconID=" & Chr(34) & "22" & Chr(34) & " HEADER1=" & Chr(34) & "File System" & Chr(34) & " HEADER2=" & Chr(34) & "Size (KB)" & Chr(34) & " HEADER3=" & Chr(34) & "Device Name" & Chr(34) & "/>" & vbCrlf & _
	"   <LINUX_LOGICALDISKOBJ OBJ_TYPE_NAME=" & Chr(34) & "LINUX_LogicalDiskObj" & Chr(34) & " IconID=" & Chr(34) & "22" & Chr(34) & "/>" & vbCrlf & _
	"   <LINUX_NETWORKFOLDER OBJ_TYPE_NAME=" & Chr(34) & "LINUX_NetworkFolder" & Chr(34) & " IconID=" & Chr(34) & "24" & Chr(34) & "/>" & vbCrlf & _
	"   <LINUX_INTERFACEFOLDER OBJ_TYPE_NAME=" & Chr(34) & "LINUX_InterfaceFolder" & Chr(34) & " IconID=" & Chr(34) & "25" & Chr(34) & " HEADER1=" & Chr(34) & "Type" & Chr(34) & " HEADER2=" & Chr(34) & "IP Address" & Chr(34) & " HEADER3=" & Chr(34) & "Subnet Mask" & Chr(34) & "/>" & vbCrlf & _
	"   <LINUX_INTERFACEOBJ OBJ_TYPE_NAME=" & Chr(34) & "LINUX_InterfaceObj" & Chr(34) & " IconID=" & Chr(34) & "25" & Chr(34) & "/>" & vbCrlf & _
	"   <LINUX_PRINTERFOLDER OBJ_TYPE_NAME=" & Chr(34) & "LINUX_PrinterFolder" & Chr(34) & " IconID=" & Chr(34) & "9" & Chr(34) & " HEADER1=" & Chr(34) & "Printer Server" & Chr(34) & " HEADER2=" & Chr(34) & "Port" & Chr(34) & " HEADER3=" & Chr(34) & "Driver" & Chr(34) & "/>" & vbCrlf & _
	"   <LINUX_PRINTEROBJ OBJ_TYPE_NAME=" & Chr(34) & "LINUX_PrinterObj" & Chr(34) & " IconID=" & Chr(34) & "9" & Chr(34) & "/>" & vbCrlf & _
	"  </OBJTYPE>" & vbCrlf & _
	"	<OBJECT VIEW_NAME=" & Chr(34) & "LINUX" & Chr(34) & ">"& vbCrlf & _
	 value(1)& vbCrlf & _
	"  </OBJECT>" & vbCrlf & _
	"</APPMANAGER>"
	 
 	
	Set filesys = CreateObject("Scripting.FileSystemObject") 
	Set testfile= filesys.CreateTextFile("c:\"& SERVER &".xml", True) 
	testfile.Write xml
	testfile.Close  
                           
		NQEXT.CreateEvent 25, "LINUX being discovered", "AKP_DISCOVERY", "LINUX", 0.0, xml, "", 0, 0 
		
	Else

	title = SERVER & " Return Error " 
	detailmsg = SERVER &  " Error:" & vbCrlf & _
				strLine
	 MyCreateEvent Severity, title , detailmsg , "NT_MachineFolder=" & SERVER, AKPID

	
	End If
	
Else

	title = SERVER & " Connection fail " 
	detailmsg = SERVER &  " Error:" & vbCrlf & _
				errmsg
 MyCreateEvent Severity, title , detailmsg , "NT_MachineFolder=" & SERVER, AKPID


End If


		
		
 fstelnet.disconnect()
 Set fstelnet = Nothing
 
End Sub


Sub CheckagentVersion ()

	Dim version

	NQEXT.MCVersion "netiqmc.exe", version
	
	' sheduled and ad-hoc maintenance
	If version < MIN_MC_VERSION Then
		bCreateProxyEvent = false
	Else
		bCreateProxyEvent = true	
	End If
	
End Sub



Sub MyCreateEvent(i_nSeverity, i_strShortMsg, i_strDetailMsg,i_strObj, i_nEventID)
	
	If bCreateProxyEvent = False Then

		NQEXT.CreateEvent i_nSeverity, i_strShortMsg, AKPID, i_strObj,0, i_strDetailMsg
	Else
		' create proxy event To support proxy maintenance
		NQEXT.CreateProxyEvent i_nSeverity, i_strShortMsg, AKPID, i_strObj, 0, i_strDetailMsg
	End If
End Sub


Sub MyCreateData(i_info,legend,value,detail )

    Dim streamID
    Dim dynaLegend

    streamID = "LINUX::" & SERVER & "::" & i_info
    dynaLegend = legend
                            
 NQEXT.CreateData streamID, legend, dynaLegend, "NT_MachineFolder = " & SERVER, value, detail, 0

End Sub


]]>
</Script>
</ScriptDef>

