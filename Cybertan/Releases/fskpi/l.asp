<%@ language="JAVASCRIPT" %>
<%var popupclean = 1%>
<!--#include file="includes/SQL_server_connection.asp" -->
<!--#include file="includes/util.asp" -->
<!--#include file="includes/page_header.asp" -->

 <script src="js/util.js"></script>
<%
//Declare variables
var adoCon 			//Database Connection Variable
var rsCommon			//Holds the common recordset
var strCon			//Holds the Database driver and the path and name of the database
var strSQL			//Holds the SQL query for the database
var strDbPathAndName		//Holds the database path and name
var intRecordLoopCounter
var cat

rd = (""+Request.QueryString("d")!= "undefined") ? Request.QueryString("d") : 0;
fd = (""+Request.Form("l") != "undefined")?Request.Form("d") :0;

var d = (fd == 0) ? rd: fd ;

//bom = "\xef\xbb\xbf"
//response.write "Content-type: text/html\n\n"
//response.write bom

%>

<%

//Intialise the ADO recordset object
rsCommon = Server.CreateObject("ADODB.Recordset")


//Buffer the response
Response.Buffer = true
%>




<!--#include file="includes/list.asp"-->

<%

//response.write EncodeUTF8(NOW())

rsCommon = null	
adoCon.Close()
adoCon = null

%>
</body>
