<!-- #include File="Resources.inc" -->
<!-- #include file="netiqole.inc" -->
<!-- #include file="GenericFunctions.inc" -->
<!-- #include File="avLogin.inc" -->

<%
'-------------------------------------------------------------------------------
' NetIQ AppManager Web Console
' Copyright (c) 1995, 1996, 1997 NetIQ Corporation. 
' All rights reserved
'-------------------------------------------------------------------------------

' Check for any previous 
If Len(Request("old")) > 0 Then
	Session("new_console") = False
else
	Session("new_console") = True
End if

strDataAction = ""
If Not IsEmpty(Request("DataAction")) Then
	strDataAction = Trim(Request("DataAction"))
End If

if strDataAction = "different" Then
	session.abandon
	Response.Cookies("AppManagerWebconsoleTracking") = ""
	Response.Redirect "Login.asp"
End if

if strDataAction = "DisplayLogoff" Then
	Session("logoff") = true
	Response.Redirect "Login.asp"
End if

if strDataAction="Logoff" then	
	session.abandon
	Response.Redirect "Login.asp?DataAction=DisplayLogoff"
end if


' if this session is still in use just skip this page
if CInt(Session("loginStatus")) = 1 then
'	Response.Redirect "netiqframe.asp"
end if

if strDataAction="LoginError" then
	szError = Session("login_error")
End if

%>

<HTML>
<HEAD>
<noscript><div style="color:red">Your browser doesn&rsquo;t support java scripting; Please enable Java permission in order to use Appmanager Web Console. Some of the functionality won&rsquo;t work correctly without JavaScript.</div></noscript>
<LINK REL="stylesheet" TYPE="text/css" HREF="StyleSheets/AMOC.css">

<TITLE><%=SC_NETIQ_APPMANAGER_OPERATOR_WEB_CONSOLE%></TITLE>
<SCRIPT LANGUAGE="JavaScript" src="js/general.js"></SCRIPT>
</HEAD>
	<BODY>
<%
' function starts here

CreateLogin Session("SingleRepository"), szError, "avloginhandler.asp"
'Response.write Session("new_console")

%>
