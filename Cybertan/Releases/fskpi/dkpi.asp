<%@ language="JAVASCRIPT" %>
<%
if(Session("fskpiauth") == -1){
		Response.write("You have no permit to edit KPI. ")
}
else
{
%>
<!--#include file="includes/util.asp" -->
<!--#include file="includes/SQL_server_connection.asp" -->

<%
var k = (""+Request.QueryString("k")!= "undefined") ? Request.QueryString("k") : '' ;
var kname = (""+Request.QueryString("kname")!= "undefined") ? Request.QueryString("kname") : '' ;

if(k == '')
{
	Response.write("No KPI SPECIFIED?");
}
else
{
	try
	{
		sql = "select count(*) as total from [group_kpi] where kpi_id = "+ k
		grs = Server.CreateObject("ADODB.Recordset");
		grs.Open(sql , adoCon)
		var total = 0
		if( !grs.EOF ){
			total = 0+grs("total")
		}
		if(total < 1)
		{
			q = "delete from kpi_setting where kpi_id = " + k
			adoCon.Execute(q);
			Response.write(kname+" have been deleted.");
		}
		else
		{
			err = "Some Groups is using this kpi - " + kname
			Response.write("Can't Delete \n" + err);
		}
			//Response.write(sql);
			
	}
	catch(e)
	{
		Response.write("SQL error \n" + e);
	}

}
}
%>