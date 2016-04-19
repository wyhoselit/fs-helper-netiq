<%@ language="JAVASCRIPT" %>
<%
var popupclean = 1
if(!Session("fskpilogin") )
{
Response.Redirect("s/login.asp?u=/kpi/setting.asp")
}
%>
<!--#include file="includes/util.asp" -->
<!--#include file="includes/SQL_server_connection.asp" -->
<!--#include file="includes/page_header.asp" -->


<%
	if(Session("fskpiauth") == -1){
		err_msg("No Permit user", "You have no permit to edit KPI. ")
	}
	else{

%>

 <script language= "Javascript">
 var kpiid = ""

 <%
	if(""+Request.QueryString("kpiid") !="undefined") {
		%>
		kpiid = '<%=Request.QueryString("kpiid")%>'
	<%
	}
%>
x=(typeof(window.onload)!='function')?function(){;}:window.onload;
window.onload=function(){

getKPI();
getKS();
}

document.title += " - KPI Setting"
</script>
	<script src="js/get_ks.js"></script>
<%
if (""+Request.Form("Submit") != "undefined")
{
	kpiid = Request.Form("kpiid")
	var sf = savekpi();
	
}
var nav = "<table width='100%'><tr><td class=catHead>"
nav += "<span class=grey>>> <a href='kpi.asp' class=nav>IT service reports</a>"
nav += " >> <a href='gsetting.asp' class=nav>Group Setting</a>"
nav += " >></span>"
nav += "</td></tr></table>"

%>
<%
	if(""+Request.Form("kpiid") !="undefined") {
		if(sf) 
		{
		%>
		<tr>
			<td class=thTop colspan =3 height=25><font  class=maintitle>
			KPI "<%=Request.Form("name")%>" have been saved. 
						<a href="javascript:popupkpi('<%=Request.Form("kpiid")%>')" class=nav>View in External window.</a>
			</font>
			</td> </tr>
		<%
		Response.Redirect("setting.asp?kpiid="+kpiid+"&saved=1&name="+Request.Form("name"))
		}
	}
%>


<style type="text/css">@import url(js/jscalendar/calendar-win2k-1.css);</style>
<script type="text/javascript" src="js/jscalendar/calendar.js"></script>
<script type="text/javascript" src="js/jscalendar/lang/calendar-en.js"></script>
<script type="text/javascript" src="js/jscalendar/calendar-setup.js"></script>
<script type="text/javascript" src="js/colorpicker.js"></script>
<link rel="stylesheet" href="css/colorPicker.css" type="text/css"></link>
<%=nav%>
<div align=center>
<form method="post" action="setting.asp" name="setting" onsubmit="return checkForm()">

<table width="900">
	
	<tr>
			<th colspan ='2'> KPI Setting </th>
	</tr>
	<%
	if(""+Request.QueryString("saved") != "undefined")
	{
	%>
		<tr>
			<td class=thTop colspan =3 height=25><font  class=maintitle>
			KPI <%=Request.QueryString("name")%> have been saved. <BR> <a href="javascript:popupkpi('<%=""+Request.QueryString("kpiid")%>')" class=nav>View in External window.</a>
			</font>
			</td> </tr>
	<%
	}
	%>

	<tr>
			<td class="catleft"><span class=genmed>Select KPI</span></td>
			<td class="row2">
				<select name= "kpiid"  STYLE="width: 350px" onchange=getKPIdata(this.value)>
				<option value="newkpi">Add New KPI</option>
				</select>
			<input type="button" name = "popkpi"  value ='View' onclick="popupkpi(setting.kpiid.value)" disabled>
			<input type="button" name = "dkpi"  value ='Delete KPI' onclick="deletekpi(setting.kpiid.value, setting.kpiid.options[setting.kpiid.selectedIndex].text )"  disabled>
			</td>
	</tr>
	<tr><th colspan=2 align=left>Define KPI</th></tr>
	<tr>
			<td class="catLeft"><span class=genmed>KPI name</span></td>
			<td class="row3"><input type="text" name="name" size="30" value="" ></td>
	</tr>

	<tr>
			<td class="catLeft"><span class=genmed>KPI Title</span></td>
			<td class="row3"><input type="text" name="title" size="50" value="" ></td>
	</tr>
	<tr><th colspan=2 align=left>Date Filter</th></tr>
	<tr>
			<td class="catLeft"><span class=genmed>From</span></td>
			<td class="row2">
			<label for="dfrom_b"><input type="text" id=id_dfrom name="dfrom"  value="" size="15" readonly style='font-size:12px' ondblclick="this.value =''"></label>
			<input type="button" id="dfrom_b" value="...">
<script type="text/javascript">
  Calendar.setup(
    {
      inputField  : "id_dfrom",         // ID of the input field
      ifFormat    : "%Y/%m/%d",    // the date format
      button      : "dfrom_b"       // ID of the button
    }
  );
</script>


			</td>
	</tr>
	<tr>
			<td class="catLeft"><span class=genmed>To</span></td>
			<td class="row3">
			<label for="dto_b">
			<input type="text" id=id_dto name="dto"  value="" size="15" readonly style='font-size:12px' ondblclick="this.value =''"></label>
			<input type="button" id="dto_b" value="...">
<script type="text/javascript">
  Calendar.setup(
    {
      inputField  : "id_dto",         // ID of the input field
      ifFormat    : "%Y/%m/%d",    // the date format
      button      : "dto_b"       // ID of the button
    }
  );
</script>
</td>
	</tr>


	<tr><th colspan=2 align=left>Defined Value</th></tr>
	<tr>
			<td class="catLeft"><span class=genmed>Formula Value </span></td>
			<td class="row2"><input type="text" name="formula" size="20" value="V" ><span class=grey>V represent value. V*100 = value * 100</span></td>
	</tr>
	<tr>
			<td class="catLeft"><span class=genmed>Unit </span></td>
			<td class="row2"><input type="text" name="unit" size="5" value="%" ></td>
	</tr>	
	<tr>
			<td class="row1"><span class=genmed>Color Value</span><BR /> <span class=grey>Double Click for edit</span></td>
			<td class="row3"><span class=gensmall>From <input type="text" name="colorfrom" size="4"  onchange="checkfromto();"></span>
			<span class=gensmall>To <input type="text" name="colorto" size="4" value=""  onchange="checkfromto();"></span>
			
<input name="samplecolor" size="7" 
onclick="startColorPicker(this)" onChange="maskedHex(this);addcolor();">

			<input type="button" name="addcolorbt" value="Add" onclick="addcolor()" >
			<BR />
			<select name="labelcolor" size=2 style="width:150px;" onDblclick="coloredit(this.value)">
				<option value=",80,#FF0000">,80,#FF0000</option>
				<option value="80,99,#FF7300">80,99,#FF7300</option>
				</select>
			</td>
	</tr>
	<tr><th colspan=2 align=left>Defined KHI Report</th></tr>
	<tr>
			<td class="catLeft"><span class=genmed>Select Columns</span></td>
			<td class="catRight"><span class=gensmall>
			<input type="checkbox" name="viewAvg" value="1" checked> Average &nbsp;
			<input type="checkbox" name="viewSample" value="1"> Sample &nbsp;
			<input type="checkbox" name="viewEvent" value="1" > Events &nbsp;
			<input type="checkbox" name="viewUptimes" value="1"> Uptimes &nbsp;
			
			</span></td>
	</tr>
	<tr>
			<td class="catLeft"><span class=genmed>Top x </span></td>
			<td class="row2"><input type="text" name="top" size="5" value="" ></td>
	</tr>	
	<tr><th colspan=2 align=left>Defined KHI Filter</th></tr>
	<tr>
		<td class="row1" valign=top>
		<table width=100%><tr><td>
		<span class=genmed>KS list</span>
		<td></tr>
		<tr><td align=right>
			<input type="button" value="add" onclick="add('ks')">
			<BR /><input type="button" value="add all" onclick="addall('ks')">
			<BR /><input type="button" value="add wildcard" onclick="like('ks')">
			</td>
			</tr>
			<tr><td>
			<span class=nav>using %,_,[],[^] </span><a href="http://msdn2.microsoft.com/en-us/library/ms179859.aspx" target="_new" class=nav>pattern</a>
			</td></tr></table>
		</td>
		<td class="row3">
		<div STYLE="width:450px; overflow-x:auto; overflow: -moz-scrollbars-horizontal;">
		<select name = "ks" size=7  onChange="getDS(this.value)" onDblclick="addks()"  MULTIPLE></SELECT>
		</div></td>
	</tr>
	<tr>
		<td class="row2" valign=top>
				<table width=100%><tr><td><span class=genmed>Legend list</span>
			<td></tr>
			<tr><td align=right>
			<input type="button" value="add" onclick="add('ds')">
			<BR /><input type="button" value="add all" onclick="addall('ds')">
			<BR /><input type="button" value="add wildcard" onclick="like('ds')">
			</td>
			</tr>
			<tr><td><span class=nav>using %,_,[],[^] </span><a href="http://msdn2.microsoft.com/en-us/library/ms179859.aspx" target="_new" class=nav>pattern</a>
			</td></tr></table>
		</td>
		<td class="row1">
		<div STYLE="width:450px; overflow-x:auto; overflow: -moz-scrollbars-horizontal;">
		<select name = "ds" size=7  MULTIPLE onDblclick=addds() onClick="labelss.value=this.value;servers.value=this.value" ><option />
		</SELECT>
		</div>
		</td>
	</tr>
		<tr><th colspan=2 align=left>Defined KHI Name and Server</th></tr>
	<tr>
			<td class="row1"><span class=genmed>Legend Replace </span><BR><span class=gensmall>
			Tips: Replace with (.*)<BR />
			(can use <a href="http://msdn2.microsoft.com/en-us/library/1400241x.aspx" target="_new">Regular Expression</a>)</span></td>
			<td class="row3">
			<input type="text" name="labelss" size="20" value="" ><span class=gensmall> replace with </span>
			<input type="text" name="labelsr" size="20" value="" >
			<input type="button" value="add" onclick="addlabels()"> <BR />
			<div STYLE="width:450px; overflow-x:auto; overflow: -moz-scrollbars-horizontal;">
		<select name = "labels" size=2 onDblclick=editlabels(this.value) >
		<option value="[PingMachine (.*?)@(.*)],[$1-$2]">[PingMachine (.*?)@(.*)],[$1-$2]</option>
		</SELECT>
		
			</td>
	</tr>
	<tr>
			<td class="row2"><span class=genmed>Server</span><BR /><span class=gensmall>Tips: Replace with (.*)<BR />(can use <a href="http://msdn2.microsoft.com/en-us/library/1400241x.aspx" target="_new">Regular Expression</a>)</span></td>
			<td class="row1">
			<input type="text" name="servers" size="20" value="" ><span class=gensmall> replace with </span>
			<input type="text" name="serverr" size="20" value="" >
			<input type="button" value="add" onclick="addserver()"> <BR />
			<div STYLE="width:450px; overflow-x:auto; overflow: -moz-scrollbars-horizontal;">
		<select name = "server" size=2 onDblclick=editserver(this.value) >
		<option value="[.*@(.*)],[$1]">[.*@(.*)],[$1]</option>
		</SELECT>
		
			</td>
	</tr>
	<tr>
			<td  colspan=2 class="catHead"><span class=genmed>Filter</span></td>
	</tr>
	<tr>
			<td class="row1" colspan=2><input type="button" value="Delete" onclick="d()"> 
			<input type="button" value="Mark" onclick="mark()"> 
			<input type="button" value="UnMark" onclick="unmark()">
			<input type="button" value="set NOT" onclick="setnot('n')">
			<input type="button" value = "set YES" onclick="setnot('y')">
			<input type="button" value="Clear" onclick="clearlist()"> 
			<BR />
			<div style="">
			<div STYLE="width:650px; overflow-x:auto; overflow: -moz-scrollbars-horizontal;">
			<select name = "filters" size=10  MULTIPLE onDblClick=d()></SELECT>
			
			</td>
	</tr>
<tr>
		<td colspan="2" align="Center" class="catBottom" > 
		<input type="hidden" name ="clist" value="">
		<input type="hidden" name ="llist" value="">
		<input type="hidden" name ="mlist" value="">
		<input type="hidden" name ="flist" value="">

		<input type="submit" name="Submit" value="Save" > </td>
</tr>
	
</table>
</div>
<%=nav%>
</form>
</body>
<%}%>