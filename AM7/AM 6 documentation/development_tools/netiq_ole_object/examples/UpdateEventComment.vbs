'### Copyright (c) 1995, 1996, 1997, 1998 NetIQ Corporation.  
'### All rights reserved.
'###
'### NAME: UpdateEventComment.vbs
'### DESC: Updates the Comment of a specific eventID


Function FindArgument(ByVal arg)
	
	dim retVal
	retVal = ""

	set ArgsObject = WScript.Arguments		

	for i = 0 to ArgsObject.Count - 1

		strVal = ArgsObject.Item(i)
		
		if (Left(strVal, 1) = "/") or (Left(strVal, 1) = "-") then
			position = InStr(1, strVal, "=")
			if position > 0 then				
				subString = mid(strVal, 2, position - 2)				
				if UCase(subString) = UCase(arg) then					
					retVal = mid(strVal, position+1, len(strVal))										
				end if
			end if
		end if
	next 
	
	FindArgument = retVal

End Function




Sub UpdateEventComment(ByVal debugging, ByVal username, ByVal password, ByVal server, ByVal database, ByVal eventid, ByVal comment)   

	' ### CREATE NETIQOLE OBJECT
	set AppObject = CreateObject("NETIQOLE.APPMANAGER")

	' ### ATTEMPT TO LOGON ON TO THE NETIQ REPOSITORY
	WScript.Echo "Connecting to Repository..."
	AppObject.Logon Server, database, username, password

	if NOT AppObject.Error then

		set EventObject = AppObject.Events

		' ### Make the object show all events regardless of parent/child
		' ### relationship
		EventObject.SetFilter 3, "", ""
		
		if EventObject.Count > 0 then
			EventObject.MoveFirst	
			' ### SEEK TO THE EVENT RECORD 		
			colIndex = EventObject.Fields.IndexFromName("EventID")			
			EventObject.Search colIndex, eventid				' eventID is input event ID
			if NOT EventObject.Error then
				' ### Get the event detail object
				set EvtDetailObject = EventObject.Detail
				if EvtDetailObject.Count = 1 then
					EvtDetailObject.MoveFirst

					' ### Get the existing comment (if one exists) and add our new comment to it
					'CommentColIndex = EvtDetailObject.Fields.IndexFromName("Comment")			
					'strComment = EvtDetailObject.GetField(CommentColIndex)
					'WScript.Echo "Existing comment: " & strComment
					
					EvtDetailObject.UpdateComment strComment & comment
				
					If NOT EvtDetailObject.Error Then
						WScript.Echo "SUCCESS: Event " & eventID & " Comment updated!!!"
					End if					
				End if
			Else
				WScript.Echo "FAILED: Could not Find EventID " & eventID
			End if
		Else
			WScript.Echo "FAILED: Could not open Event Object"
		End if

		' ### LOGOFF OF THE REPOSITORY
		AppObject.Logoff					

	else		
		WScript.Echo "ERROR: Database Connection Failed!"
	end if
					
End Sub


Sub DisplayHelp()
	WScript.Echo " "
	WScript.Echo "NETIQCMD 1.0 Copyright (c) 1995-1999 NetIQ Corporation."
	WScript.Echo " "	
	WScript.Echo "UpdateEventComment.vbs"
	WScript.Echo "Updates the Event Comment"
	WScript.Echo " "
	WScript.Echo "Usage: "
	WScript.Echo "NETIQCMD UpdateEventComment.vbs /SERVER=SRV1 /USER=sa /DATABASE=QDB "
	WScript.Echo "                        /EVENTID=5 /COMMENT=""Updated Event Comment"""
	WScript.Echo " "
	WScript.Echo "Valid command-line arguments:"
	WScript.Echo " "
	WScript.Echo "  /USER        - Name of the user attempting to logon to the repository "
	WScript.Echo "                 (DEFAULT=SA)"
	WScript.Echo "  /PASSWORD    - Password required to properly logon to the repository "
	WScript.Echo "                 (DEFAULT=EMPTY)"
	WScript.Echo "  /SERVER      - Name of the server which has a repository "
	WScript.Echo "                 (DEFAULT=LOCAL COMPUTER NAME)"	
	WScript.Echo "  /DATABASE    - Name of the database which is the repository (DEFAULT=QDB)"	
	WScript.Echo "  /DEBUGGING   - If TRUE the script will display descriptive SQL "
	WScript.Echo "                 errors if they occur.  The default is FALSE."	
	WScript.Echo "* /EVENTID     - ID of the event to close."	
	WScript.Echo " "	
	WScript.Echo "* /COMMENT     - New Comment."	
	WScript.Echo " "	
	WScript.Echo "NOTE: The * symbol indicates the argument is required."
End Sub


'### Extract the parameters from the command-line
server	  = FindArgument("SERVER")
username  = FindArgument("USER")
database  = FindArgument("DATABASE")
password  = FindArgument("PASSWORD")
eventid   = FindArgument("EVENTID")
debugFlag = FindArgument("DEBUGGING")
machine	  = FindArgument("MACHINE")
comment	  = FindArgument("COMMENT")

' ### Accept machine as a replacement parameter for server 
If Len(LTrim(server)) = 0 Then
	server = machine
End If


If WScript.Arguments.Count = 0 then
	Call DisplayHelp
Else
	If Len(LTrim(EventID)) > 0 AND Len(comment) > 0 then
		If IsNumeric(EventID) then
			Call UpdateEventComment(debugFlag, username, password, server, database, eventid,comment)		
		Else
			WScript.Echo "ERROR: Event ID is invalid"
		End If
	Else 
		DisplayHelp
	End If

End if

