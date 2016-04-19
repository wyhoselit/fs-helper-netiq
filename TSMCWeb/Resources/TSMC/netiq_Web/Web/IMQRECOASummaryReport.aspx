<%@ Page Language="C#" MasterPageFile="~/PageContent.master" AutoEventWireup="true"
    CodeFile="IMQRECOASummaryReport.aspx.cs" Inherits="IMQRECOASummaryReport" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
<%@ Register Assembly="AjaxControlExtenders" Namespace="AjaxControlExtenders" TagPrefix="ace" %>
<asp:Content ID="Content1" ContentPlaceHolderID="chart" runat="Server">
    <table width="100%" border="0" align="center" cellpadding="0" cellspacing="0">
        <tr>
            <td width="10" style="vertical-align: top;">
                <img src="images/g_head_left.gif" width="10" height="37" />
            </td>
            <td background="images/g_head_con.gif" class="gtitle">
                <img src="images/m4.png" width="16" height="16" align="absmiddle" /><asp:Label ID="lblLoc"
                    runat="server"></asp:Label>
            </td>
            <td width="10" style="vertical-align: top;">
                <img src="images/g_head_right.gif" width="10" height="37" />
            </td>
        </tr>
    </table>
    <table width="100%" border="0" cellpadding="0" cellspacing="1" align="center">
        <tr bgcolor="f7f7f7">
            <td>
                <table bgcolor="f7f7f7">
                    <tr>
                        <td bgcolor="f7f7f7">
                            <table bgcolor="f7f7f7">
                                <tr id="trType" runat="server">
                                    <td style="width: 160px;">
                                        <asp:RadioButton ID="rbnMonth" runat="server" Checked="true" GroupName="rbnAMC" OnCheckedChanged="RadioButton_CheckedChanged"
                                            AutoPostBack="true" />月報
                                        <asp:RadioButton ID="rbnWeek" runat="server" GroupName="rbnAMC" OnCheckedChanged="RadioButton_CheckedChanged"
                                            AutoPostBack="true" />周報
                                        <asp:RadioButton ID="rbnDay" runat="server" GroupName="rbnAMC" OnCheckedChanged="RadioButton_CheckedChanged"
                                            AutoPostBack="true" />日報
                                    </td>
                                </tr>
                            </table>
                        </td>
                        <td>
                            <table>
                                <tr>
                                    <td bgcolor="f7f7f7" align="left">
                                        <table border="0" cellpadding="0" cellspacing="0" style="width: 100%">
                                            <tr>
                                                <td class="tdleft" style="width: 60px">
                                                    廠區:
                                                </td>
                                                <td style="width: 100px">
                                                    <asp:DropDownList ID="ddlSite" runat="server" Width="100px">
                                                    </asp:DropDownList>
                                                </td>
                                                <td class="tdleft" style="width: 60px" id="tdYearTxt" runat="server">
                                                    年份:
                                                </td>
                                                <td style="width: 100px" id="tdYear" runat="server">
                                                    <asp:DropDownList ID="ddlYear" runat="server" Width="100px" AutoPostBack="true" OnSelectedIndexChanged="ddlYear_SelectedIndexChanged">
                                                    </asp:DropDownList>
                                                </td>
                                                <td class="tdleft" style="width: 60px" id="trMonthTxt" runat="server">
                                                    月份:
                                                </td>
                                                <td style="width: 100px" id="trMonth" runat="server">
                                                    <asp:DropDownList ID="ddlMonth" runat="server" Width="100px">
                                                    </asp:DropDownList>
                                                </td>
                                                <td class="tdleft" style="width: 60px" id="trWeekTxt" runat="server">
                                                    週別:
                                                </td>
                                                <td style="width: 100px" id="trWeek" runat="server">
                                                    <asp:DropDownList ID="ddlWeek" runat="server" Width="100px">
                                                    </asp:DropDownList>
                                                </td>
                                                <td class="tdleft" id="trTextTxt" runat="server">
                                                    日期:
                                                </td>
                                                <td width="200px" id="trText" runat="server">
                                                    <asp:TextBox ID="txtDate" runat="server" CssClass="inputcss"></asp:TextBox>
                                                </td>
                                                <td style="width: 200px">
                                                    &nbsp;
                                                    <button type="button" id="btnRefresh" runat="server" onserverclick="btnRefresh_Click"
                                                        class="buttoncss">
                                                        <img style="vertical-align: bottom;" src="Images/magnifier.png" alt="" />查詢</button>
                                                    &nbsp;
                                                    <button type="button" id="btnExport" onserverclick="btnExportClick" runat="server"
                                                        class="buttoncss">
                                                        <img style="vertical-align: bottom;" src="Images/arrow_turn_right.png" alt="" />匯出</button>
                                                </td>
                                                <td>
                                                    &nbsp;
                                                </td>
                                            </tr>
                                        </table>
                                    </td>
                                </tr>
                            </table>
                        </td>
                    </tr>
                </table>
            </td>
        </tr>
        <tr>
            <td bgcolor="#F7F7F7">
                <cc1:TabContainer ID="TabContainer1" runat="server" AutoPostBack="True" OnActiveTabChanged="TabContainer1_ActiveTabChanged"
                    ActiveTabIndex="1">
                    <cc1:TabPanel ID="panelSCAD" runat="server" HeaderText="IMQR ECOA Summary Report">
                        <ContentTemplate>
                            <div style="height: 340px; overflow: auto; overflow-x: hidden; width: 100%;">
                                <asp:Label ID="IMQRMonth" runat="server"></asp:Label>
                                <asp:Label ID="IMQRWeekly" runat="server" Visible="false"></asp:Label>
                                <asp:Label ID="IMQRDay" runat="server" Visible="false"></asp:Label>
                            </div>
                        </ContentTemplate>
                    </cc1:TabPanel>
                </cc1:TabContainer>
            </td>
        </tr>
    </table>
    <ace:DateTimePickerExtender ID="DateTimePickerExtender1" runat="server" Format="%Y/%m/%d"
        ShowsTime="false" SingleClick="true" TargetControlID="txtDate" Theme="Green" />
</asp:Content>
