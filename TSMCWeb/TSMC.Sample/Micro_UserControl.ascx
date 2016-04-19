<%@ Control Language="C#" AutoEventWireup="true" CodeFile="Micro_UserControl.ascx.cs" Inherits="Micro_UserControl" %>
<script src="jquery-latest.js" type="text/javascript"></script>
<script type="text/javascript">
function RePage(a)
{
    var cn;
    var ds;
    var sd;
    var td;
    var dn;
    cn = $(a).attr("cn");
    ds= $(a).attr("ds");
    sd =$(a).attr("sd");
    td = $(a).attr("td");
    dn = $(a).attr("dn");
    var obj = new Object();
    obj.cn = cn;
    obj.ds=  ds;
    obj.sd = sd;
    obj.td = td;
    obj.dn = dn;
    obj.sys = "1";
    showModalDialog('Redirect.htm',obj,'dialogWidth:1000px;dialogHeight:700px;toolbar=no;menubar=no;location=no;status=no')
};
</script>
<asp:Label ID="Label1" runat="server" Text=""></asp:Label>
<asp:Label ID="Label2" runat="server" Text=""></asp:Label>