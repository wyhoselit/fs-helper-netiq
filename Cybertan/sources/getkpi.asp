<%@ language="JAVASCRIPT" %>


<!--#include file="includes/util.asp" -->
<!--#include file="includes/SQL_server_connection.asp" -->

<%
Response.expires=-1
Response.contenttype="text/xml"
var rsCommon			//Holds the common recordset
//Intialise the ADO recordset object
rsCommon = Server.CreateObject("ADODB.Recordset")


var kpiid = (""+Request.QueryString("kpiid")!= "undefined") ? Request.QueryString("kpiid") : '' ;

if(kpiid == '')
{
	getlist();
}
else
{
	getsetting(kpiid);
}
%>

<%


function getsetting(kpiid)
{
strSQL="SELECT * FROM [Kpi_setting] where kpi_id = "+kpiid


	rsCommon.Open (strSQL, adoCon)
		Response.write("<?xml version='1.0' encoding='big5'?>")
		Response.write("<kpi>");

	
	//while(!rsCommon.EOF )
	//{
	
		Response.write("<name>" + rsCommon("kpi_name") + "</name>\n");
		Response.write("<title>" + rsCommon("kpi_title") + "</title>\n");
		Response.write("<datefrom>" + rsCommon("kpi_date_from") + "</datefrom>\n");
		Response.write("<dateto>" + rsCommon("kpi_date_to") + "</dateto>\n");
		Response.write("<topx>" + rsCommon("kpi_topx") + "</topx>\n");
		Response.write("<formula>" + rsCommon("kpi_formula") + "</formula>\n");
		Response.write("<unit>" + rsCommon("kpi_unit") + "</unit>\n");
		Response.write(""+rsCommon("kpi_label_color") +"\n");
		Response.write(""+rsCommon("kpi_legend_replace")+"\n");
		Response.write("<view_avg>" + rsCommon("kpi_view_avg") + "</view_avg>\n");
		Response.write("<view_sample>" + rsCommon("kpi_view_sample") + "</view_sample>\n");
		Response.write("<view_event>" + rsCommon("kpi_view_event") + "</view_event>\n");
		Response.write("<view_sysuptime>" + rsCommon("kpi_view_sysuptime") + "</view_sysuptime>\n");
		Response.write(""+rsCommon("kpi_filter") +"\n");
		Response.write(""+rsCommon("kpi_getmachine") + "\n");
		rsCommon.MoveNext
	//}

	Response.write("</kpi>");
}


function getlist()
{
strSQL="SELECT [kpi_id],[kpi_name] FROM [Kpi_setting] order by kpi_name "


	rsCommon.Open (strSQL, adoCon)
		Response.write("<?xml version='1.0' encoding='big5'?>\n")
		Response.write("<kpi>\n");

	
	while(!rsCommon.EOF )
	{
		Response.write("<name id='"+ rsCommon("kpi_id") +"'>" + rsCommon("kpi_name") + "</name>");
		 //Move to the next record in the database
		 rsCommon.MoveNext
		
			
	}

	Response.write("</kpi>\n");
}



%>



