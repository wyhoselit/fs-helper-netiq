<!--#include file="includes/page_header.asp" -->
<a name="top">
 
	
<%
'Declare variables
Dim adoCon 			'Database Connection Variable
Dim rsCommon			'Holds the common recordset
Dim strCon			'Holds the Database driver and the path and name of the database
Dim strSQL			'Holds the SQL query for the database
Dim strDbPathAndName		'Holds the database path and name
Dim intRecordLoopCounter


%>
<!--#include file="includes/SQL_server_connection.asp" -->
<%

'Read in the details from the form
strMachineName = Request.Form("MachineName")


if Request.QueryString("jobid")="" Then
	strJobid			 = Request.Form("JobID")
else
	strJobid 			 = Request.QueryString("jobid") 
End IF

strdataid			 = Request.QueryString("dataid")


'Create database connection
'Create a connection odject
Set adoCon = Server.CreateObject("ADODB.Connection")


'Set the connection string to the database
adoCon.connectionstring = strCon

'Set an active connection to the Connection object
adoCon.Open

'Intialise the ADO recordset object
Set rsCommon = Server.CreateObject("ADODB.Recordset")


'Buffer the response
Response.Buffer = True

%>
<!--#include file="includes/FORM.asp" -->
<p align=right>	<a href="#bottom">[Bottom]</a> </p>
<%

if NOT (strdataid ="") Then

				%>
				<!--#include file="includes/dataid.asp" -->
				<%
Else

	If Not (strJobid = "") Then
				%>
				<!--#include file="includes/jobid.asp" -->
				<%
	Else
		If Not (strMachineName = "" OR strMachineName="[SELECT]")Then
				%>
				<!--#include file="includes/Machine.asp" -->
				<%
		End If
	End If	
	
End If











Set rsCommon = Nothing	
adoCon.Close
Set adoCon = Nothing





%>
<a name="bottom">
<p align="right">

 < <a href="#top">[Top]</a> |  <a href="javascript:history.go(-1)">[Back]</a> >
</p>

</body>