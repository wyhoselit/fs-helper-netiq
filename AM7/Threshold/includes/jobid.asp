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
" where d.dataid=h.dataid and h.jobid IN ('"& strjobid &"')"&_
" group by h.MachineName,  h.jobid, h.legend,h.dataid " &_
" order by h.MachineName, h.jobid,  h.legend " 

			lasttime = DateDiff("s", "01/01/1970 08:00:00", NOW() )- (5*3600)

'Set the cursor type property of the record set to dynamic so we can naviagate through the record set
rsCommon.CursorType = 3
'Query the database
rsCommon.Open strSQL, adoCon
%>
<div align="Center">
<table width="90%">
<tr>
	<th colspan="9"> JobID [<%response.write strJobid%>] running on Machine [<%response.Write rsCommon("MachineName")%>] Data List</th>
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

If rsCommon.EOF Then
%>
<tr>
	<td class="catBottom" colspan="8" align="center">		No Record for [<%Response.Write strjobid %>]. Try again Later....

</td>
</tr>
<%
Else
	
	If NOT rsCommon.EOF Then
	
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
</div>