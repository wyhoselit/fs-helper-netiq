<!-- #include File="Resources.inc" -->
<!--#include File="adofunctions.inc" -->
<!--#include File="netiqole.inc" -->
<!--#include File="sqlquery.inc" -->
<!--#include File="cachedrecordset.inc" -->
<!--#include File="navigationbar.inc" -->
<!--#include File="GenericFunctions.inc" -->
<!--#include File="HelpContext.inc" -->
<!--#include File="xml.inc" -->
<%
	szComputer = Request("Computer")
	
Function CheckLoginStatusAV()
	Dim oRecordset, bExit
	bExit = False
	If CInt(Session("loginStatus")) = 0 Then
		Session.abandon
		bExit = True
	End if
	if bExit = False Then
' check that the current repository is valid just in case a different user
' erased this registered repository, or the repository was uninstalled
		Set oRecordset = GetUncachedRecordset("SELECT 1")
		if TypeName(oRecordset) = "Nothing" Then
' respository doesn't exist, log off
			bExit = True
		Else
			oRecordset.Close
		End if
	End if
	if bExit Then
%>
<SCRIPT LANGUAGE="javascript">
//	window.open("Login.asp");
window.location="avloginhandler.asp?computer=<%=szComputer%>&Machine=<%=Request("s")%>&Database=<%=Request("db")%>&use_windows_authentication=1" ;
</SCRIPT>
<%
		Response.End
	End if
End Function


'Session("NTAuthentication") = True
CheckLoginStatusAV

Dim szUser, g_szRows
szTitle = SC_NETIQ_APPMANAGER_OPERATOR_WEB_CONSOLE & " " & SC_ON & " \\" & Session("QDB_RuntimeMachineName") & "\" & Session("QDB_RuntimeDatabase") & " (" & szUser & ")"
	g_szRows = "88, *, 0"
	


	szFilterName = SC_CUSTOM
	
			EventsByComputer(szComputer)

' This is used by the computer list and monitor page
Function EventsByComputer(ByVal szComputer)
		szFilterName = szComputer
		Set oXMLDOMDocument = GetXMLDOMDocument(Session("XMLEventFilterList"))
		Set oFiltersNode = GetSelectedNode(oXMLDOMDocument, "Filters")
		Set oFilterNode = GetSelectedNodeAttribute(oFiltersNode, "Filter", "Name", szFilterName)
		RemoveChildrenNodes(oFilterNode)
		'Set oStatesNode = GetSelectedNode(oFilterNode, "States")
		'AppendTag oStatesNode, "Open"
		Set oComputersNode = GetSelectedNode(oFilterNode, "Computers")
		AppendNodeWithAttribute oComputersNode, "Computer", "Name", szComputer
		Session("CurrentEventFilter") = szFilterName
		Session("XMLEventFilterList") = oXMLDOMDocument.xml
		SaveXMLEventSettings
		LoadXMLEventSettings
End Function


%>
<TITLE>
<%=szTitle%>
</TITLE>
<SCRIPT>
var g_szRequest, g_szServer, g_szRepository, g_szInput, g_nValue, g_mode, g_bQuerying, g_clientFrame;
InitVars();

function InitVars()
{
	//g_Exist = false;
	g_szRequest = "";
	g_szServer = "";
	g_szRepository = "";
	g_szInput = "";
	g_nValue = "";
	g_mode = "";
	g_bQuerying = false;
	g_clientFrame = 0; //topwindow=0, bottom=1
}


function Respond(szValue)
{
	if (g_bQuerying)
	{
//alert("Respond");
		g_nValue = parseInt(szValue);
//alert("szValue=" + szValue);
		if (g_clientFrame == 0) //topwindow
			window.topwindow.RespondTop(g_mode, g_szServer, g_szRepository, g_szInput, g_nValue);
		if (g_clientFrame == 1)  //bottom
			window.bottom.RespondBottom(g_mode, g_nValue, g_szInput);			
		if (g_clientFrame == 2) //EventListFrame or JobListFrame
			window.bottom.frames[0].RespondBottom(g_mode, g_nValue, g_szInput);
		if (g_clientFrame == 3) //EventDetailsFrame or JobDetailsFrame
			window.bottom.frames[1].RespondBottom(g_mode, g_nValue, g_szInput);
		if (g_clientFrame == 4)  //ReportTree.asp
		{	
			window.bottom.contents.Respond(g_nValue, g_szInput);			
			//alert(szValue);
		}
		InitVars();
	}
}
function ProcessExistQuery(clientFrame, mode, szRequest, szServer, szRepository, szInput)
{
	InitVars();
	g_bQuerying = true;
	g_szRequest = szRequest;
	g_mode = mode;
	g_szServer = szServer;
	g_szRepository = szRepository;
	g_szInput = szInput;
	g_clientFrame = clientFrame;
//alert("ProcessExistQuery="+szRequest);
	window.queryframe.location.replace(szRequest);
}
</SCRIPT>
<FRAMESET FRAMEBORDER="0" BORDER="YES" FRAMESPACING="0" ROWS="<%=g_szRows%>">
<FRAME NAME="topwindow" MARGINWIDTH="0" MARGINHEIGHT="0" SRC="topmenu.asp"
FRAMEBORDER="no" NORESIZE SCROLLING="no" TITLE="<%=SC_NAVIGATIONAL_FRAME%>">
<FRAME NAME="bottom" MARGINWIDTH="12" MARGINHEIGHT="0" SRC="ParentEventList.asp?SRC=TopMenu" TITLE="Event List">
<FRAME NAME="queryframe" MARGINWIDTH="0" MARGINHEIGHT="0"></FRAME>
</FRAMESET>