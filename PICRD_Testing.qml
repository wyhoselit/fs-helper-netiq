<PROLOGUE>
<![CDATA[

]]>
</PROLOGUE>


<KSID>
  <Type>Regular</Type>
  <Name></Name>
  <Version>
    <AppManID>6.5</AppManID>
    <KSVerID>1.0</KSVerID>
  </Version>
  <NeedPWD>0</NeedPWD>
  <AdminOnly>0</AdminOnly>
  <UnixOnly>0</UnixOnly>
  <DataSrcID>0</DataSrcID>
  <Platform>-1</Platform>
  <OptionExplicit>0</OptionExplicit>
</KSID>

<ObjType fullpath="0" dropfolderlist="0" styleversion="3"></ObjType>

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

<Parameter></Parameter>

<ActionDef></ActionDef>

<AdvanceConfig></AdvanceConfig>

<ScriptDef>
  <Script language="VBScript">
<![CDATA[
Function RunCommand(strCommandString, ByRef strErrorMessage)
      Dim strCommand
      Dim lngReturn
      Dim exitCode
		strobj = "NT_MachineFolder = " & NT_MachineFolder 
      'NQTrace "RunCommand: Enter"
      
      ' ENG201392 - Action_DosCommand: Action Failure: Converting XML to plain text failed.
      strCommand = "cmd /c " & """" & strCommandString & """"
      lngReturn  = NQWinExt.nqCreateProcess("", CStr(strCommandString), 0, CStr(""), 120000, exitCode)
      lngExitCode = CLng(exitCode)
      detail = "lngReturn: " & lngReturn & vbCrlf _
      			& "exitCode: " & exitCode & vbCrlf _
      			& "strCommandString: "& strCommandString & vbCrlf 

      MyCreateEvent 40, strCommandString, detail ,strobj
      
      lngReturn  = NQWinExt.nqCreateProcess("", CStr(strCommand), 0, CStr(""), 120000, exitCode)
      lngExitCode = CLng(exitCode)
      detail = "lngReturn: " & lngReturn & vbCrlf _
      			& "exitCode: " & exitCode & vbCrlf _
      			& "strCommand: " & strCommand & vbCrlf
      
      MyCreateEvent 40, strCommand, detail ,strobj
      
      'NQTrace "RunCommand: Return code = " & CStr(lngReturn) & ", and exit code = " & CStr(lngExitCode)
      
End Function


Function Console(strCmd)
'https://gist.github.com/simply-coded/a06d1adc4c6c96e1282bcb9be6e55ed7
'@description: Run command prompt command and get its output.
'@author: Jeremy England ( SimplyCoded )    
  Dim Wss, Cmd, Return, Output
  Set Wss = CreateObject("WScript.Shell")
  Set Cmd = Wss.Exec("cmd.exe")
  Cmd.StdIn.WriteLine strCmd & " 2>&1"
  Cmd.StdIn.Close
  While InStr(Cmd.StdOut.ReadLine, ">" & strCmd) = 0 : Wend
  Do : Output = Cmd.StdOut.ReadLine
    If Cmd.StdOut.AtEndOfStream Then Exit Do _
    Else Return = Return & Output & vbLf
  Loop
  Console = Return
  'https://stackoverflow.com/questions/6060876/vbscript-getting-results-from-shell
End Function



Sub MyCreateEvent(i_nSeverity, i_strShortMsg, i_strDetailMsg,i_strObj)
	
	If bCreateProxyEvent = False Then

		NQEXT.CreateEvent i_nSeverity, i_strShortMsg, AKPID, i_strObj,0.0, i_strDetailMsg,"",0 , 0
	Else
		' create proxy event To support proxy maintenance
		NQEXT.CreateProxyEvent i_nSeverity, i_strShortMsg, AKPID, i_strObj, 0, i_strDetailMsg
	End If
End Sub
Const cstrQuo = """"

Sub Main

	Dim strErrorMessage

	strobj = "NT_MachineFolder = " & NT_MachineFolder 	
	strCommand =	"FSsyslogClient.exe " & cstrQuo & _ 
      						"1"	& cstrQuo & " " & cstrQuo & _ 
			      			"172.16.89.10"		& cstrQuo & " " & cstrQuo & _ 
			      			"514"		& cstrQuo & " " & cstrQuo & _ 
			      			"TCP"		& cstrQuo & " " & cstrQuo & _ 
			      			"2"		& cstrQuo & " " & cstrQuo & _ 
			      			"%Date% | 18 | VM89N567 | NT_Test | (AppManager)(CPU Usage: 0.78 > TH 0 %)"  & cstrQuo
	RunCommand strCommand, strErrorMessage		      			
	stdout = Console(strCommand)
 	detail = "stdout: " & stdout & vbCrlf _
      			& "strCommand: " & strCommand & vbCrlf
      
      MyCreateEvent 40, "Console: " & strCommand, detail ,strobj

	strCommand =	"FSsyslogClientnot.exe " & cstrQuo & _ 
      						"1"	& cstrQuo & " " & cstrQuo & _ 
			      			"172.16.89.10"		& cstrQuo & " " & cstrQuo & _ 
			      			"514"		& cstrQuo & " " & cstrQuo & _ 
			      			"TCP"		& cstrQuo & " " & cstrQuo & _ 
			      			"2"		& cstrQuo & " " & cstrQuo & _ 
			      			"%Date% | 18 | VM89N567 | NT_Test | (AppManager)(CPU Usage: 0.78 > TH 0 %)"  & cstrQuo
	stdout = Console(strCommand)
 	detail = "stdout: " & stdout & vbCrlf _
      			& "strCommand: " & strCommand & vbCrlf
      
      MyCreateEvent 40, "Console: " & strCommand, detail ,strobj
      	      			
			      			
	strCommand =	"FSsyslogClient.exe " & cstrQuo & _ 
      						"1"	& cstrQuo & " " & cstrQuo & _ 
			      			"172.16.89.1"		& cstrQuo & " " & cstrQuo & _ 
			      			"514"		& cstrQuo & " " & cstrQuo & _ 
			      			"TCP"		& cstrQuo & " " & cstrQuo & _ 
			      			"2"		& cstrQuo & " " & cstrQuo & _ 
			      			"%Date% | 18 | VM89N567 | NT_Test | (AppManager)(CPU Usage: 0.78 > TH 0 %)"  & cstrQuo
	RunCommand strCommand, strErrorMessage		
	stdout = Console(strCommand)
 	detail = "stdout: " & stdout & vbCrlf _
      			& "strCommand: " & strCommand & vbCrlf

      MyCreateEvent 40, "Console: " & strCommand, detail ,strobj
	

End Sub
]]>
</Script>
</ScriptDef>

