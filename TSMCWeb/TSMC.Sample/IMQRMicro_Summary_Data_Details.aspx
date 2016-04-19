<%@ Page Language="C#" MasterPageFile="~/PageContent.master" AutoEventWireup="true"
    CodeFile="IMQRMicro_Summary_Data_Details.aspx.cs" Inherits="IMQRMicro_Summary_Data_Details"
    EnableEventValidation="false" %>

<%@ Register TagPrefix="Micro" TagName="DataGrid2" Src="Micro_UserControl.ascx" %>
<asp:Content ID="Content1" ContentPlaceHolderID="chart" runat="Server">

    <script src="js/jquery-1.4.4.min.js" type="text/javascript"></script>
    <script language="javascript" type="text/javascript">
        function NewGuid()
        {
            var guid = "";
            for (var i = 1; i <= 32; i++){
              var n = Math.floor(Math.random()*16.0).toString(16);
               guid +=    n;
              if((i==8)||(i==12)||(i==16)||(i==20))
                 guid += "-";
             }
            return guid;    
        };
        function OpenFullWindow(strUrl) {
            features = "width=" + screen.width + ",height=" + screen.height + ",top=0,left=0,menubar=yes,toolbar=yes,location=yes,directories=yes,status=yes,scrollbars=yes,resizable=yes";
            var newwin = window.open(strUrl, "popup", features);
        };
        function ExpandRow(img)
        {
            var src = $(img).attr("src");
            var selRow=  $(img).parent().parent();
            if (src.indexOf("show") >=0)
            {
                var chidID = $(img).attr("childrow");
                $(img).attr("src","Images/hide.gif");
                if (chidID.length <1)
                {
                    var tds = $(selRow).find("td");
                    var site = $(tds).eq(1).text(); 
                    var mainType = $(tds).eq(3).text();  
                    var compound = $(tds).eq(5).text();
                    var toolId = $(tds).eq(11).text();
                    var chartNo = $(tds).eq(12).text();
                    var guid = NewGuid();
                 
                    var rowHtml = "<tr id='" + guid + "'>";
                    rowHtml += "<td></td>";
                    rowHtml += "<td colspan='9' style='text-align:center'><iframe id='f" +  guid + "' name='iframe1' marginwidth='0' marginheight='0' frameborder='0' width='100%' style='overflow-x: hidden; overflow-y: auto;'></iframe><td>";
                    rowHtml += "</tr>";
                    var insertRow = new jQuery(rowHtml);
                    $(selRow).after($(insertRow));
                    var url = "IMQRMicro_Detail.aspx?Compound=" + compound +"&MainType=" + mainType + "&ChartNo=" + chartNo +"&ToolID=" + toolId;
                    document.getElementById("f"+ guid).src = encodeURI(url);
                    $(img).attr("childrow",guid);
                }else{
                     $(selRow).parent().find("#" + chidID).css("display","");
                }
            }else{
                $(img).attr("src","Images/show.gif");
                var rowID = $(img).attr("childrow");
                $(selRow).parent().find("#" + rowID).css("display","none");
            }
           
        };
    </script>

    <style type="text/css">
        .noline
        {
            text-decoration: none;
        }
        .HideTD
        {
        	display:none;
        }
    </style>
    <table width="100%" border="0" align="center" cellpadding="0" cellspacing="0">
        <tr>
            <td width="10" style="vertical-align: top;">
                <img src="images/g_head_left.gif" width="10" height="37" />
            </td>
            <td background="images/g_head_con.gif" class="gtitle">
                <img src="images/m4.png" width="16" height="16" align="absmiddle" /><asp:Label ID="lblLoc"
                    runat="server"></asp:Label></td>
            <td width="10" style="vertical-align: top;">
                <img src="images/g_head_right.gif" width="10" height="37" />
            </td>
        </tr>
    </table>
    <table width="100%" border="0" cellpadding="0" cellspacing="1" bgcolor="c2c2c2" align="center">
        <tr>
            <td bgcolor="f7f7f7" align="left">
                <button id="btnCancel" runat="server" onserverclick="btnCancel_Click" class="buttoncss1">
                    <img style="vertical-align: bottom;" src="Images/arrow_left.png" alt="" />回總表</button>
                &nbsp;
                <button id="btnExport" runat="server" onserverclick="btnExport_Click" class="buttoncss">
                    <img style="vertical-align: bottom;" src="Images/arrow_turn_right.png" alt="" />匯出</button>
                    <b style="font-size: 14px;"><asp:Label ID="srcCount" runat="server"></asp:Label></b>
            </td>
        </tr>
        <tr>
            <td bgcolor="#F7F7F7">
                <div style="height: 340px; overflow: auto; overflow-x: hidden; width: 100%;">
                    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" GridLines="Vertical"
                        AllowSorting="True" PageSize="5" Width="100%"
                        CssClass="grida" onprerender="GridView1_PreRender" 
                        onrowdatabound="GridView1_RowDataBound" onsorting="GridView1_Sorting">
                        <Columns>
                            <asp:TemplateField>
                            <ItemStyle HorizontalAlign="Center" Width="24px" />
                            <ItemTemplate>
                            <img src="Images/show.gif" childrow="" style="border:0px;cursor:pointer" onclick="ExpandRow($(this))" />
                            </ItemTemplate>
                            </asp:TemplateField>
                            <asp:BoundField DataField="Site" HeaderText="Site" SortExpression="Site">
                                <ItemStyle HorizontalAlign="Center" Width="70px" />
                            </asp:BoundField>
                            <asp:BoundField DataField="System" HeaderText="System" SortExpression="System">
                                <ItemStyle HorizontalAlign="Center" Width="50px" />
                            </asp:BoundField>
                            <asp:BoundField DataField="MainType" HeaderText="料號" SortExpression="MainType">
                                <ItemStyle HorizontalAlign="Center" Width="40px" />
                            </asp:BoundField>
                            <asp:BoundField DataField="MaterialDesc" HeaderText="料名" SortExpression="MaterialDesc">
                                <ItemStyle HorizontalAlign="Center" Width="120px" />
                            </asp:BoundField>
                            <asp:BoundField DataField="Compound" HeaderText="Compound" SortExpression="Compound">
                                <ItemStyle HorizontalAlign="Center" Width="80px" />
                            </asp:BoundField>
                            <asp:TemplateField HeaderText="UCL/LCL">
                                <ItemStyle HorizontalAlign="Center" Width="60px" />
                            </asp:TemplateField>
                            <asp:BoundField DataField="SubType" HeaderText="供應商" SortExpression="SubType">
                                <ItemStyle HorizontalAlign="Center" Width="100px" />
                            </asp:BoundField>
                            <asp:BoundField DataField="SampleCount" HeaderText="Sampling" SortExpression="SampleCount">
                                <ItemStyle HorizontalAlign="Center" Width="40px" />
                            </asp:BoundField>
                            <asp:BoundField DataField="AlertCount" HeaderText="Alert" SortExpression="AlertCount">
                                <ItemStyle HorizontalAlign="Center" Width="40px" />
                            </asp:BoundField>
                            <asp:BoundField DataField="ooccount" HeaderText="OOC" SortExpression="ooccount">
                                <ItemStyle HorizontalAlign="Center" Width="40px" />
                            </asp:BoundField>
                             <asp:BoundField DataField="ToolID" HeaderText="ToolID" SortExpression="ToolID" HeaderStyle-CssClass="HideTD">
                                <ItemStyle HorizontalAlign="Center" Width="24px"  CssClass="HideTD"/>
                            </asp:BoundField>
                             <asp:BoundField DataField="ChartNo" HeaderText="ChartNo" SortExpression="ChartNo" HeaderStyle-CssClass="HideTD">
                                <ItemStyle HorizontalAlign="Center" Width="24px" CssClass="HideTD"/>
                            </asp:BoundField>
                        </Columns>
                        <FooterStyle BackColor="#CCCC99" />
                        <PagerStyle BackColor="#F7F7DE" ForeColor="Black" HorizontalAlign="Right" />
                        <HeaderStyle />
                        <RowStyle BackColor="#F7F7F7" />
                        <AlternatingRowStyle BackColor="#ffffff" />
                    </asp:GridView>
                </div>
            </td>
        </tr>
    </table>
    <asp:Label ID="Label1" runat="server"></asp:Label>
    </div>
    <br />
    </asp:Content>
