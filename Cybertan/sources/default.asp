<%@ language="JAVASCRIPT" %>

<%
var u = ""+Request.ServerVariables("REMOTE_USER")

if(!Session("fskpilogin") && u.length > 1 )
{
	Response.Redirect("s/login.asp")
}
else
{
	Response.Redirect("kpi.asp")
}

%>