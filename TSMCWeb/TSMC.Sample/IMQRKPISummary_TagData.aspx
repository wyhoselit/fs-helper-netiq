<%@ Page Language="C#" AutoEventWireup="true" CodeFile="IMQRKPISummary_TagData.aspx.cs" Inherits="KPISummary_TagData" Title="MCRadar" %>

<%@ Register assembly="System.Web.DataVisualization, Version=4.0.0.0, Culture=neutral, PublicKeyToken=31bf3856ad364e35" namespace="System.Web.UI.DataVisualization.Charting" tagprefix="asp" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>AMC 雷達預警平台</title>
</head>
<body>
    <form id="form1" runat="server">
            <asp:Label ID="Label1" runat="server"></asp:Label>
    <div>
        <asp:Chart ID="Chart1" runat="server" BorderlineColor="Black" Height="550px" 
            Width="880px">
            <legends>
                <asp:Legend Alignment="Center" Docking="Bottom" Name="Legend1">
                </asp:Legend>
            </legends>
            <titles>
                <asp:Title Font="Microsoft Sans Serif, 12pt, style=Bold" Name="Title1" 
                    Text="Tag Chart">
                </asp:Title>
            </titles>
            <series>
                <asp:Series BorderWidth="2" ChartArea="ChartArea1" ChartType="Line" 
                    Legend="Legend1" LegendText="Tag Point" Name="Series1" 
                    XValueType="DateTime">
                </asp:Series>
                <asp:Series ChartArea="ChartArea1" Legend="Legend1" LegendText="UAL" 
                    Name="Series2" ChartType="Line" BorderWidth="2">
                </asp:Series>
                <asp:Series ChartArea="ChartArea1" Legend="Legend1" LegendText="UCL" 
                    Name="Series3" ChartType="Line" BorderWidth="2">
                </asp:Series>
            </series>
            <chartareas>
                <asp:ChartArea BackColor="192, 255, 255" BackGradientStyle="LeftRight" 
                    BorderWidth="2" Name="ChartArea1">
                    <axisx intervaltype="Months" islabelautofit="False">
                        <LabelStyle Angle="90" Format="YYYY-MM-dd hh:mm" Interval="1" IntervalType="Days" 
                            IsStaggered="True" />
                        <minorgrid interval="NotSet" intervaltype="Months" />
                        <minortickmark interval="NotSet" intervaltype="Months" />
                    </axisx>
                </asp:ChartArea>
            </chartareas>
        </asp:Chart>
    
    </div>
    </form>
</body>
</html>
