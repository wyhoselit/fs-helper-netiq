<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Ssrs2Pdf.aspx.cs" Inherits="Ssrs2Pdf" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Demo - Create data driven PDF from SQL Server Reporting Service (SSRS)</title>
</head>
<body>
    <div align="center">
    <img src="images/header.jpg" /><br /><br /><br />
    <form id="form1" runat="server">
    <div>
    <span>Input a text (this will be inserted into PDF report): </span><br />
    <asp:TextBox ID="TxtInput" runat="server" Width="150px" MaxLength="60" />
    <span style="color:Red">(Max 60 chars)</span><br /><br />
    <asp:Button ID="BtnPdf" runat="server" Text="Click to Create PDF (Wait for about 10 sec)" OnClick="BtnPdf_Click" />
    </div>
    </form>

    <br /><br />
    <div align="left" style="border-style:solid; border-width:1px; border-color:black; width:400px">
    (1) <b>Latest Source code and detail explaination</b> can be found at <a href="http://blog.rptea.com/post/Create-PDF-via-SQL-Server-Reporting-Service-or-Report-Viewer-Control.aspx">my blog</a>. <br /><br />
    (2) This demo's old source code and detail explaination can be found at <a href="http://www.codeproject.com/KB/reporting-services/ssrs_pdf.aspx">codeproject.com</a> <br /><br />
    (3) If you intetested on how to create PDF from  MS Report Viewer Control instead of SSRS, the demo is <a href="http://www5.rptea.com/ReportViewer2Pdf">here</a><br /><br />
    </div>
    </div>
</body>
</html>
