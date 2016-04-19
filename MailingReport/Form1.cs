using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Linq;
using System.Text;
using System.Windows.Forms;
using System.Net;
using System.IO;
using System.Net.Mail;
using System.Configuration;

namespace MailingReport
{
    public partial class MailReport : Form
    {
        public MailReport()
        {
            InitializeComponent();
            string smtpServer = ConfigurationSettings.AppSettings["SMTPServer"];
            string smtpPort = ConfigurationSettings.AppSettings["SMTPPort"];

            _smtpserver.Text = smtpServer;
        }

        private void button1_Click(object sender, EventArgs e)
        {
            Mailing m = new Mailing();
            m.SendReport();
            //SendReport();
        }



    }
}
