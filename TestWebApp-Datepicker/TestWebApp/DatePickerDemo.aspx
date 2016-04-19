<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="DatePickerDemo.aspx.cs" Inherits="FirstTestWebApp.DatePickerDemo" %>
<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <link href="/Styles/ui-lightness/jquery-ui-1.8.14.custom.css" rel="stylesheet" type="text/css" />
    <script src="/Scripts/ui/jquery.ui.core.js" type="text/javascript"></script>
    <script src="/Scripts/ui/jquery.ui.widget.js" type="text/javascript"></script>
    <script src="/Scripts/ui/jquery.ui.datepicker.js" type="text/javascript"></script>
    <script src="/Scripts/DatePickerDemo.js" type="text/javascript"></script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
<h3>This is Datepicker widget demo!</h3>
<div id="DatepickerDiv" class="demo">
Event start date: <asp:TextBox ID="txtEventStartDate" runat="server" CssClass="DatepickerInput" />
<br /><!--
Event end date: <asp:TextBox ID="txtEventEndDate" runat="server" CssClass="DatepickerInput" />
<br />-->
<asp:Button ID="btnSave" runat="server" Text="Save" onclick="btnSave_Click" />
<br />
<asp:Literal ID="litMessage" runat="server" />
</div>

</asp:Content>
