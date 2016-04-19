<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="URLIFrameDemo.aspx.cs" Inherits="WebApplication1.URLIFrameDemo" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml" >
<head runat="server">
    <title>Custom Report:SSRS and .Net</title>
</head>
<body>
    <asp:Literal ID="first" runat=server></asp:Literal>
    <asp:Literal ID="second" runat=server></asp:Literal>
    <form id=form2  runat=server target ="Main" >
        <asp:Label ID="Label1" runat="server" Text="Custom Report:SSRS and .Net Integration" Font-Bold="True" Font-Size="11pt"></asp:Label>
        <br />
        <br />
        <span style="font-size: 10pt">
        Name</span>
        &nbsp;<asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>&nbsp; 
        <span style="font-size: 11pt">Location</span>
        <asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>
        <span style="font-size: 11pt">
        Skill</span>
        <asp:TextBox ID="TextBox3" runat="server"></asp:TextBox>
        <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="View Report" />
        <br />
         <br />
        <span style="font-size: 11pt"><b>SSRS Report View</b> </span>
    </form>
  
    
  <IFRAME ID="Main" name="Main" height=500px width=700px runat=server />   
</body>
</html>
