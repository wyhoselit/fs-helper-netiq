<%@ language="JAVASCRIPT" %>
<!--#include file="includes/util.asp" -->
<!--#include file="includes/SQL_server_connection.asp" -->

<%
Response.expires=-1
Response.contenttype="text/xml"
var rsCommon			//Holds the common recordset
//Intialise the ADO recordset object
rsCommon = Server.CreateObject("ADODB.Recordset")


var gid = (""+Request.QueryString("gid")!= "undefined") ? Request.QueryString("gid") : '' ;

if(gid == '')
{
	getlist();
}
else
{
	getsetting(gid);
}
%>

<%


function getsetting(gid)
{
strSQL="SELECT g.* ,gk.weighting, k.kpi_id, k.kpi_name FROM [group_setting] g "
		+" left join group_kpi gk on gk.group_id = g.group_id "
		+" left join kpi_setting k on k.kpi_id = gk.kpi_id "
		+" where g.group_id = "+gid

	rsCommon.Open (strSQL, adoCon)
		Response.write("<?xml version='1.0' encoding='big5'?>")
		Response.write("<g>");

	var gid = 0
	while(!rsCommon.EOF )
	{
		if(gid != rsCommon("group_id") )
		{
			Response.write("<gid>" + rsCommon("group_id") + "</gid>\n");
			Response.write("<gname>" + rsCommon("group_name") + "</gname>\n");
			Response.write("<gview>" + rsCommon("group_view") + "</gview>\n");
			Response.write("<gweight>" + rsCommon("group_weight") + "</gweight>\n");
			if(""+ rsCommon("group_unit") != "null")
			Response.write("<gunit>"+ rsCommon("group_unit") +"</gunit>\n");

			Response.write(""+rsCommon("group_label_color") +"\n");

			if(""+ rsCommon("group_target") != "null")
			Response.write(""+ rsCommon("group_target") +"\n");
			
		}

		Response.write("<kpilist> \n")
		Response.write("<kpiid>" + rsCommon("kpi_id") + "</kpiid>\n");
		Response.write("<kpiname>" + rsCommon("kpi_name") + "</kpiname>\n");
		Response.write("<weight>" + rsCommon("weighting") + "</weight>\n");
		Response.write("</kpilist>\n")
		
		gid = rsCommon("group_id")
		rsCommon.MoveNext
	}
	
	Response.write("</g>");
}


function getlist()
{
strSQL="SELECT [group_id],[group_name] FROM [group_setting] order by group_weight,group_name,group_id "


	rsCommon.Open (strSQL, adoCon)
		Response.write("<?xml version='1.0' encoding='big5'?>\n")
		Response.write("<g>\n");

	
	while(!rsCommon.EOF )
	{
		Response.write("<name id='"+ rsCommon("group_id") +"'>" + rsCommon("group_name") + "</name>");
		 //Move to the next record in the database
		 rsCommon.MoveNext

	}

	Response.write("</g>\n");
}



%>



