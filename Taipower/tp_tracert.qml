<PROLOGUE>
<![CDATA[

]]>
</PROLOGUE>


<KSID>
  <Type>Regular</Type>
  <Name>tp_tracert</Name>
  <Version>
    <AppManID>6.5</AppManID>
    <KSVerID>1.2</KSVerID>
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
  <Type name="NT_WindowsOS"></Type>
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

<Parameter></Parameter>

<ActionDef></ActionDef>

<AdvanceConfig></AdvanceConfig>

<ScriptDef>
  <Script language="VBScript">
<![CDATA[
Function Console(strCmd)

	strobj = "NT_MachineFolder = " & NT_MachineFolder 	
	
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
    If Cmd.StdOut.AtEndOfStream Then 
    	Exit Do 
    Else 
    	If Len(Output) > 0 Then
		    MyCreateEvent 40, "From CMD: " & Output, Output ,strobj
	    	Return = Return & Output & vbCrlf
	    End If
   	End If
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


Function Tracert(host)
Dim strCommand

	strobj = "NT_MachineFolder = " & NT_MachineFolder 	
	
	 
	strCommand =	"tracert -d -h 5 -w 5000 " & host
	 MyCreateEvent 40, "strCommand: " & strCommand, line ,strobj
			      			
	cmdstdout = Console(strCommand)
	detail = "cmdstdout type = " & TypeName(cmdstdout) & vbCrlf & _
				cmdstdout
      MyCreateEvent 40, "cmdstdout: " & strCommand, detail ,strobj
	'https://stackoverflow.com/questions/13517027/for-each-loop-string
	Dim lines 
	lines = split(cmdstdout, vbCrlf)
	For Each line In lines
	   
 	detail = "line:"& line &  vbCrlf _
 			& "stdout: " & stdout & vbCrlf _
      		& "strCommand: " & strCommand & vbCrlf
      MyCreateEvent 40, "stdout: " & strCommand, detail ,strobj
	Next
	
End Function

Sub Main

	Tracert("www.hinet.net")
	Tracert("172.16.88.10")

      

End Sub
]]>
</Script>
</ScriptDef>

