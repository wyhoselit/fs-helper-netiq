<%@ language="JAVASCRIPT" %>
<!--#include file="includes/util.asp" -->
<!--#include file="includes/SQL_server_connection.asp" -->

<%
//Declare variables
var rsCommon			//Holds the common recordset
var intRecordLoopCounter


//Intialise the ADO recordset object
rsCommon = Server.CreateObject("ADODB.Recordset")


//Buffer the response
Response.Buffer = true


Response.expires=-1
Response.contenttype="text/xml"

strSQL="SELECT distinct [KPName] FROM [DataHeader] order by kpname "


rsCommon.Open (strSQL, adoCon)
		Response.write("<?xml version='1.0' encoding='big5'?>")
		Response.write("<ks>");

	
	while(!rsCommon.EOF )
	{
		Response.write("<name>" + rsCommon("KPName") + "</name>");
		 //Move to the next record in the database
		 rsCommon.MoveNext
			
	}

	Response.write("</ks>");
%>