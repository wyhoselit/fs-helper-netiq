

	Set xmlServerHttp = CreateObject("Msxml2.ServerXMLHTTP") 
	sUrl = "https://www.starbucks.com.tw"


	On Error Resume Next
	'https://msdn.microsoft.com/en-us/library/ms760305(v=vs.85).aspx
	StartTime = Timer()
		xmlServerHttp.open "GET", sUrl , False
		xmlServerHttp.send
	EndTime = Timer()

	If Err <> 0 Then
		thisdetail = "Check url: " & sUrl & vbCrlf _
						 & "Err Desc: " & Err.Description
						 
		wscript.echo thisdetail

		Err.Clear

	Else
		thisexecution = FormatNumber(EndTime - StartTime, 2)
		thistitle = sUrl 
		thisdetail = "Check url: " & sUrl & vbCrlf _
					& "Execution time: " & thisexecution & " s" & vbCrlf _
					& "status code: " & xmlServerHttp.status & vbCrlf _
					& "status text: " & xmlServerHttp.statusText & vbCrlf _
					& "Return: "  & vbCrlf & xmlServerHttp.responseText
					
		wscript.echo thistitle
		wscript.echo thisdetail
	End If
	
					