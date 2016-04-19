using System;
using System.Data;
using System.Configuration;
using System.Collections;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Web.UI.HtmlControls;
using System.Text;

namespace WebApplication1
{
    public partial class URLIFrameDemo : System.Web.UI.Page
    {
      
        protected void Page_Load(object sender, EventArgs e)
        {
            
        }

        protected void Button1_Click(object sender, EventArgs e)
        {           
            first.Text = ConstructForm(TextBox1.Text, TextBox2.Text, TextBox3.Text);
            String strJS = PostFormThroughJS("form1");
            second.Text = strJS;
        }
        private String PostFormThroughJS(String strFormId)
        {
            StringBuilder strScript = new StringBuilder();
            strScript.Append("<script language='javascript'>");
            strScript.Append("var ctlForm = document.forms.namedItem('{0}');");
            strScript.Append("ctlForm.target='Main';");
            strScript.Append("ctlForm.submit();");
            strScript.Append("</script>");
            return String.Format(strScript.ToString(), strFormId);
        }
        private String ConstructForm(String strRDLReportParameter0, String strRDLReportParameter1, string strRDLReportParameter2)
        {
            StringBuilder strForm = new StringBuilder();
            strForm.Append("<form id=\"form1\" name=\"form1\"  action=\"https://xxx.com/Reportserver?/yyy/Reports/Demo\" method=\"post\">");
            strForm.Append("<input type=\"hidden\" name=\"rs:Command\" value=\"Render\">");
            strForm.Append("<input type=\"hidden\" name=\"rs:Format\" value=\"HTML4.0\">");        
            strForm.Append("<input type=\"hidden\" name=\"Report_Parameter_0\" value=\"{0}\">");
            strForm.Append("<input type=\"hidden\" name=\"Report_Parameter_1\" value=\"{1}\">");
            strForm.Append("<input type=\"hidden\" name=\"Report_Parameter_2\" value=\"{2}\">");        
            strForm.Append("</form>");
            return String.Format(strForm.ToString(), strRDLReportParameter0, strRDLReportParameter1, strRDLReportParameter2);
        }       
    }
}
