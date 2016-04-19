using System.Collections.Generic;
using TSMC.Models;
using TSMC.ViewModels;

namespace TSMC.Repository
{
    public interface ITSMCRepository
    {
        OperationStatus DBMaintenance(int? expiredDay);

        List<ViewMaillist> GetAllMaillist();

        OperationStatus GetMaillist(MaillistType type);

        List<Maillog> GetMaillog();

        ViewMaillist GetMyMaillist(string _loginId);

        string getNameByLoginID(string _loginID);

        string[] GetRoleForUser(string _loginId);

        List<ViewMaillist> GetTSMCALL();

        Employee GetTSMCByLoginID(string _loginID);

        List<ViewMaillist> GetTSMCDept();

        List<ViewMaillist> GetTSMCEmp(string deptID);

        bool IsUserInRole(string username, string roleName);

        OperationStatus MaillingLog(OperationStatus _optStatus);

        OperationStatus UpdateMaillist(string id, string type, bool ischecked);
    }
}