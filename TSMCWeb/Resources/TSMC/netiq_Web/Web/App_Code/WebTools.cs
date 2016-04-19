using System;
using System.Data;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Xml.Linq;

/// <summary>
///WebTools 的摘要说明
/// </summary>
public class WebTools
{
    public WebTools()
    {
        //
        
        //
    }

    //In order to remove the cache of IE
    public static void RemoveCache(System.Web.UI.Page httpPage)
    {
        httpPage.Response.Buffer = true;
        httpPage.Response.ExpiresAbsolute = System.DateTime.Now.AddSeconds(-1);
        httpPage.Response.Expires = 0;
        httpPage.Response.CacheControl = "no-cache";
        httpPage.Response.AddHeader("Pragma", "No-Cache");
    }
}
