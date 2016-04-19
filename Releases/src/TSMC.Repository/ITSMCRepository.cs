using System.Collections.Generic;
using TSMC.Models;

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
    }
}