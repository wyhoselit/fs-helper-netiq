<%@ language="JAVASCRIPT" %>


<!--#include file="includes/util.asp" -->
<!--#include file="includes/SQL_server_connection.asp" -->
<!--#include file="includes/page_header.asp" -->

<a name="top">
 <script src="js/ajax.js"></script>
  <script src="js/util.js"></script>
	<script type='text/javascript' src='js/common.js'></script>
	<script type='text/javascript' src='js/css.js'></script>

<%

Response.contenttype="text/html;charset=Big5"

//Declare variables
var intRecordLoopCounter
var cat,sort

kpiID = ""+Request.QueryString("k");
sort = ""+Request.QueryString("s");
gID=""+Request.QueryString("g");
gname=""+Request.QueryString("gname");


kpiID = (kpiID == "undefined") ? "" : kpiID;
sort = (sort == "undefined") ? "" : sort;
gID = (gID == "undefined") ? "" : gID;
gname = (gname == "undefined") ? gID : gname;
year = ""+Request.QueryString("year");
y = ""+Request.QueryString("y");
m = ""+Request.QueryString("m");
//year = (year == "undefined") ? "": year;
if(year == "undefined")
{
	year = ""
	dyt = new Date();
	dyf = new Date();
	dyf.setMonth(-8);
	dyf= dyf.format("yyyy/mm/01")
	dyt = dyt.format("yyyy/mm/dd")
	dbd_print("dyt="+dyt+ ":: dyf="+dyf)
}

y = (y == "undefined") ? "" : y;
m = (m == "undefined") ? "" : m;
%>


<%
//Buffer the response
Response.Buffer = true
var nav = "<table width='100%'><tr><td class=menunav>"
nav += "<span class=grey>>> <a href='kpi.asp?db="+db+"' class=nav>IT service reports</a> "+kpidb
if(gID.length>0)
nav += " >> <a href='kpi.asp?g="+gID+"&db="+db+"' class=nav>"+gname +"</a>"
nav += " >></span>"
nav += "</td></tr></table>"
Response.write(nav);

if(kpiID.length > 0  )
{

	var data = new Object();
	var error = 0;
	
		var label_color;
		var viewAvg =1;
		var viewSample=0;
		var viewEvent=0;
		var viewUptimes=0;
		var dfrom = "";
		var dto = "";
		var allavg = "";
		var title = "";
		var name = "";
	getKHI(kpiID);
	if(error == 0 ){
//Response.write(data["llist"].join(",") + "<HR>");
//Response.write(data["mlist"].join(",")+ "<HR>");
		if(viewEvent)
		getEvents();
		if(viewUptimes)
		getUptimes();
		printKHIList();
	}
}
adoCon.Close()
adoCon = null
Response.write(nav);

var today = new Date();

%>

<div align=right>
<span class=grey><%=today.format('yyyy-mm-dd')%></span>
</div>

	

		<script type="text/javascript" src="js/tablekit/scriptaculous/lib/prototype.js"></script>
		<script type="text/javascript" src="js/tablekit/fabtabulous.js"></script>
		<script type="text/javascript" src="js/tablekit/fastinit.js"></script>
		<script type="text/javascript" src="js/tablekit/tablekit.js"></script>

</body>