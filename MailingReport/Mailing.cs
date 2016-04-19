using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Net;
using System.IO;
using System.Net.Mail;

namespace MailingReport
{
    class Mailing : IMailing
    {

        public void SendReport()
        {
            //http://www.csharp-station.com/howto/httpwebfetch.aspx

            // used to build entire input
            StringBuilder sb = new StringBuilder();

            // used on each read operation
            byte[] buf = new byte[8192];

            // prepare the web page we will be asking for
            HttpWebRequest request = (HttpWebRequest)
                WebRequest.Create("http://localhost:49591/home/EventState");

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
            while (count > 0); // any more data to read?
            //resultText.Text = sb.ToString();
            /*
            //http://s.yanghao.org/program/viewdetail.php?i=40930
            WebBrowser webb = new WebBrowser();
            webb.Navigate("about:blank");
            HtmlDocument htmldoc = webb.Document.OpenNew(true);
            htmldoc.Write(sb.ToString());
            htmldoc.
            */
            sendingMail(
                new MailAddress("slowhand_huang@foreshow.com.tw", "NetIQ Reports"),
                new MailAddress("slowhand_huang@foreshow.com.tw", "Slowhand"),
                "NetIQ Reports",
                sb.ToString()
                );

        }


        private void sendingMail(
            MailAddress fromAddress,
            MailAddress toAddress,
            string subject,
            string body)
        {

            //http://stackoverflow.com/questions/32260/sending-email-in-net-through-gmail
            //http://snowdaily.pixnet.net/blog/post/83196205-asp.net-c%23-mail-%E7%99%BC%E9%80%81
            var smtp = new SmtpClient
            {
                Host = "mail.foreshow.com.tw",
                Port = 25,
                DeliveryMethod = SmtpDeliveryMethod.Network,
                UseDefaultCredentials = false,
                Credentials = new NetworkCredential(fromAddress.Address, "zj6vu.4")
            };
            //http://csharp.net-informations.com/communications/csharp-html-email.htm
            var message = new MailMessage()
            {
                Subject = subject,
                Body = body,
                IsBodyHtml = true,
                BodyEncoding = System.Text.Encoding.UTF8
            };
            message.From = fromAddress;
            message.Subject = subject;

            //looping...
            message.Bcc.Add(toAddress);
            //message.Bcc.Add(toAddress);

            smtp.Send(message);

        }

      
    }
}
