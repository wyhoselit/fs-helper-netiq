using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using TSMC.Models;

namespace MailingReport
{
    interface IMailing
    {
        OperationStatus SendReport(List<string> consoleInput);
        OperationStatus sendingMail(Maillist m);
        Maillist Maillist();
        bool IsValidEmail(string email);

    }
}
