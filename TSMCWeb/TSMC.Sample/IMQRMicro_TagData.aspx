<%@ Page Language="C#" AutoEventWireup="true"     CodeFile="IMQRMicro_TagData.aspx.cs" Inherits="Micro_TagData" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>未命名頁面</title>
</head>
<body>
    <form id="form1" runat="server">
    <div>
    
            <asp:Chart ID="Chart1" runat="server" BorderlineColor="Black" Height="550px" Width="880px">
                <Legends>
                    <asp:Legend Alignment="Center" Docking="Bottom" Name="Legend1">
                    </asp:Legend>
                </Legends>
                <Titles>
                    <asp:Title Font="Microsoft Sans Serif, 12pt, style=Bold" Name="Title1" Text="Tag Chart">
                    </asp:Title>
                </Titles>
                <Series>
                    <asp:Series BorderWidth="2" ChartArea="ChartArea1" ChartType="Line" Legend="Legend1"
                        LegendText="Tag Point" Name="Series1" XValueType="DateTime" MarkerSize="12" MarkerStyle="Triangle">
                    </asp:Series>
                    <asp:Series ChartArea="ChartArea1" Legend="Legend1" LegendText="UAL" Name="Series2"
                        ChartType="Line" BorderWidth="2">
                    </asp:Series>
                    <asp:Series ChartArea="ChartArea1" Legend="Legend1" LegendText="UCL" Name="Series3"
                        ChartType="Line" BorderWidth="2">
                    </asp:Series>
                    <asp:Series ChartArea="ChartArea1" IsVisibleInLegend="False" Legend="Legend1" MarkerStyle="Star4"
                        Name="Series4">
                    </asp:Series>
                </Series>
                <ChartAreas>
                    <asp:ChartArea BackColor="192, 255, 255" BackGradientStyle="LeftRight" BorderWidth="2"
                        Name="ChartArea1">
                        <AxisX IntervalType="Months" IsLabelAutoFit="False">
                            <MinorGrid Interval="NotSet" IntervalType="Months" />
                            <MinorTickMark  Size="2" />
                        </AxisX>
                    </asp:ChartArea>
                </ChartAreas>
            </asp:Chart>
    
    </div>
    </form>
</body>
</html>
<input type="hidden" runat="server" id="H_Site" />
        <input type="hidden" runat="server" id="H_ChartNo" />
        <input type="hidden" runat="server" id="H_System" />
        <input type="hidden" runat="server" id="H_ChartType" />
        <input type="hidden" runat="server" id="H_Date" />