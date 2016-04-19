<%@ Page Language="C#" AutoEventWireup="true"  CodeFile="Default.aspx.cs" Inherits="_Default" %>
<%@ Register src="DateDropDown.ascx" tagname="DateDropDown" tagprefix="uc1" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">    
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
    <div>    
        <uc1:DateDropDown ID="DateDropDown1" runat="server" ValidationGroup="DateDropDown" 
        MinDate="2009-07-01" MaxDate="2010-07-01" />
        <asp:Button ID="Button1" runat="server" Text="送出"  
            ValidationGroup="DateDropDown" onclick="Button1_Click" />  
        <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" 
        ControlToValidate="DateDropDown1" ValidationGroup="DateDropDown" 
        ErrorMessage=" Please enter a Date!"></asp:RequiredFieldValidator>
    </div>              
    <asp:Label ID="Label1" runat="server" Text=""></asp:Label>    
    </form>
</body>
</html>
