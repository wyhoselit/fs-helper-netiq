using System.Collections.Generic;
using TSMC.Models;

namespace MailingReport
{
    internal interface IMailing
    {
        OperationStatus SendReport(List<string> consoleInput);

        OperationStatus sendingMail(Maillist m);

        Maillist Maillist();

        bool IsValidEmail(string email);
    }
}