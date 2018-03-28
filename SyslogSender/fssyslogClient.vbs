
outStd =Console( "FSsyslogClient.exe ""1"" ""NAServer"" ""514"" ""tcp"" ""5"" ""2018/3/23 ¤W¤È 11:21:35 | 15 | PH89N009 | NT_MemUtil | (AppManager-Lab) (Physical memory usage on system exceeded threshold)""" )
wscript.echo(outStd)
wscript.echo("....")
outStd =Console( "FSsyslogClient.exe ""1"" ""localhost"" ""514"" ""tcp"" ""5"" ""2018/3/23 ¤W¤È 11:21:35 | 15 | PH89N009 | NT_MemUtil | (AppManager-Lab) (Physical memory usage on system exceeded threshold)""" )
wscript.echo(outStd)
wscript.echo("....")

Function Console(strCmd)
'https://gist.github.com/simply-coded/a06d1adc4c6c96e1282bcb9be6e55ed7
'@description: Run command prompt command and get its output.
'@author: Jeremy England ( SimplyCoded ) 
'SaveLog "Console:" & strCmd   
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
		If len(Output)> 0 Then 
			Output = Output & ";"  
		End If
		Return = Return & Output  '& vbLf
	End If
  Loop
 ' SaveLog "Return:[" & Return &"]" 
  Console = Return 'Trimlinebreak(Return)
End Function




Function Trimlinebreak(str)
 If Len(str) <> 0 Then
        If Right(str, 2) = vbCrLf Or Right(str, 2) = vbNewLine Then 
            str = Left(str, Len(str) - 2)
        End If
		If Right(str, 1) = vbLf or Right(str, 1) = vbCr Then 
			str = Left(str, Len(str) - 1)
		End If
 End If
	Trimlinebreak = str
 End Function
	

