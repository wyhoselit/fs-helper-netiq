using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Globalization;

namespace FirstTestWebApp
{
    public partial class DatePickerDemo : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            
        }

protected void btnSave_Click(object sender, EventArgs e)
{
    DateTime date;

    if (DateTime.TryParseExact( txtEventStartDate.Text, 
                                "dd/MM/yyyy", // example: 31/01/2011
                                CultureInfo.InvariantCulture, 
                                DateTimeStyles.None, 
                                out date))
    {
        litMessage.Text = "Parsed event start date: " + date.ToShortDateString();
    }
    else
    {
        litMessage.Text = "Error: we were unable to parse the start date: " + txtEventStartDate.Text;
    }
}
    }
}