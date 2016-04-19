<%@ Page Language="C#" AutoEventWireup="true" CodeFile="IMQRMicro_Detail.aspx.cs" Inherits="IMQRMicro_Detail" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<script src="jquery-latest.js" type="text/javascript"></script>

<script type="text/javascript">
    function RePage(a) {
        var cn;
        var ds;
        var sd;
        var td;
        var dn;
        var ct;
        var da;
        cn = $(a).attr("cn");
        ds = $(a).attr("ds");
        sd = $(a).attr("sd");
        td = $(a).attr("td");
        dn = $(a).attr("dn");
        ct = $(a).attr("ct");
        da = $(a).attr("da");
        var obj = new Object();
        obj.cn = cn;
        obj.ds = ds;
        obj.sd = sd;
        obj.td = td;
        obj.dn = dn;
        obj.ct = ct;
        obj.da = da;
        obj.sys = "1";
        showModalDialog('IMQRRedirect.htm', obj, 'dialogWidth:1000px;dialogHeight:700px;toolbar=no;menubar=no;location=no;status=no')
    };
    
    function OpenBarCodeLink(alink)
    {
        //string hrefValue = refurl + "?FabId=" + dtTemp.Rows[0]["BarcodeSite"].ToString() + "&Type=" + sSystem + "&MaId=" + Session["MainType"] + "&sTime=" + STime + "&Par=" + Session["Compound"] + "&Lot=" + SPoint;
        var link = $(alink).attr("refurl") + "?FabId=" + $(alink).attr("FabId") + "&Type=" + $(alink).attr("Type") + "&MaId=" + $(alink).attr("MaId") + "&sTime=" + $(alink).attr("sTime") + "&Par=" + $(alink).attr("Par") + "&Lot=" + $(alink).attr("Lot") + "&DataNo=" + $(alink).attr("DataNo");
        window.open(link);
    };
</script>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>无标题页</title>
</head>
<body>
    <form id="form1" runat="server">
    <asp:Label ID="Label1" runat="server" Text=""></asp:Label>
    <asp:Label ID="Label2" runat="server" Text=""></asp:Label>
    </form>
</body>
</html>
