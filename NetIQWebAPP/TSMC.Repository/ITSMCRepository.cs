using TSMC.Models;
using TSMC.ViewModels;
using System.Collections.Generic;
namespace TSMC.Repository
{
    public interface ITSMCRepository
    {
        string getNameByLoginID(string _loginID);

        bool IsUserInRole(string username, string roleName);
        string[] GetRoleForUser(string _loginId);


        ViewMaillist GetMyMaillist(string _loginId);
        List<ViewMaillist> GetAllMaillist();
        List<ViewMaillist> GetTSMCALL();
        List<ViewMaillist> GetTSMCDept();
        List<ViewMaillist> GetTSMCEmp(string deptID);
        OperationStatus UpdateMaillist(string id, string type, bool ischecked);

        OperationStatus GetMaillist(MaillistType type);

        OperationStatus MaillingLog(OperationStatus _optStatus);

        Employee GetTSMCByLoginID(string _loginID);

        OperationStatus DBMaintenance();
        List<Maillog> GetMaillog();
    }
}