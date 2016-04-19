<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ReportViewer2Pdf.aspx.cs" Inherits="ReportViewer2Pdf" %>
<%@ Register assembly="Microsoft.ReportViewer.WebForms, Version=10.0.0.0, Culture=neutral, PublicKeyToken=b03f5f7f11d50a3a" namespace="Microsoft.Reporting.WebForms" tagprefix="rsweb" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Demo - Create data driven PDF from Microsoft Report Viewer Control</title>
</head>
<body>
    <div align="center">
    <img alt="logo" src="images/RptVrHeader.jpg" /><br /><br /><br />
    <form id="form2" runat="server">
    <div>
    <span>Input a text (this will be inserted into PDF report): </span><br />
    <asp:TextBox ID="TxtInput" runat="server" Width="150px" MaxLength="60" />
    <span style="color:Red">(Max 60 chars)</span><br /><br />
    <asp:Button ID="BtnPdf" runat="server" Text="Click to Create PDF (Wait for about 10 sec)" OnClick="BtnPdf_Click" />
    
    <asp:Panel ID="PnlRptVr" runat="server" Visible="false"><rsweb:ReportViewer ID="RptVr" runat="server"/></asp:Panel>
    </div>
    </form>

    <br /><br />
    <div align="left" style="border-style:solid; border-width:1px; border-color:black; width:400px">
    <b>Note:</b><br />
    (1) <b>Latest Source code and detail explaination</b> can be found at <a href="http://blog.rptea.com/post/Create-PDF-via-SQL-Server-Reporting-Service-or-Report-Viewer-Control.aspx">my blog</a>. <br /><br />
    (2) If you intetested on how to create PDF from  SQL server Reporting Service instead of Report Viewer Control, the demo is <a href="http://www5.rptea.com/rspdf">here</a><br /><br />
    </div>
    </div>
</body>

</html>
