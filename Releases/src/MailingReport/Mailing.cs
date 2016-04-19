using System;
using System.Collections;
using System.Collections.Generic;
using System.Configuration;
using System.IO;
using System.Net;
using System.Net.Mail;
using System.Net.Mime;
using System.Text;
using TSMC.Models;
using TSMC.Repository;

namespace MailingReport
{
    internal class Mailing : IMailing
    {
        public bool IsValidEmail(string email)
        {
            try
            {
                var addr = new MailAddress(email);
                return true;
            }
            catch
            {
                return false;
            }
        }

        public Maillist Maillist()
        {
            Maillist Maillist = new Maillist();

            Maillist.SMTPServer = ConfigurationManager.AppSettings["SMTPServer"];
            Maillist.SMTPPort = int.Parse(ConfigurationManager.AppSettings["SMTPPort"]);
            if (!String.IsNullOrEmpty(ConfigurationManager.AppSettings["SMTPUser"]))
            {
                Maillist.SMTPCredentical.UserName = ConfigurationManager.AppSettings["SMTPUser"].ToString();
                Maillist.SMTPCredentical.Password = ConfigurationManager.AppSettings["SMTPPassword"].ToString();
            }

            Maillist.Subject = ConfigurationManager.AppSettings["Subject"];
            Maillist.MailFrom = new MailAddress(ConfigurationManager.AppSettings["MailFrom"], ConfigurationManager.AppSettings["MailFromName"]);

            Maillist.ReportUrl = ConfigurationManager.AppSettings["ReportUrl"];
            if (!String.IsNullOrEmpty(ConfigurationManager.AppSettings["ReportUser"]))
            {
                Maillist.ReportCredentical.UserName = ConfigurationManager.AppSettings["ReportUser"];
                Maillist.ReportCredentical.Password = ConfigurationManager.AppSettings["ReportPassword"];
            }

            return Maillist;
        }

