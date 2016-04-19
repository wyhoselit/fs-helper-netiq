'### Copyright (c) 1995-1999 NetIQ Corporation.  
'### All rights reserved.
'###
'### NAME: DUMPGRAPH.VBS
'### DESC: Dumps a graphs data in a comma-delimited format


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


Function UTCToDate(ByVal AppObject, ByVal utcTime)	
							
	if len(utcTime) > 0 then	
		dtemp = AppObject.Misc.UTCtoDate(utcTime)			
		dt = FormatDateTime(dtemp, vbShortDate)
		tm = FormatDateTime(dtemp, vbShortTime)

		retValue = dt + " " + tm	
	else
		retValue = "0/00 0:00"
	end if

	UTCToDate = retValue
End Function


Sub DumpGraph(ByVal debugging, ByVal username, ByVal password, ByVal server, ByVal database, ByVal graphID, ByVal utcFlag)   

	' ### CREATE NETIQOLE OBJECT
	set AppObject = CreateObject("NETIQOLE.APPMANAGER")

	' ### ATTEMPT TO LOGON ON TO THE REPOSITORY
	WScript.Echo "Connecting to repository..."
	AppObject.Logon server, database, username, password
	if NOT AppObject.Error then

		' ### SETUP ENHANCED DEBUGGING INFORMATION IN THE OBJECT
		If Len(debugging) > 0 then
			AppObject.Debugging = debugging
		End If
					
		' ### REQUEST THE GRAPHS RECORDSET OBJECT FROM THE CORE APPOBJECT		
		set GraphsObject = AppObject.GraphHeaders
		
		if GraphsObject.Count > 0 then
			GraphsObject.MoveFirst	
			
			' ### SEEK TO THE GRAPH RECORD 		
			colIndex = GraphsObject.Fields.IndexFromName("DataID")			
			GraphsObject.Search colIndex, graphID
			if NOT GraphsObject.Error then

				' ### DUMP THE GRAPH DATA
				set GraphDataObject = GraphsObject.Data

				buff = ""

				If GraphDataObject.Count > 0 Then
				
					' ### GET THE FIELD INDEXES
					valueFldIndex		 = GraphDataObject.Fields.IndexFromName("Value")
					timeFldIndex		 = GraphDataObject.Fields.IndexFromName("Time")
					detailShortFldIndex	 = GraphDataObject.Fields.IndexFromName("Detailshort")
					detailLongFldIndex	 = GraphDataObject.Fields.IndexFromName("Detaillong")
					modificationtimeFldIndex = GraphDataObject.Fields.IndexFromName("ModificationTime")
					
					datacount = GraphDataObject.count			
					If datacount > 0 then
						GraphDataObject.MoveFirst
						For idatay = 0 to datacount -1

							If (utcFlag = "TRUE") or (utcFlag = "true") then
								buff = GraphDataObject.GetField(valueFldIndex) & "," & GraphDataObject.GetField(timeFldIndex) & "," + GraphDataObject.GetDetails() & ","
								buff = buff + GraphDataObject.GetDetails() & ","
								buff = buff + GraphDataObject.GetField(modificationtimeFldIndex)
							Else					
								buff = GraphDataObject.GetField(valueFldIndex) & "," & UTCToDate(AppObject, GraphDataObject.GetField(timeFldIndex)) & "," + GraphDataObject.GetDetails() & ","
								buff = buff + GraphDataObject.GetDetails() & ","
								buff = buff + UTCToDate(AppObject, GraphDataObject.GetField(modificationtimeFldIndex))
							End if

							WScript.Echo buff

							GraphDataObject.MoveNext
						Next		
					End If		
				Else
					WScript.Echo "ERROR: Graph stream contains no data!"
				End If
			Else
				WScript.Echo "ERROR: Could not locate specified graph data!"
			End if
		Else
			WScript.Echo "ERROR: Could not locate specified graph data!"
		End If

		' ### LOGOFF OF THE REPOSITORY
		AppObject.Logoff					

	Else		
		WScript.Echo "ERROR: Database Connection Failed!"
	End if
					
End Sub


Sub DisplayHelp()
	WScript.Echo " "
	WScript.Echo "NETIQCMD 1.0 Copyright (c) 1995-1999 NetIQ Corporation."
	WScript.Echo " "	
	WScript.Echo "DUMPGRAPH.VBS"
	WScript.Echo "Dumps a graphs data in a comma-delimeted format"
	WScript.Echo " "
	WScript.Echo "Usage: (Output data to screen) "
	WScript.Echo "NETIQCMD DUMPGRAPH.VBS /SERVER=SRV1 /USER=sa /DATABASE=QDB "
	WScript.Echo "                       /GRAPHID=5"
	WScript.Echo " "
	WScript.Echo "or"
	WScript.Echo " "
	WScript.Echo "Usage: (Output data to file)"
	WScript.Echo "NETIQCMD DUMPGRAPH.VBS /SERVER=SRV1 /USER=sa /DATABASE=QDB "
	WScript.Echo "                       /GRAPHID=5 /SHOWUTC=FALSE > OUTPUT.TXT"	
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
	WScript.Echo "  /DEBUGGING   - If TRUE the script will display descriptive "
	WScript.Echo "                 SQL errors if they occur. The default is FALSE."	
	WScript.Echo "* /GRAPHID     - Data ID of an existing graph to dump"	
	WScript.Echo "  /SHOWUTC     - If set to TRUE the script will NOT convert all"
	WScript.Echo "                 date/time fields to English date & time"
	WScript.Echo " "
	WScript.Echo "NOTE: The * symbol indicates the argument is required."
End Sub


'### Extract the parameters from the command-line
server	  = FindArgument("SERVER")
username  = FindArgument("USER")
database  = FindArgument("DATABASE")
password  = FindArgument("PASSWORD")
graphid   = FindArgument("GRAPHID")
debugFlag = FindArgument("DEBUGGING")
utcFlag	  = FindArgument("SHOWUTC")
machine	  = FindArgument("MACHINE")

' ### Accept machine as a replacement parameter for server 
If Len(LTrim(server)) = 0 Then
	server = machine
End If


If WScript.Arguments.Count = 0 then
	Call DisplayHelp
Else
	

	If Len(LTrim(graphid)) > 0 then			

		If IsNumeric(graphid) Then
			Call DumpGraph(debugFlag, username, password, server, database, graphid, utcFlag)		
		Else
			WScript.Echo "ERROR: Graph ID is invalid"
		End If
	Else
		DisplayHelp
	End If

End if



