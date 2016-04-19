<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN">
<html dir="ltr">
<head>
<meta http-equiv="Content-Type" content="text/html;charset=big5">
<title>KPI Report</title>
	<link href="style/subSilver.css" rel="stylesheet" type="text/css" media="screen" />

<script type="text/javascript" src="js/thickbox/jquery.js"></script>
<script type="text/javascript" src="js/thickbox/thickbox.js"></script>
<script>jQuery.noConflict();</script>
<link rel="stylesheet" href="js/thickbox/thickbox.css" type="text/css" media="screen" />
</head>
<body bgcolor="#E5E5E5" text="#000000" link="#006699" vlink="#5584AA" >
<%
Server.ScriptTimeout =2147483647 //20000000
var u = ""+Request.ServerVariables("REMOTE_USER")

if(!Session("fskpilogin")  )//&& u.length > 1
{
	Response.Redirect("s/login.asp")
}

%>

<%
var error = 0;
var errmsg = "";

if(Session("fskpiview") == -1 )
{
	error = 1;
	Response.write("No Permit to view KPI Report");
	//http://www.aronson.co.il/asp2php.php
	Response.End() 
}
debug = ""+Request.QueryString("debug");
debug = (debug == "undefined" ) ? false: true;
debugdetail = ""+Request.QueryString("dbd");
debugdetail = (debugdetail == "undefined") ? false: true;

db = ""+Request.QueryString("db");
	kpidata = "data";
	kpidh = "dataHeader";
	kpigk = "group_kpi";
	kpigs = "group_setting";
	kpiks = "kpi_setting";
if(db== "undefined" || db.length ==0)
{
	db = ""
}
else
{
	kpidata = "data_"+db;
	kpidh = "dataHeader_"+db;
	kpigk = "group_kpi_"+db;
	kpigs = "group_setting_"+db;
	kpiks = "kpi_setting_"+db;
}	

if(typeof(popupclean) == "undefined")
{
var kpidb =""
getdblist();
	var smenu = ""
	if(Session("fskpiauth") == 1)
	{

	smenu += "<div class=topmenu>"
	smenu += " >> <a href='setting.asp' target='kpisetting' class=nav>KPI setting</a>"
	smenu += " >> <a href='gsetting.asp' target='kpisetting' class=nav>Group Setting</a>"
	smenu += "</div>";
	}




%>
<%=smenu%>

<%}%>