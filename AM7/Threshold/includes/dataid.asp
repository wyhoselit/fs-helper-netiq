<div align="Center">
<table width="90%">

<%
'MachineList

strSQL = " SELECT " & _
"    h.jobid, " &_
" convert(int, ( avg(d.value)+max(d.value) ) /2 )as 'TopThreshold' ," &_
" convert(int, ( avg(d.value)+min(d.value) ) /2 )as 'LowThreshold'," &_
" avg(d.value) as Average, " &_
" max( d.value) as 'Max' ,  " &_
" min(d.value) as 'Min' , " &_
" count(*) as counts , " &_
" h.Legend," &_
" h.MachineName,h.dataid," &_
"  max(d.Time) as 'LastOccur'  " &_
"  FROM QDB.dbo.DataHeader h , qdb.dbo.data d" &_
" where d.dataid=h.dataid and h.dataid IN ('"& strdataid &"')"&_
" group by h.MachineName,  h.jobid, h.legend,h.dataid " &_
" order by h.MachineName, h.jobid,  h.legend " 

			lasttime = DateDiff("s", "01/01/1970 08:00:00", NOW() )- (5*3600)

'Set the cursor type property of the record set to dynamic so we can naviagate through the record set
rsCommon.CursorType = 3
'Query the database
rsCommon.Open strSQL, adoCon
If rsCommon.EOF Then
%>
<tr>
	<td class="catBottom" colspan="8" align="center">		No Record for <%Response.Write strMachineName %>. Try again Later....

</td>
</tr>
<%
Else
	
	If NOT rsCommon.EOF Then
Legendname = rsCommon("Legend")
Machinename = rsCommon("MachineName")
average = rsCommon("Average")
topthreshold = rsCommon("topthreshold")
totalcounts = rsCommon("counts")


%>
<tr>
	<th colspan="9">Legend [<%response.write Legendname%>] Data List for [<%response.write Machinename%>] </th>
</tr>
<tr>
	<th >Jobid</th>
	<th>Legend</th>
	<th>Max</th>
	<th>Top Threshold</th>
	<th>Average</th>
	<th>Low Threshold</th>
	<th>Min</th>
	<th>Counts</th>
	<th>Last Occur</th>		
</tr>

<%
	
			For intRecordLoopCounter = 1 to rsCommon.RecordCount
			If rsCommon.EOF Then Exit For

			if(intRecordLoopCounter mod 2) Then
				thisclass="row1"
			Else
				thisclass="row3"
			End If
			if (rsCommon("LastOccur") <= lasttime) Then
				note = "<font color = red> "
			else
				note = "<font color=black> "
			end if 
			
%>
		<tr>
				<td class="<%response.write thisclass%>">
					<a href="default.asp?jobid=<%response.write rsCommon("jobid")%>">
							<%response.write rsCommon("jobid")%>
					</a>
				</td>
				<td class="<%response.write thisclass%>">
				<a href="default.asp?dataid=<%response.write rsCommon("dataid")%>"	>
				<%response.write rsCommon("Legend")%>
				</a>
				</td>
				<td class="<%response.write thisclass%>" align="right"><%response.write FormatNumber(rsCommon("Max"),2)%></td>
				<td class="<%response.write thisclass%>" align="right"><B><%response.write rsCommon("TopThreshold")%></B></td>
				<td class="<%response.write thisclass%>" align="right"><%response.write FormatNumber(rsCommon("Average"),2)%></td>
				<td class="<%response.write thisclass%>" align="right"><%response.write rsCommon("LowThreshold")%></td>
				<td class="<%response.write thisclass%>" align="right"><%response.write FormatNumber(rsCommon("Min"),2)%></td>
				<td class="<%response.write thisclass%>" align="right"><%response.write rsCommon("counts")%></td>
				<td class="<%response.write thisclass%>" align="right"><span class="gensmall"><%response.write note & DateAdd("s", rsCommon("LastOccur"), "01/01/1970 08:00:00") %></font></span></td>


		</tr>
<%

	      'Move to the next record in the database
		   	rsCommon.MoveNext
		
		'Loop back round   	
		Next
	End If
End If
rsCommon.Close


	%>
