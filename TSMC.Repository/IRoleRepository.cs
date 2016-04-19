using System;
using System.Collections.Generic;

using NetIQWebAPP.Models;
using TSMC.Models;
using TSMC.ViewModels;

namespace TSMC.Repository
{
    public interface IRoleRepository
    {
        TSMC.Models.OperationStatus DBMaintenance();

        List<Role> GetActiveRole();

        List<ViewRole> GetAllRole();

        TopGroups GetGroupList();

        QDBObject GetQDBObject(int objID);

        Role GetRole(int roleid);

        List<Employee> GetRoleEmp(int roleid);

        List<ViewMembers> GetTSMCDept(int roleid);

        List<ViewMembers> GetTSMCEmp(int roleid, string deptid);

        List<Role> GetUserRoles(Employee e);
        TSMC.Models.OperationStatus MemberUpdate(int roleid, string deptid, string empid, Boolean ischecked);
        TSMC.Models.OperationStatus AddRole(Role role);
    }
}