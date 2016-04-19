<%@ language="JAVASCRIPT" %>
<%Server.ScriptTimeout =2147483647 %>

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
			
	
<%//=Server.ScriptTimeout%>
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
	+" >> <a href='kpi.asp?db="+db+"' class=nav>IT service reports</a> "+kpidb
nav +=  (y.length>0 && m.length>0)? ( " >> <a href='kpi.asp?g="+gID+"&db="+db+"' class=nav>Yearly Report</a>") :''
nav +=  " >> <a href='jobstatus.asp?g="+gID +"' class=nav>Jobs Status</a>"

nav += " >></span>"



nav += "</td></tr></table>"
var graphic = "";
Response.write(nav);
if(gID.length > 0 )
{

	
	if(y.length>0 && m.length>0)
	{

		thism = 0+m -1

			print_KPI_monthly();

	}
	else
	{

		print_KPI_yearly()
	}
	if(error == 0 ){
//Response.write(data["llist"].join(",") + "<HR>");
//Response.write(data["mlist"].join(",")+ "<HR>");
	}
}
else
{
	//default list all group status
	
	Grouplist();
	if(y.length>0 && m.length>0)
	{
		//Response.write(nav);
		thism = 0+m -1
		doctitle = "IT Services KPI Report for "+y+"-"+gsMonthNames[thism]
			Response.write("<h1>"
							+ doctitle
							+"</h1>")
			print_group_monthly();
		//Response.write(nav);
	}else
	{
		doctitle = "IT Services KPI Report"
		if(db.length > 0 )
		{
			doctitle += " for " + db
		}
		Response.write("<h1>"+doctitle+"</h1>")
		print_group_yearly();
	}
	

}
Response.write(nav);
adoCon.Close()
adoCon = null

var today = new Date();


%>
		<script type="text/javascript">
		document.title = "<%=doctitle%>"
		
			/**
			 * Wait till dom's finished loading.
			 */
			document.observe('dom:loaded', function(){
<%=graphic%>
			});
		</script>
	
		
<div align=right>
<span class=grey><%=today.format('yyyy-mm-dd')%></span>
</div>

	

</body>