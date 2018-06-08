<html>
<%
dim delay

delay = Request.QueryString("d")
If delay <=0 Then
	delay = 15
End If 

%>
<head>
    <title>Delay 15 seconds</title>
</head>
<body>
    <% 
 
        function Sleep(seconds)
            set oShell = CreateObject("Wscript.Shell")
            cmd = "%COMSPEC% /c timeout " & seconds & " /nobreak"
            oShell.Run cmd,0,1
        End function

        response.write("Start@" & Now & "<BR />")
		response.write("Delay:" & delay & "<BR />")
        Sleep(delay)

        response.write("End@" & Now & "<BR />") 
    %>
</body>
</html>