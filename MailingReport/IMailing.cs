using System.Collections.Generic;
using TSMC.Models;

namespace MailingReport
{
    internal interface IMailing
    {
        bool IsValidEmail(string email);

        Maillist Maillist();

        OperationStatus sendingMail(Maillist m);

        OperationStatus SendReport(List<string> consoleInput);
    }
}