</Table>
<p align=right>
	
 <a href="javascript:history.go(-1)">[Back]</a>
</p>
<HR>
<table width="500">
<%
	
strSQL = " SELECT d.value, count(*) as counts, max(d.Time) as 'LastOccur' FROM QDB.dbo.DataHeader h , qdb.dbo.data d " & _
				"where d.dataid=h.dataid and h.dataid ='" & strdataid & "' and d.value > '"& average &"'" & _
				" group by d.value, h.legend order by d.value desc "

						lasttime = DateDiff("s", "01/01/1970 08:00:00", NOW() )- (3600) ' msg in last hour

	
'Set the cursor type property of the record set to dynamic so we can naviagate through the record set
rsCommon.CursorType = 3
'Query the database
rsCommon.Open strSQL, adoCon
If rsCommon.EOF Then
%>
<tr>
	<td class="catBottom" colspan="8" align="center">		No Record Above Average [<%response.write average%>]. Try again Later....

</td>
</tr>
<%
Else
	
	If NOT rsCommon.EOF Then
%>
<tr>
	<th colspan="8">Above Average [<%response.write average%>] List Detail</th>
</tr>
<tr>
		<th> No.</th>
	<th >Value</th>
	<th>Counts</th>
	<th>Last Occur</th>
	
	<th>SubTotal</th>
</tr>

<%
			total = 0
			toptotal = 0
			detaildata = ""
			For intRecordLoopCounter = 1 to rsCommon.RecordCount
			If rsCommon.EOF Then Exit For

			If rsCommon("value") > topthreshold Then
					value = "<font color = red ><b>" & rsCommon("value") & "</font>"
					toptotal = toptotal + rsCommon("counts")
				else
					value = rsCommon("value")
			End If  
			
			total = total+ rsCommon("counts")
	
			if(intRecordLoopCounter mod 2) Then
				thisclass="row1"
			Else
				thisclass="row2"
			End If

			if total < (totalcounts* 0.03) Then 
					print_total =  "<font color=red>" & total & "</font>"
			else
					print_total =  total 
			End If

			'highlight 
			if (rsCommon("LastOccur") > lasttime) Then
				note = "<font color = red> "
			else
				note = "<font color=black> "
			end if 
				
		detaildata = detaildata & _ 
		"<tr>" &_
		"		<td class='" & thisclass & "' align=right>" & intRecordLoopCounter & ".</td>" &_
		"		<td class='" & thisclass & "' align='right'>" & value & "</td>" &_
		"		<td class='" & thisclass & "' align='right'>" & rsCommon("counts") & "</td>" &_
		"		<td class='" & thisclass & "' align='center'> <span class='gensmall'>" & note & DateAdd("s", rsCommon("LastOccur"), "01/01/1970 08:00:00")  & "</font></span></td>" &_
		"		<td class='" & thisclass & "' align='right'>" & print_total & "</td>" &_
		"</tr>"

	      'Move to the next record in the database
		   	rsCommon.MoveNext
		
		'Loop back round   	
		Next
	End If
%>
		<tr>
				<td class="catHead" ></td>
				<td class="catHead" >Above Threshold {<%response.write topthreshold%>} Total</td>
				<td class="catHead" align="right"><font Color="red"> <b> <%response.write toptotal%></b></font></td>
				<td class="catHead"></td>
				<td class="catHead" align="right"><%response.write FormatNumber((100*toptotal)/totalcounts, 2) %>%</td>
		</tr>

		<tr>
				<td class="catHead" ></td>
				<td class="catHead" >Above Average Total</td>
				<td class="catHead" align="right"><%response.write total%></td>
				<td class="catHead"></td>
				<td class="catHead" align="right"><%response.write FormatNumber((100*total)/totalcounts, 2) %>% </td>
		</tr>
		<tr>
				<td class="catHead" ></td>
				<td class="catHead" >Under Average Total</td>
				<td class="catHead" align="right"><%response.write totalcounts - total%></td>
				<td class="catHead"></td>
				<td class="catHead" align="right"><%response.write FormatNumber((100*(totalcounts - total))/totalcounts, 2) %>% </td>
		</tr>
		
<%
	response.write detaildata
	
End If
rsCommon.Close

	%>
</Table>
</div>

	
