<%@ language="JAVASCRIPT" %>
<%
var popupclean = 1
if(!Session("fskpilogin") )
{
Response.Redirect("s/login.asp?u=/kpi/gsetting.asp")
}
%>
<!--#include file="includes/util.asp" -->
<!--#include file="includes/SQL_server_connection.asp" -->
<!--#include file="includes/page_header.asp" -->

<%
	if(Session("fskpiauth") == -1){
		err_msg("No Permit user", "You have no permit to edit KPI. ")
	}else{

%>

 <script language= "Javascript">
 var kpiid = "";
 var gid = "";

<%
	if(""+Request.QueryString("gid") !="undefined") {
		%>
		gid = '<%=""+Request.QueryString("gid")%>'
	<%
	}
%>

x=(typeof(window.onload)!='function')?function(){;}:window.onload;
window.onload=function(){
getG();
getKPI('nonew');
}
document.title += " - Group Setting"
</script>
  <script src="js/get_ks.js"></script>
<%

if (""+Request.Form("Submit") != "undefined")
{
	gid = Request.Form("gid")
	var sf = saveG();
	
}
var nav = "<table width='100%'><tr><td class=catHead>"
nav += "<span class=grey>>> <a href='kpi.asp' class=nav>IT service reports</a>"
nav += " >> <a href='setting.asp' class=nav>KPI Setting</a>"
nav += " >></span>"
nav += "</td></tr></table>"

%>
<%
	if(""+Request.Form("gid") !="undefined") {
		if(sf) 
		{
		Response.Redirect("gsetting.asp?gid="+gid+"&saved=1&gname="+Request.Form("name"))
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
<form method="post" action="gsetting.asp" name="setting" onsubmit="return checkGForm()">
<div align="Center">
<table width="700">
	
	<tr>
			<th colspan ='2'> Group Setting </th>
	</tr>
	<%
	if(""+Request.QueryString("saved") != "undefined")
	{
	%>
		<tr>
			<td class=thTop colspan =3 height=25><font  class=maintitle>
			Group <%=Request.QueryString("gname")%> have been saved. <BR> <a href="javascript:popupG('<%=""+Request.QueryString("gid")%>')" class=nav>View in External window.</a>
			</font>
			</td> </tr>
	<%
	}
	%>
	<tr>
			<td class="row1" width=50%><span class=genmed>Select Group</span></td>
			<td class="row2">
				<select name= "gid"  STYLE="width: 200px" onchange=getGdata(this.value) >
				<option value="newg">Add New Group</option>
				</select></BR>
			<input type="button" name = "popG"  value ='View Group' onclick="popupG(setting.gid.value)" disabled>
			<input type="button" name = "dg"  value ='Delete Group' onclick="deleteg(setting.gid.value, setting.gid.options[setting.gid.selectedIndex].text )"  disabled>
			</td>
	</tr>
	<tr>
			<td class="catLeft"><span class=genmed>Group Name</span></td>
			<td class="row3"><input type="text" name="name" size="30" value="" class=mainoption></td>
	</tr>
	<tr>
			<td class="catLeft"><span class=genmed>View In List</span></td>
			<td class="row3"><input type="checkbox" name="view" value="1" checked> </td>
	</tr>
	<tr>
			<td class="catLeft"><span class=genmed>Sort Weight</span></td>
			<td class="row3"><input type="text" name="gweight" size="5" value="1" ></td>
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
onclick="startColorPicker(this)" onChange="maskedHex(this)">

			<input type="button" name="addcolorbt" value="Add" onclick="addcolor()" >
			<BR />
			<select name="labelcolor" size=2 style="width:150px;" onDblclick="coloredit(this.value)" class=mainoption>
				<option value=",80,#FF0000">,80,#FF0000</option>
				<option value="80,99,#FF7300">80,99,#FF7300</option>
			</select>
			</td>
	</tr>
	<tr>
			<td class="row2"><span class=genmed>KPI Target</span><BR /> <span class=grey>Double Click for edit</span></td>
			<td class="row3"><span class=gensmall>Year <input type="text" name="kt_year" size="4" ></span>
			<span class=gensmall>Target<input type="text" name="kt_value" size="4" value=""></span>
			<input type="button" name="addkt" value="Add" onclick="kt_add()" >
			<BR />
			<select name="kpi_target" size=2 style="width:150px;" onDblclick="kt_edit(this.value)">
			<%
				today = new Date();
			%>
			<option value="<%=today.getYear()%>,99"><%=today.getYear()%>,99</option>
			</select>
			</td>
	</tr>
	<tr>
			<td class="row3" valign=top>
				<table id="KPIList" width="100%">
				    <tr>
					  <td align=center class="catHead">KPI name</td>
						    		<td align=center class="catHead">Weight</td>
						    		<td align=center class="catHead"><input name="deleteallkpi" type="button" value="X" disabled onClick="DAllkpi()"></td>
				    </tr>
				</table>
				<table width="100%">
				<tr>
					<td class=catBottom><span class=genmed>Total</span></td>
					<td  class=catBottom align=right><input type=text value=0 name=wtotal size=3 disabled></td>
					<td class=catBottom>&nbsp;&nbsp;&nbsp;</td>
				</tr>
				</table>
			</td>
			<td class="row2"  valign=top>
			<input type="button" name = "addkpi"  value ='Add KPI' onclick="addKPIselect()"  disabled>
			<input type="button" name = "popkpi"  value ='View KPI' onclick="popupkpi(setting.kpiid.value)" disabled>
			<input type="button" name = "dkpi"  value ='Delete KPI' onclick="deletekpi(setting.kpiid.value, setting.kpiid.options[setting.kpiid.selectedIndex].text )"  disabled>
<BR />
				<select name= "kpiid" size=10 STYLE="width: 350px" multiple onClick="addkpi.disabled = popkpi.disabled = dkpi.disabled = false" onDblClick=addKPI(setting.kpiid.value,setting.kpiid.options[setting.kpiid.selectedIndex].text,0)>
				</select>
			</td>
	</tr>
<tr>
		<td colspan="2" align="Center" class="catBottom" > 
		<input type="hidden" name ="clist" value="">
		<input type="hidden" name ="ktlist" value="">
		<input type="hidden" name ="kpilist" value="">

		<input type="submit" name="Submit" value="Save" disabled> </td>
</tr>
	
</table>
</div>

<%=nav%>
</form>
<%}%>
</body>