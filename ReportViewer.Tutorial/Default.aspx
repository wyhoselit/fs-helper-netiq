<%@ Page Title="Home Page" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    CodeFile="Default.aspx.cs" Inherits="_Default" %>

<%@ Register assembly="Microsoft.ReportViewer.WebForms, Version=10.0.0.0, Culture=neutral, PublicKeyToken=b03f5f7f11d50a3a" namespace="Microsoft.Reporting.WebForms" tagprefix="rsweb" %>

<asp:Content ID="HeaderContent" runat="server" ContentPlaceHolderID="HeadContent">

    <script src="js/jquery-1.7.2.min.js" type="text/javascript"></script>
    <script src="js/jquery-ui-1.8.20.custom.min.js" type="text/javascript"></script>
    <link href="css/smoothness/jquery-ui-1.8.20.custom.css" rel="stylesheet" type="text/css" />
    <link href="css/redmond.datepick.css" rel="stylesheet" type="text/css" />
    <script src="js/jquery.datepick.js" type="text/javascript"></script>
    <script src="js/jquery.datepick.min.js" type="text/javascript"></script>
    <script type="text/javascript">
        $(function () {
            $('#selectWeekPicker').datepick({
                renderer: $.datepick.weekOfYearRenderer,
                firstDay: 1,
                showOtherMonths: true, 
                rangeSelect: true,
                onShow: $.datepick.multipleEvents(
                    $.datepick.selectWeek, $.datepick.showStatus),
                showTrigger: '#calImg'
            });

            var dates = $("#from, #to").datepicker({
                regional: ["zh-TW"],
                defaultDate: "+1w",
                changeMonth: true,
                changeYear: true,
                showButtonPanel: true, 
                showWeek: true,
                firstDay: 1,
                showOtherMonths: true,
    			selectOtherMonths: true,
                onSelect: function (selectedDate) {
                    var option = this.id == "from" ? "minDate" : "maxDate",
					instance = $(this).data("datepicker"),

					date = $.datepicker.parseDate(
						instance.settings.dateFormat ||
						$.datepicker._defaults.dateFormat,
						selectedDate, instance.settings);
                    dates.not(this).datepicker("option", option, date);
                }
            });
        });

</script>

</asp:Content>
<asp:Content ID="BodyContent" runat="server" ContentPlaceHolderID="MainContent">

    <asp:RadioButtonList ID="RadioButtonList1" runat="server" Width="228px" 
    RepeatDirection="Horizontal">
        <asp:ListItem Value="month">月報</asp:ListItem>
        <asp:ListItem Value="week">周報</asp:ListItem>
        <asp:ListItem Value="day" Selected>日報</asp:ListItem>
    </asp:RadioButtonList>
<label for="from">From</label>
<input type="text" id="from" name="from"/>
<label for="to">to</label>
<input type="text" id="to" name="to"/>

<label for="to">Week number</label>
<input type="text" id="selectWeekPicker" size="20"/>


    <asp:Button ID="Button1" runat="server" onclick="Button1_Click" 
    Text="Button" />
<br />

    <p>
        <asp:ScriptManager ID="ScriptManager1" runat="server">
        </asp:ScriptManager>
    </p>
    <asp:Table ID="Table1" runat="server" Width="100%">
        <asp:TableRow runat="server">
        </asp:TableRow>
        <asp:TableRow runat="server">
        </asp:TableRow>
        <asp:TableRow runat="server">
        </asp:TableRow>
</asp:Table>
<br />
    <rsweb:ReportViewer ID="ReportViewer1" runat="server" Font-Names="Verdana" 
        Font-Size="8pt" InteractiveDeviceInfos="(Collection)" 
        WaitMessageFont-Names="Verdana" WaitMessageFont-Size="14pt" Width="918px" 
        ProcessingMode="Remote" Height="486px" ShowBackButton="False" 
        ShowCredentialPrompts="False" ShowDocumentMapButton="False" 
        ShowExportControls="False" ShowFindControls="False" 
        ShowPageNavigationControls="False" ShowParameterPrompts="False" 
        ShowPrintButton="False" ShowPromptAreaButton="False" ShowRefreshButton="False" 
        ShowReportBody="False" ShowToolBar="False" ShowWaitControlCancelLink="False" 
        ShowZoomControl="False" SizeToReportContent="True">
        <ServerReport ReportPath="/Reports/Portal.Test" />
        <LocalReport>
            <DataSources>
                <rsweb:ReportDataSource DataSourceId="ObjectDataSource1" Name="DataSet1" />
            </DataSources>
        </LocalReport>
    </rsweb:ReportViewer>
    <asp:ObjectDataSource ID="ObjectDataSource1" runat="server" 
        SelectMethod="GetData" TypeName="DataSet1TableAdapters.DataTable1TableAdapter">
    </asp:ObjectDataSource>
    <p>
        &nbsp;</p>
</asp:Content>