        public OperationStatus SendReport(List<string> consoleInputs)
        {
            var optStatus = new OperationStatus { Status = true };
            try
            {
                using (var _tsmcRepo = new TSMCRepository())
                {
                    var _optStatus = new OperationStatus { Status = true };

                    if (consoleInputs.Contains("daily"))
                    {
                        Maillist m = new Mailing().Maillist();

                        if (!String.IsNullOrEmpty(ConfigurationManager.AppSettings["MailTo"]))
                        {
                            m.Mailto = new MailAddress(ConfigurationManager.AppSettings["MailTo"], ConfigurationManager.AppSettings["MailToName"]);
                        }
                        _optStatus = _tsmcRepo.GetMaillist(MaillistType.Daily);
                        if (!_optStatus.Status)
                        {
                            return optStatus;
                        }
                        else
                        {
                            var yesterday = DateTime.Today.AddDays(-1).ToString("yyyy-MM-dd");
                            m.ReportUrl = m.ReportUrl + "?startDate=" + yesterday + "&endDate=" + yesterday;

                            m.Subject = m.Subject.Replace("[TYPE]", "Daily").Replace("[DATE]", DateTime.Today.AddDays(-1).ToString("MM-dd"));

                            // Todo get Maillist from db;
                            //            m.Mailtos.Add(databasemail);
                            IList _emps = (IList)_optStatus.OperationID;

                            foreach (Employee emp in _emps)
                            {
                                m.Mailtos.Add(new MailAddress(emp.TW_EMAIL_ADDRESS, emp.NAME));
                            }
                            if (m.Mailto == null && m.Mailtos.Count == 0)
                            {
                                Console.WriteLine("Daily Report has no Reicept Define");
                            }
                            var sendStatus = sendingMail(m);
                            if (!sendStatus.Status)
                            {
                                optStatus.Status = sendStatus.Status;
                                optStatus.Message += sendStatus.Message;
                            }
                            _tsmcRepo.MaillingLog(sendStatus);
                        }
                    }
                    if (consoleInputs.Contains("weekly"))
                    {
                        Maillist m = new Mailing().Maillist();

                        if (!String.IsNullOrEmpty(ConfigurationManager.AppSettings["MailTo"]))
                        {
                            m.Mailto = new MailAddress(ConfigurationManager.AppSettings["MailTo"], ConfigurationManager.AppSettings["MailToName"]);
                        }
                        _optStatus = _tsmcRepo.GetMaillist(MaillistType.Weekly);
                        if (!_optStatus.Status)
                        {
                            return _optStatus;
                        }
                        else
                        {
                            var lastFirstDate = DateUtilities.GetStartOfLastWeek().ToString("yyyy-MM-dd");
                            var lastEndDate = DateUtilities.GetEndOfLastWeek().ToString("yyyy-MM-dd");
                            m.ReportUrl = m.ReportUrl + "?startDate=" + lastFirstDate + "&endDate=" + lastEndDate;
                            var filterDate = String.Format("{0} - {1}",
                                                                            DateUtilities.GetStartOfLastWeek().ToString("MM/dd")
                                                                            , DateUtilities.GetEndOfLastWeek().ToString("MM/dd"));
                            m.Subject = m.Subject.Replace("[TYPE]", "Weekly").Replace("[DATE]", filterDate);

                            // Todo get Maillist from db;
                            //            m.Mailtos.Add(databasemail);
                            IList _emps = (IList)_optStatus.OperationID;

                            foreach (Employee emp in _emps)
                            {
                                m.Mailtos.Add(new MailAddress(emp.TW_EMAIL_ADDRESS, emp.NAME));
                            }
                            if (m.Mailto == null && m.Mailtos.Count == 0)
                            {
                                Console.WriteLine("Weekly Report has no Reicept Define");
                            }
                            var sendStatus = sendingMail(m);
                            if (!sendStatus.Status)
                            {
                                optStatus.Status = sendStatus.Status;
                                optStatus.Message += sendStatus.Message;
                            }
                            optStatus = sendStatus;
                            _tsmcRepo.MaillingLog(sendStatus);
                        }
                    }
                    if (consoleInputs.Contains("monthly"))
                    {
                        Maillist m = new Mailing().Maillist();

                        if (!String.IsNullOrEmpty(ConfigurationManager.AppSettings["MailTo"]))
                        {
                            m.Mailto = new MailAddress(ConfigurationManager.AppSettings["MailTo"], ConfigurationManager.AppSettings["MailToName"]);
                        }
                        _optStatus = _tsmcRepo.GetMaillist(MaillistType.Monthly);
                        if (!_optStatus.Status)
                        {
                            return _optStatus;
                        }
                        else
                        {
                            var lastFirstDate = DateUtilities.GetStartOfLastMonth().ToString("yyyy-MM-dd");
                            var lastEndDate = DateUtilities.GetEndOfLastMonth().ToString("yyyy-MM-dd");
                            m.ReportUrl = m.ReportUrl + "?startDate=" + lastFirstDate + "&endDate=" + lastEndDate;

                            var filterDate = String.Format("{0} - {1}",
                                                                            DateUtilities.GetStartOfLastMonth().ToString("MM/dd")
                                                                            , DateUtilities.GetEndOfLastMonth().ToString("MM/dd"));
                            m.Subject = m.Subject.Replace("[TYPE]", "Monthly").Replace("[DATE]", filterDate);

                            // Todo get Maillist from db;
                            //            m.Mailtos.Add(databasemail);
                            IList _emps = (IList)_optStatus.OperationID;

                            foreach (Employee emp in _emps)
                            {
                                m.Mailtos.Add(new MailAddress(emp.TW_EMAIL_ADDRESS, emp.NAME));
                            }
                            if (m.Mailto == null && m.Mailtos.Count == 0)
                            {
                                Console.WriteLine("Monthly Report has no Reicept Define");
                            }
                            var sendStatus = sendingMail(m);
                            if (!sendStatus.Status)
                            {
                                optStatus.Status = sendStatus.Status;
                                optStatus.Message += sendStatus.Message;
                            }
                            _tsmcRepo.MaillingLog(sendStatus);
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                optStatus = OperationStatus.CreateFromException(
                                                                    String.Format("Problem Sending Mail. \nCommand args: {0}",
                                                                    consoleInputs.ToString()
                                                                    ), ex);
            }

            return optStatus;
        }

        private OperationStatus getWebReport(string url, NetworkCredential auth)
        {
            var opStatus = new OperationStatus { Status = true };

            // used to build entire input
            StringBuilder sb = new StringBuilder();

            // used on each read operation
            byte[] buf = new byte[8192];

            // prepare the web page we will be asking for
            HttpWebRequest request = (HttpWebRequest)
                WebRequest.Create(url);
            if (auth.UserName == null || String.IsNullOrEmpty(auth.UserName))
            {
                request.UseDefaultCredentials = true;
            }
            else
            {
                request.Credentials = auth;
            }
            request.PreAuthenticate = true;

            try
            {
                // execute the request
                HttpWebResponse response = (HttpWebResponse)
                    request.GetResponse();

                // we will read data via the response stream
                Stream resStream = response.GetResponseStream();

                string tempString = null;
                int count = 0;

                do
                {
                    // fill the buffer with data
                    count = resStream.Read(buf, 0, buf.Length);

                    // make sure we read some data
                    if (count != 0)
                    {
                        // translate from bytes to ASCII text
                        tempString = Encoding.UTF8.GetString(buf, 0, count);

                        // continue building the string
                        sb.Append(tempString);
                    }
                }
                while (count > 0);
                opStatus.Data = sb.ToString();
                return opStatus;
            }
            catch (WebException we)
            {
                return OperationStatus.CreateFromException("Get Report Web Error: " + "\n"
                                                                                                + "Report URL: " + url + "\n"
                                                                                              , we);
            }
            catch (Exception e)
            {
                return OperationStatus.CreateFromException("Get Report Web Error: " + "\n"
                                                                                                + "Report URL: " + url + "\n"
                                                                                                , e);
            }
        }

        public OperationStatus sendingMail(Maillist m)
        {
            var opStatus = new OperationStatus { Status = true };

            var smtp = new SmtpClient
            {
                Host = m.SMTPServer,
                Port = m.SMTPPort,
                DeliveryMethod = SmtpDeliveryMethod.Network,
            };
            if (m.SMTPCredentical.UserName == null || String.IsNullOrEmpty(m.SMTPCredentical.UserName))
            {
                smtp.UseDefaultCredentials = true;
            }
            else
            {
                smtp.UseDefaultCredentials = false;
                smtp.Credentials = m.SMTPCredentical;
            }
            var message = new MailMessage()
            {
                IsBodyHtml = true,
                BodyEncoding = System.Text.Encoding.UTF8
            };
            message.Subject = m.Subject;
            message.From = m.MailFrom;

            //looping...
            if (m.Mailto != null)
            {
                message.To.Add(m.Mailto);
            }

            //message.Bcc.Add(toAddress);
            foreach (var to in m.Mailtos)
            {
                message.To.Add(to);
            }
            if (message.To.Count == 0 && message.Bcc.Count == 0)
            {
                var errStatus = OperationStatus.CreateFromException("No receipties  define. ", null);
                errStatus.OperationID = message;
                return errStatus;
            }
            var getReport = getWebReport(m.ReportUrl, m.ReportCredentical);
            if (!getReport.Status)
            {
                getReport.OperationID = message;
                return getReport;
            }
            var reportData = getReport.Data;

            using (AlternateView mailbody =
                        AlternateView.CreateAlternateViewFromString(
                            reportData,
                            message.BodyEncoding,
                            message.IsBodyHtml ? "text/html" : null))
            {
                mailbody.TransferEncoding =
                    TransferEncoding.QuotedPrintable;
                message.AlternateViews.Add(mailbody);
                try
                {
                    smtp.Send(message);
                    message.Body = reportData;
                    opStatus.OperationID = message;
                    return opStatus;
                }
                catch (SmtpException ex)
                {
                    var errStatus = OperationStatus.CreateFromException("Get Send Error: " + "\n"
                                                                                                + "SMTP Host: " + smtp.Host + "\n"
                                                                                                , ex);
                    message.Body = reportData;
                    errStatus.OperationID = message;
                    return errStatus;
                }
            }
        }
    }
}