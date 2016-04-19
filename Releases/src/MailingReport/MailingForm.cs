using System;
using System.Configuration;
using System.Net;
using System.Net.Mail;
using System.Windows.Forms;

namespace MailingReport
{
    public partial class MailReport : Form
    {
        private Mailing m = new Mailing();
        private Maillist maillist = new Maillist();

        public MailReport()
        {
            InitializeComponent();
            this.maillist = m.Maillist();

            _smtpserver.Text = maillist.SMTPServer;
            _smtpPort.Text = maillist.SMTPPort.ToString();
            _smtpUser.Text = maillist.SMTPCredentical.UserName;
            _smtpPassword.Text = maillist.SMTPCredentical.Password;

            _mailFrom.Text = maillist.MailFrom.Address;
            _mailFromName.Text = maillist.MailFrom.DisplayName;
            _mailSubject.Text = maillist.Subject;

            //_mailTo.Text = maillist.Mailto.Address;
            _mailingUrl.Text = maillist.ReportUrl;
            _reportUser.Text = maillist.ReportCredentical.UserName;
            _reportPassword.Text = maillist.ReportCredentical.Password;
            _mailTo.Text = "";
            _sendReport.Enabled = false;
        }

        public void UpdateMaillist()
        {
            maillist.SMTPServer = _smtpserver.Text;
            maillist.SMTPPort = int.Parse(_smtpPort.Text);
            maillist.SMTPCredentical.UserName = _smtpUser.Text;
            maillist.SMTPCredentical.Password = _smtpPassword.Text;

            maillist.MailFrom = new MailAddress(_mailFrom.Text, _mailFromName.Text);
            if (!String.IsNullOrEmpty(_mailTo.Text))
                maillist.Mailto = new MailAddress(_mailTo.Text);

            maillist.Subject = _mailSubject.Text;

            maillist.ReportUrl = _mailingUrl.Text;
            if (!String.IsNullOrEmpty(_reportUser.Text))
            {
                maillist.ReportCredentical = new NetworkCredential(_reportUser.Text, _reportPassword.Text);
            }
        }

        private void _sendReport_Click(object sender, EventArgs e)
        {
            UpdateMaillist();
            var report = m.sendingMail(this.maillist);
            ReportBrowser.DocumentText = report.Data;
            resultText.Text = report.Message + "\n"
                                         + report.ExceptionMessage + "\n"
                                         + "=======================================" + "\n"
                                         + report.ExceptionInnerStackTrace + "\n"
                                         + "=======================================" + "\n"
                                         + report.ExceptionInnerMessage + "\n";
        }

        private void SaveSetting()
        {
            UpdateMaillist();

            //Create the object

            Configuration config = ConfigurationManager.OpenExeConfiguration(ConfigurationUserLevel.None);

            config.AppSettings.Settings["SMTPServer"].Value = maillist.SMTPServer;
            config.AppSettings.Settings["SMTPPort"].Value = maillist.SMTPPort.ToString();

            config.AppSettings.Settings["SMTPUser"].Value = maillist.SMTPCredentical.UserName;
            config.AppSettings.Settings["SMTPPassword"].Value = maillist.SMTPCredentical.Password;

            config.AppSettings.Settings["Subject"].Value = maillist.Subject;
            config.AppSettings.Settings["MailFrom"].Value = maillist.MailFrom.Address;
            config.AppSettings.Settings["MailFromName"].Value = maillist.MailFrom.DisplayName;

            config.AppSettings.Settings["ReportUrl"].Value = maillist.ReportUrl;

            config.AppSettings.Settings["ReportUser"].Value = maillist.ReportCredentical.UserName;
            config.AppSettings.Settings["ReportPassword"].Value = maillist.ReportCredentical.Password;

            // Get the current configuration file.
            //save to apply changes
            config.Save(ConfigurationSaveMode.Modified);
            ConfigurationManager.RefreshSection("appSettings");
        }

        private void _saveSetting_Click(object sender, EventArgs e)
        {
            SaveSetting();
        }

        private void _mailTo_KeyUp(object sender, KeyEventArgs e)
        {
            if (m.IsValidEmail(_mailTo.Text))
            {
                _sendReport.Enabled = true;
            }
            else
            {
                _sendReport.Enabled = false;
            }
        }
    }
}