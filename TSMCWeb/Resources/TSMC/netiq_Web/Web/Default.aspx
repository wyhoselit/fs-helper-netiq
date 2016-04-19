<%@ Page Title="Radar" Language="C#" AutoEventWireup="true" CodeFile="Default.aspx.cs"
    Inherits="_Default" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>Radar</title>
    <link href="Toolbar.css" type="text/css" rel="stylesheet" />
    <style type="text/css">
        body
        {
            margin-left: 0px;
            margin-top: 0px;
            margin-right: 0px;
            margin-bottom: 0px;
        }
        .mainbox
        {
            background-image: url(images/bottombg.gif);
            background-repeat: repeat-x;
            padding: 5px 7px;
        }
        .subnav
        {
            position: absolute;
            z-index: 99;
            top: 109px;
            display: none;
            width: 250px;
            background-color: #fff;
            filter: alpha(opacity=95);
            opacity: 0.8;
        }
        .subnav table
        {
            border-left: 1px solid #C2C2C2;
            border-right: 1px solid #C2C2C2;
            border-bottom: 1px solid #C2C2C2;
        }
        .subnav table td a
        {
            height: 30px;
            color: #AC0003;
            text-decoration: none;
            padding-left: 10px;
            display: block;
        }
        .subnav table td a:hover
        {
            background-color: #c93737;
            color: #FFFFFF;
        }
        .subnavhover
        {
            background-color: #c93737;
            color: #FFFFFF;
        }
        #bottom
        {
            background-color: #5D5D5D;
            color: #fff;
            font-weight: bold;
            height: 30px;
            font-size: 14px;
            line-height: 30px;
            text-align: center;
        }
        .ifhideselect
        {
            z-index: -1;
            width: 250px;
            height: 255px;
            position: absolute;
            border: 0;
            left: 0;
            top: 0;
        }
    </style>

    <script src="jquery-latest.js" type="text/javascript"></script>

    <script type="text/javascript">
        $(function() {
            $("ul.toolbar li").mouseover(function() {
                $(".liv").removeClass("liv");
                $(this).addClass("liv");
                $(".subnav").hide();
                var vObj = $(this).children(".subnav");
                vObj.show();
            }).mouseout(function() {
                $(".liv").removeClass("liv");
                $(".subnav").hide();
            })
            $("ul.toolbar li").click(function() {
                $(".subnav").hide();
            })
        });

        function NoPermission() {
            $("#vista_toolbar").css("display", "none");
            document.getElementById("Iframe1").src = "NoPermission.htm";
        };

        function RedirectSys() {
            window.location.href = 'Default.aspx'
        };
    </script>

