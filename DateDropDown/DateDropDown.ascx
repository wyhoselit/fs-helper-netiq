<%@ Control Language="C#" AutoEventWireup="true" CodeFile="DateDropDown.ascx.cs" Inherits="DateDropDown" %>
<asp:UpdatePanel ID="uxUpdatePanel" runat="server">
    <ContentTemplate><table cellpadding="0" cellspacing="0" border="0">
        <tr>
            <td><asp:DropDownList id="uxYearList" runat="server" AutoPostBack="true" 
            OnSelectedIndexChanged="uxYearList_SelectedIndexChanged">
            </asp:DropDownList></td>
            <td>年</td>
            <td><asp:DropDownList id="uxMonthList" runat="server" AutoPostBack="true" 
            OnSelectedIndexChanged="uxMonthList_SelectedIndexChanged">
                <asp:ListItem Text="請選擇"></asp:ListItem>
            </asp:DropDownList></td>
            <td>月</td>
            <td><asp:DropDownList id="uxDayList" runat="server">
                <asp:ListItem Text="請選擇"></asp:ListItem>
            </asp:DropDownList></td>
            <td>日</td>
        </tr>    
    </table>    
    </ContentTemplate>
</asp:UpdatePanel>
<script language="javascript" type="text/javascript">
    Sys.WebForms.PageRequestManager.getInstance().add_beginRequest(
function(sender, e) {
    var elem = e.get_postBackElement();
    if (elem.id == '<%= uxYearList.ClientID %>') {
        $get('<%= uxMonthList.ClientID %>').disabled = true;
        $get('<%= uxDayList.ClientID %>').disabled = true;
        $get('<%= this.ClientID %>').value = '';
    }
    else if (elem.id == '<%= uxMonthList.ClientID %>') {
        $get('<%= uxDayList.ClientID %>').disabled = true;
        $get('<%= this.ClientID %>').value = '';
    }
});
</script>