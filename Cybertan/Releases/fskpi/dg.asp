<%@ language="JAVASCRIPT" %>
<%
if(Session("fskpiauth") == -1){
		Response.write("You have no permit to edit Group. ")
}
else
{
%>
<!--#include file="includes/util.asp" -->
<!--#include file="includes/SQL_server_connection.asp" -->

<%
var gid = (""+Request.QueryString("gid")!= "undefined") ? Request.QueryString("gid") : '' ;
var gname = (""+Request.QueryString("gname")!= "undefined") ? Request.QueryString("gname") : '' ;

if(gid == '')
{
	Response.write("No Group SPECIFIED?");
}
else
{
	try
	{
		sql = "delete from group_kpi where group_id = "+ gid +"\n ";
		sql += "delete from group_setting where group_id = "+gid
		adoCon.Execute(sql)
		Response.Write(gname + " have Been Deleted.");
	}
	catch(e)
	{
		Response.write("SQL error \n" + e.description);
	}

}
}
%>