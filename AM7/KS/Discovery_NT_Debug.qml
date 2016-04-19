<PROLOGUE>
<![CDATA[

]]>
</PROLOGUE>


<KSID>
  <Type>Discovery</Type>
  <Name>Discovery_NT</Name>
  <Desc>Discover Microsoft Windows NT, Windows 2000 Workstation and Server, Windows XP Professional, and Windows Server 2003 resources.</Desc>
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
  <Desc>Discover Microsoft Windows NT, Windows 2000 Workstation and Server, Windows XP Professional, and Windows Server 2003 resources. Set the event severity levels to indicate the importance of each type of event.</Desc>
  <Param name="DO_EVENT">
    <Desc>Event for successful discovery? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>n</Value>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="InfoLevel">
    <Desc>Event severity when discovery succeeds</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>25</Value>
    <Unit> SevLevel</Unit>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="NoAppLevel">
    <Desc>Event severity when discovery is not applicable</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>15</Value>
    <Unit> SevLevel</Unit>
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
  <Script language="BasicScript">
<![CDATA['### Copyright (c) 1995 - 2004 NetIQ Corp. All rights reserved.
'###
'### Filename:  Discovery_NT.qml
'### Branch:    6.0
'### $Revision: #2 $
'###
'### NT_Disc.ebs - Discovery
'###
Const V3G		As String	= "3"
Const V20SP2	As String	= "2.0.265.0" 'sp2 build version


Dim obj		As Object


Function MyGetProgID (progid As String) As String
	Dim version As String

	MCVersion "netiqmc.exe", version
	If version < "3.0" Then
		MyGetProgID = progid
	Else
		MyGetProgID = MCGetMOID (progid,AppManID)
	End If
End Function


Sub Main()
	Dim sval		As String
	Dim disctype	As String
	Dim version		As String
	Dim sProgID		As String

	version = ""
	MCVersion "qdotneta.dll", version
	
	If (version = "") Then
		MCVersion "qwin2ka.dll", version
	End If

	If (version = "") Then
		MCVersion "qnta.dll", version
	End If
	
	If (version = "") Then
		GoTo ERROUT
	End If

	disctype = "NT"

	On Error GoTo ERROUT
		sProgID = MyGetProgId("NetIQAgent.NT")
		Set obj = CreateObject(sProgID)
	On Error GoTo 0

	sval = obj.DiscAgtMsg(0)   	' turn off debugging
	FileCopy sval, "c:\Output.xml"
		
	If sval = "" Then
		' Not a Server
		MSActions NoAppLevel, "Discovery - Not " & disctype & " Server", AKPID, "", ""
	Else	
		' bug# 2981-NT discovery failed due to overflowing 32k string space.
		'If version < V3G Then
		If version < V20SP2 Then
			MSActions InfoLevel, version, "AKP_DISCOVERY", disctype, sval
		Else
			MSLongActions InfoLevel, version, "AKP_DISCOVERY", disctype, sval
		End If
		If DO_EVENT = "y" Then
			MSActions InfoLevel, disctype & " Discovery OK", AKPID, "", ""
		End If
	End If

	Exit Sub
ERROUT:
	MSActions NoAppLevel, "Discovery - Not " & disctype & " Server or " & disctype & "/MO not installed.  Please install the management agent (NetIQmc) of the AppManager.", AKPID, "", Err.Description
End Sub
]]>
</Script>
</ScriptDef>

