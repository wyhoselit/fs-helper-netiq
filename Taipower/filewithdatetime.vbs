
	Dim goFS    : Set goFS    = CreateObject("Scripting.FileSystemObject")
	
	On Error Resume Next
	    
	For Each oFile In goFS.GetFolder(".").Files

	     wscript.echo "GetTrafficFile: " & oFile.Name &  oFile.DateLastModified

'=FormatDateTime(Now(),vbShortdate)%>	08/04/2007
'<%=FormatDateTime(Now(),vbLongtime)%>	20:20:15
	Dim date: date = Replace( FormatDateTime( oFile.DateLastModified ,vbShortdate) ,"/","") & "_"
 	Dim time: time = Replace(FormatDateTime(oFile.DateLastModified,vbShortTime), ":", "") & "_"

	 Dim mvname: mvname =  oFile.Path & "_" & date & time & ".collected"
		wscript.echo  "GetTrafficFile: Rename file to " &  mvname

	Next