<%@ language="JAVASCRIPT" %>
<% var popupclean = 1 %>
<!--#include file="includes/util.asp" -->
<!--#include file="includes/SQL_server_connection.asp" -->
<!--#include file="includes/page_header.asp" -->
<a name="top">
 <script src="js/ajax.js"></script>
  <script src="js/util.js"></script>
	<script type='text/javascript' src='js/common.js'></script>
	<script type='text/javascript' src='js/css.js'></script>
	<script type='text/javascript' src='js/standardista-table-sorting.js'></script>

		<!--[if IE]><script type="text/javascript" src="js/flotr/lib/excanvas.js"></script><![endif]-->
		<script type="text/javascript" src="js/flotr/lib/prototype-1.6.0.2.js"></script>
		<script type="text/javascript" src="js/flotr/flotr-0.1.0alpha.js"></script>
			
<script language="JavaScript1.2">
<!--
function refresh()
{
    //  This version of the refresh function will be invoked
    //  for browsers that support JavaScript version 1.2
    //
    
    //  The argument to the location.reload function determines
    //  if the browser should retrieve the document from the
    //  web-server.  In our example all we need to do is cause
    //  the JavaScript block in the document body to be
    //  re-evaluated.  If we needed to pull the document from
    //  the web-server again (such as where the document contents
    //  change dynamically) we would pass the argument as 'true'.
    //  
    window.location.reload( false );
}
setInterval('location.reload();',"60000"); //units are milliseconds
//-->
</script>

	
<%
Response.contenttype="text/html;charset=Big5"

//Declare variables
var adoCon 			//Database Connection Variable
var rsCommon			//Holds the common recordset
var strCon			//Holds the Database driver and the path and name of the database
var strSQL			//Holds the SQL query for the database
var strDbPathAndName		//Holds the database path and name
var intRecordLoopCounter
var cat,sort
var doctitle = "";

gID = ""+Request.QueryString("g");
if(/.*,.*/.test(gID)) gID = gID.replace(/(.*?),.*/,"$1")
sort = ""+Request.QueryString("s");
year = ""+Request.QueryString("year");
y = ""+Request.QueryString("y");
m = ""+Request.QueryString("m");

gID = (gID == "undefined") ? "" : gID;
sort = (sort == "undefined") ? "" : sort;
var today = new Date();
if(db.length == 0 )
{
	year = ""
	dyt = new Date();
	dyf = new Date();
	dyf.setMonth(-8);
	dyf= dyf.format("yyyy/mm/01")
	dyt = dyt.format("yyyy/mm/dd")
	dbd_print("dyt="+dyt+ ":: dyf="+dyf)
}
else
{
	year = db
//	dyf= db+"/1/1";
//	dyt = db+"/12/1";
}
y = (y == "undefined") ? "" : y;
m = (m == "undefined") ? "" : m;

%>


<%
//Buffer the response
Response.Buffer = true
var data = new Object();
var mlist = "";
var weeknolist = "";
var wdlist = "";

var kpiurl = "kpi.asp?z=1"
if(year) kpiurl += "&year="+year
if(db) kpiurl += "&db="+db
if(y) kpiurl += "&y="+y
if(m) kpiurl += "&m="+m
if(gID) kpiurl += "&g="+gID
var khiurl = "khi.asp?z=1"
if(db) khiurl += "&db="+db
if(year) khiurl += "&year="+year
if(y) khiurl += "&y="+y
if(m) khiurl += "&m="+m


var nav = "<table width='100%'><tr><td class=menunav>"
nav += "<span class=grey>"
	+" >> <a href='kpi.asp?db="+db+"' class=nav>IT service reports</a> "
nav += " >> <input type=button onClick=refresh() value='Reload'></span>"
nav += "</td></tr></table>"
var graphic = "";
Response.write(nav);
getJoblist()
print_group_status();
Response.write(nav);
adoCon.Close()
adoCon = null

var today = new Date();


%>

		
<div align=right>
<span class=grey>@<%=today.format('yyyy-mm-dd hhh:nn')%></span>
</div>

	

</body>