<%@ language="JAVASCRIPT" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN">
<html dir="ltr">
<head>
<meta http-equiv="Content-Type" content="text/html;charset=utf-8">
<title>KPI Report</title>
	<link href="../style/subSilver.css" rel="stylesheet" type="text/css" media="screen" />
</head>
<body bgcolor="#E5E5E5" text="#000000" link="#006699" vlink="#5584AA" >

<%

//try{
var url = ""+Request.QueryString("u")

if(url == "undefined") url = "";
var page = ""+Request.ServerVariables("SCRIPT_NAME");
page = page.replace("s/login.asp","")
//Response.write(page);

var u = ""+Request.ServerVariables("REMOTE_USER")
ua = u.split("\\");
var user = "";
if(ua.length > 1)
{
 domain = ua[0].toUpperCase()
 user = ua[1].toUpperCase()
}
else
{
 user = ua[0].toUpperCase()
}

if(user.length > 0 )
{
	Session("fskpilogin") = 1
}
else
{
	Session("fskpilogin") = -1
}
var fskpiauth = false
var fskpiview = false
permit = loadxml();
fskpiauth = isauth(permit);


if(fskpiauth)
{
	fskpiview = true;
Session("fskpiauth") = 1
Session("fskpiview") = 1
}
else
{
Session("fskpiauth") = -1
fskpiview = isview(permit);
if(fskpiview)
Session("fskpiview") = 1
else 
Session("fskpiview") = -1

}
if(url)
{
	if(fskpiauth)
		Response.Redirect(url)
	else
	{
		errmsg = "<div align=center><table width=800>"
		errmsg += "<tr> <th>No Permit User</th></tr>"
		errmsg += "<tr><td><font color=red> Sorry, "
		errmsg += user +" is no Permit to edit KPI/Group Setting.</font>"
		errmsg += "<HR> go to <a href='"+page+"kpi.asp'>IT KPI Report</a>"
		errmsg += "</td></tr></table>"
		Response.write(errmsg);	
	}
}
else
{
	if(fskpiview){
	Response.Redirect(page+"kpi.asp")
	}else
	{
		errmsg = "<div align=center><table width=800>"
		errmsg += "<tr> <th>No Permit User</th></tr>"
		errmsg += "<tr><td><font color=red> Sorry, "
		errmsg += user +" is no Permit to view KPI Report.</font>"
		errmsg += "<HR>"
		errmsg += "</td></tr></table>"
		Response.write(errmsg);	

	}
}
/*
}
catch(e)
{
Response.write("error:"+utf8(e.description)+" <BR>")
}
*/

function loadxml()
{

	objFSO =  new ActiveXObject("Scripting.FileSystemObject")
		strPath = Server.MapPath(Request.ServerVariables("PATH_INFO"))
		strPath = strPath.substr(0, strPath.lastIndexOf("\\"))
		strPath = strPath.substr(0, strPath.lastIndexOf("\\"))
		thisconfig = strPath+"\\config.xml"
	var xmlDoc = new ActiveXObject("Msxml2.DOMDocument.3.0");
	xmlDoc.async = false;
	xmlDoc.load(thisconfig);
	var thispermit = xmlDoc
	if (xmlDoc.parseError.errorCode != 0) {
	   var myErr = xmlDoc.parseError;
	   Response.write("You have error " + myErr.reason +"<BR>");
	}
	else
	{
		thispermit = xmlDoc.selectSingleNode("//permit");
		//Response.write(thispermit)
	}
	
	return thispermit;
}

function isauth(permit)
{
 	var a=permit.getElementsByTagName('auth');
	if(a.length > 0 )
	{
		for (i=0;i<a.length;i++)
		{
			auth = a.item(i).text 
			Response.write(auth)
			if(auth.length > 0 ){
				try{
					//http://www.experts-exchange.com/Web_Development/Web_Languages-Standards/ASP/Q_23224260.html
					objUser=GetObject("WinNT://"+auth);
					for (var e = new Enumerator(objUser.Members()); !e.atEnd(); e.moveNext())
					{
						x=e.item();
						thisname = (""+x.Name).toUpperCase()
						Response.write(thisname + "<BR>");
						if(user == thisname ){
							return true;
							break;
						}
					}
				}
				catch(err)
				{
					Response.write("Error: " + utf8(err.description)+"<BR>")
					//throw (e)
				}

			}
		}
	}
	else
	{
		//all user can edit.
		return true;
	}
	return false;
}

function isview(permit)
{
 	var v=permit.getElementsByTagName('view');
	if(v.length > 0)
	{
		for (i=0;i<v.length;i++)
		{
			view = v.item(i).text 
			if(view.length > 0 )
			{
				try{				//http://www.experts-exchange.com/Web_Development/Web_Languages-Standards/ASP/Q_23224260.html
					objUser=GetObject("WinNT://"+view);

					for (var e = new Enumerator(objUser.Members()); !e.atEnd(); e.moveNext())
					{
						x=e.item();
						thisname = (""+x.Name).toUpperCase()
						if(user == thisname ){
							return true;
							break;
						}
					}
				}
				catch(err)
				{
					Response.write("Error: " + utf8(err.description)+"<BR>")
					//throw (e)
				}
			}
		}
	}
	else
	{
		//all user can view.
		return true;
	}
	return false;
}
function   utf8(wide)   {  
      var   c;  
	  var enc2 ="";
      var   i   =   0;  
      while(i<wide.length)   {  
          c=   wide.charCodeAt(i++);
		  enc2 += String.fromCharCode(38);
		  enc2 += String.fromCharCode(35)
		  enc2 += String.fromCharCode(120)
		  enc2 += c.toString(16)
		  enc2 += String.fromCharCode(59);
	}
	return enc2
}

%>
</body>