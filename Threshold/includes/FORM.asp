


<form method="post" action="default.asp">


<div align="Center">
<table width="500">
	
	<tr>
			<th colspan ='2'> AM Data Browser For Threshold</th>
	</tr>

	<tr>
		<td align="Right">Machine Name : </td>
		<td>
<%
'MachineList


strSQL = "select MachineName From dbo.DataHeader Group BY MachineName order by MachineName"

'Set the cursor type property of the record set to dynamic so we can naviagate through the record set
rsCommon.CursorType = 3
'Query the database
rsCommon.Open strSQL, adoCon
If rsCommon.EOF Then
		Response.Write "No Machine had been record. Try again Later...."
Else
	
	If NOT rsCommon.EOF Then
	
	%>
		<Select name=Machinename>
		<option>[SELECT]</option>
	<%
		For intRecordLoopCounter = 1 to rsCommon.RecordCount
			If rsCommon.EOF Then Exit For
	%>
				<option <%if(strMachineName=rsCommon("MachineName") ) Then Response.Write "SELECTED" End IF%> > <% Response.Write rsCommon("MachineName")%> </option>
	
			
	<%
	      'Move to the next record in the database
		   	rsCommon.MoveNext
		
		'Loop back round   	
		Next
	%>
		</select>
	<%
	End If
End If
rsCommon.Close
%>

</td>
</tr>

<tr>
		<td align="right">JobID: </td>
		<td> <input type="text" name="jobid" size="5"> </td>
</tr>
<tr>
		<td colspan="2" align="Center" class="catBottom" > <input type="submit" name="Submit" value="GO" > </td>
</tr>

</table>

</div>
</form>
