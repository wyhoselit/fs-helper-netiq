<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="SampleWebSite._Default" %>
<%@ Register Assembly="AjaxControlExtenders" 
    Namespace="AjaxControlExtenders" 
    TagPrefix="ace" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml" >
<head runat="server">    
    <meta http-equiv="content-type" content="text/html; charset=utf-8" />
    <title>DateTimePicker Example</title>
</head>
<body>
    <form id="form1" runat="server">    
    <asp:ScriptManager ID="ScriptManager1" runat="server" />        
       
    <div>
        <b>Basic Calendar:</b><br/>
        <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
        <ace:DateTimePickerExtender ID="DateTimePickerExtender1" runat="server" 
            TargetControlID="TextBox1" 
            Format="%Y-%m-%d %H:%M" 
            ShowsTime="true" 
            Theme="Green"
            SingleClick="false" /><br/>
                                                                     
        <b>Calendar with an associated button:</b><br/>                   
        <asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>
        <asp:Button runat="server" ID="Button2" Text="..." OnClientClick="return false;" />        
        <ace:DateTimePickerExtender ID="DateTimePickerExtender2" runat="server" 
            TargetControlID="TextBox2"
            PopupButtonID="Button2" 
            Format="%Y-%m-%d %H:%M"     
            ShowsTime="true" />     
                                      
    </div>
    </form>
</body>
</html>