</head>
<body>
    <form id="form1" runat="server">
    <table width="100%" border="0" cellpadding="0" cellspacing="0" background="images/topbg.jpg">
        <tr>
            <td>
                <img src="images/logo.jpg" width="564" height="75" style="cursor: pointer" onclick="RedirectSys();" />
            </td>
            <td>
                <div align="right">
                    <img src="images/topr.jpg" width="316" height="75" /></div>
            </td>
        </tr>
    </table>
    <table width="100%" border="0" cellspacing="0" cellpadding="0">
        <tr>
            <td height="34" background="images/menubg.jpg">
                <div id="vista_toolbar">
                    <ul class="toolbar">
                        <li class="m"><span>
                            <img src="Images/m2.png" align="left">報表查詢</span>
                            <div class="subnav">
                                <iframe class="ifhideselect" frameborder="0"></iframe>
                                <table border="0" cellpadding="0" cellspacing="0" width="100%">
                                    <tr>
                                        <td>
                                            <a href="SummaryMonthlyReport.aspx?tab=0&fromsys=1" target="pageContent">SCAD Offline
                                                Summary Report</a>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <a href="SummaryMonthlyReport.aspx?tab=1&fromsys=1" target="pageContent">AMC Summary
                                                Report</a>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <a href="SummaryMonthlyReport.aspx?tab=2&fromsys=1" target="pageContent">MQR Offline
                                                Summary Report</a>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <a href="IMQRECOASummaryReport.aspx??tab=0&fromsys=1" target="pageContent">IMQR
                                                ECOA Summary Report</a>
                                        </td>
                                    </tr>
                                    <%--<tr>
                                        <td>
                                            <a href="SummaryMonthlyReport.aspx?tab=1&SummaryTabIndex=1&fromsys=1&radio=2" target="pageContent">
                                                AMC Tool FI Weekly Report</a>
                                        </td>
                                    </tr>--%>
                                    <tr>
                                        <td>
                                            <a href="DetailReport.aspx" target="pageContent">明細資料查詢</a>
                                        </td>
                                    </tr>
                                </table>
                            </div>
                        </li>
                        <li class="m"><span>
                            <img src="Images/m3.png" align="left">OWAP異常處理</span>
                            <div class="subnav">
                                <iframe class="ifhideselect" frameborder="0"></iframe>
                                <table border="0" cellpadding="0" cellspacing="0" width="100%">
                                    <tr>
                                        <td>
                                            <a target="pageContent">待填寫異常記錄</a>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <a target="pageContent">待審核異常記錄</a>
                                        </td>
                                    </tr>
                                </table>
                            </div>
                        </li>
                        <li><span>
                            <img src="Images/m1.png" align="left">Chart設定</span>
                            <div class="subnav">
                                <iframe class="ifhideselect" frameborder="0"></iframe>
                                <table border="0" cellpadding="0" cellspacing="0" width="100%" style="margin-top: 0px">
                                    <tr>
                                        <td>
                                            <a href="SCADSetting.aspx" target="pageContent">SCAD Chart匯入與設定</a>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <a href="FACSetting.aspx" target="pageContent">FAC Chart匯入與設定</a>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <a href="MQRSetting.aspx" target="pageContent">MQR Chart匯入與設定</a>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <a href="ControlRuleSetting.aspx" target="pageContent">Chart警報規則設定</a>
                                        </td>
                                    </tr>
                                </table>
                            </div>
                        </li>
                        <li class="m"><span>
                            <img src="Images/m4.png" align="left">系統設定</span>
                            <div class="subnav">
                                <iframe class="ifhideselect" frameborder="0"></iframe>
                                <table border="0" cellpadding="0" cellspacing="0" width="100%">
                                    <tr>
                                        <td>
                                            <a target="pageContent">資料來源設定</a>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <a target="pageContent">廠區設定</a>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <a href="DepartmentSetting.aspx" target="pageContent">使用部門與課別設定</a>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <a href="ToolSetting.aspx" target="pageContent">Tool機台資料設定</a>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <a>管制規則設定</a>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <a href="OWAPConfig.aspx" target="pageContent">OWAP建立作業</a>
                                        </td>
                                    </tr>
                                    <%--   <tr>
                                        <td>
                                            <a href="index.aspx" target="pageContent">新主頁</a>
                                        </td>
                                    </tr>--%>
                                    <tr>
                                        <td>
                                            <a href="indexNew.aspx" target="pageContent">新主頁</a>
                                        </td>
                                    </tr>
                                    <%--    <tr>
                                        <td>
                                            <a href="Chart.aspx" target="pageContent">tu</a>
                                        </td>
                                    </tr>--%>
                                </table>
                            </div>
                        </li>
                        <li class="m"><span>
                            <img src="Images/m5.png" align="left">系統管理</span>
                            <div class="subnav">
                                <iframe class="ifhideselect" frameborder="0"></iframe>
                                <table border="0" cellpadding="0" cellspacing="0" width="100%">
                                    <tr>
                                        <td>
                                            <a href="SiteDeptGroup.aspx" target="pageContent">廠區部門資料檢視設定</a>
                                        </td>
                                    </tr>
                                    <%--  <tr>
                                        <td>
                                            <a href="EmployeeSiteAdminSetting.aspx" target="pageContent">廠區管理員權限設定</a>
                                        </td>
                                    </tr>--%>
                                    <tr>
                                        <td>
                                            <a href="EmployeePermission.aspx" target="pageContent">人員權限設定</a>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <a target="pageContent">通報名單設定</a>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <a href="MachineAlarmReset.aspx" target="pageContent">機台連結異常修正-查詢</a>
                                        </td>
                                    </tr>
                                </table>
                            </div>
                        </li>
                    </ul>
                </div>
            </td>
        </tr>
    </table>
    <table width="100%" border="0" cellspacing="0" cellpadding="0">
        <tr>
            <td height="355" valign="top" class="mainbox">
                <iframe id="Iframe1" name="pageContent" marginwidth="0" marginheight="0" frameborder="0"
                    width="100%" scrolling="no" height="470px" src="IMQRECOASummaryReport.aspx?tab=0&fromsys=1">
                </iframe>
            </td>
        </tr>
    </table>
    <div id="bottom">
        聯絡人: 謝振友 712-3238 / 蕭文豐 712-3239 Copyright&copy; 2011 台灣積體電路製造股份有限公司 著作權所有
    </div>
    </form>
</body>
</html>
