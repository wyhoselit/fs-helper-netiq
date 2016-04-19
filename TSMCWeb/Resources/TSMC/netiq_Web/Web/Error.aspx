<%@ Page Language="C#" MasterPageFile="~/PageContent.master" AutoEventWireup="true"
    CodeFile="Error.aspx.cs" Inherits="Error" Title="未命名頁面" %>

<asp:Content ID="Content1" ContentPlaceHolderID="chart" runat="Server">
    <html>
    <head>

        <script type="text/javascript">
            function windowWidth() {
                var de = document.documentElement;
                return window.innerWidth || self.innerWidth || (de && de.clientWidth) || document.body.clientWidth;
            }

            function windowHeight() {
                var de = document.documentElement;
                return window.innerHeight || self.innerHeight || (de && de.clientHeight) || document.body.clientHeight;
            }

            function SetDivPosition() {
                var wid = windowWidth();
                var hei = windowHeight();
                var left = (wid - 438) / 2;
                var top = (hei - 272) / 2;
                document.getElementById("login").style.left = left + "px";
                document.getElementById("login").style.top = top + "px";
            }
    
        </script>

        <style type="text/css">
            .style5
            {
                width: 135px;
            }
            .style6
            {
                width: 135px;
                height: 32px;
            }
        </style>
    </head>
    <body>
        <div id="login" style="position: absolute; width: 438px; height: 272px">
            <table width="438" border="0" align="center" cellpadding="0" cellspacing="0">
                <tr>
                    <td height="272" valign="top">
                        <table width="100%" border="0" align="center" cellpadding="0" cellspacing="0">
                            <tr>
                                <td class="style5" rowspan="4">
                                    <img alt="" src="Images/nopermission.png" />
                                </td>
                                <td style="height: 82px">
                                </td>
                            </tr>
                            <tr>
                                <td style="height: 40px; font-family: 新細明體; font-size: 16px">
                                    抱歉!網頁出現錯誤!
                                </td>
                            </tr>
                            <tr>
                                <td style="height: 40px; font-family: 新細明體; font-size: 16px">
                                    &nbsp;
                                </td>
                            </tr>
                            <tr>
                                <td style="height: 40px; font-family: 新細明體; font-size: 16px">
                                    &nbsp;
                                </td>
                            </tr>
                        </table>
                    </td>
                </tr>
            </table>
        </div>
    </body>
    </html>
</asp:Content>
