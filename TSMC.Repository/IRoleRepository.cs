using System;
using System.Collections.Generic;

using NetIQWebAPP.Models;
using TSMC.Models;
using TSMC.ViewModels;

namespace TSMC.Repository
{
    public interface IRoleRepository
    {
        Role GetRole(int roleid);

        List<Role> GetUserRoles(Employee e);

        List<ViewRole> GetAllRole();

        List<Role> GetActiveRole();

        TopGroups GetGroupList();

        QDBObject GetQDBObject(int objID);

        List<ViewMembers> GetTSMCDept(int roleid);

        List<ViewMembers> GetTSMCEmp(int roleid, string deptid);

        List<Employee> GetRoleEmp(int roleid);

        TSMC.Models.OperationStatus MemberUpdate(int roleid, string deptid, string empid, Boolean ischecked);
        
        TSMC.Models.OperationStatus DBMaintenance();

    }
}