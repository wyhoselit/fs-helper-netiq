using System;
using System.Collections.Generic;
using System.Linq;
using NetIQWebAPP.Models;
using NetIQWebAPP.Repository;
using TSMC.Models;
using TSMC.ViewModels;

namespace TSMC.Repository
{
    public class RoleRepository : RepositoryBase<TSMCDBContext>, IRoleRepository
    {
        private IQDBRepository _qdbRepo = new QDBRepository();
        private QDBContext _qdbContext = new QDBContext();

        public TSMC.Models.OperationStatus DBMaintenance()
        {
            var _optStatus = new TSMC.Models.OperationStatus { Status = true };
            try
            {
                var _db = DataContext;
                _optStatus.Message += String.Format("{0}: Maintenance RoleMember Record Start.\n", DateTime.Now.ToString("MMM/dd hh:mm:ss"));

                    //clean maillist
                    var _emp = _db.Employees.ToList();
                    var rolemember = _db.RoleMembers
                                                        .Where(r => !(r.EMPLID == null || r.EMPLID == String.Empty))
                                                        .ToList();
                    var excludeRoleMember = rolemember
                                                                        .Where(r => !_emp.Select(e => new { e.EMPLID, e.DEPTID })
                                                                            .Contains(new { r.EMPLID, r.DEPTID }))
                                                                            .ToList();
                    if (excludeRoleMember.Count > 0)
                    {
                        _optStatus.Message += String.Format("\t Number of RoleMember Deleted: {0} .\n", excludeRoleMember.Count);
                        excludeRoleMember.ForEach(r => _db.RoleMembers.Remove(r));

                        _db.SaveChanges();
                    }
                    _optStatus.Message += String.Format("{0}: Maintenance RoleMember Record Complete.\n", DateTime.Now.ToString("MMM/dd hh:mm:ss"));
                
            }
            catch (Exception e)
            {
                return TSMC.Models.OperationStatus.CreateFromException("Maintenance Error:"
                                                                                                         , e);
            }

            return _optStatus;
        }

        public Role GetRole(int roleid)
        {
            return DataContext.Roles.Find(roleid);
        }

        public List<Employee> GetRoleEmp(int roleid)
        {
            var _db = DataContext;
            var _emp = new List<Employee>();

            var userRoles = (from rm in _db.RoleMembers
                             where
                                 (rm.EMPLID != String.Empty || rm.EMPLID != null)
                                 && (rm.active == true)
                                 && rm.RoleId == roleid
                             join e in _db.Employees on rm.EMPLID equals e.EMPLID
                             select e
                            ).ToList();
            _emp.AddRange(userRoles);

            var depRoles = (
                from rm in _db.RoleMembers
                where
                    (rm.EMPLID == String.Empty || rm.EMPLID == null)
                    && (rm.active == true)
                    && rm.RoleId == roleid
                join d in _db.Departments on rm.DEPTID equals d.DEPTID
                join e in _db.Employees on d.DEPTID equals e.DEPTID
                select e
                ).ToList();

            _emp.AddRange(depRoles);

            return _emp.Distinct().ToList();
        }

        public List<Role> GetUserRoles(Employee e)
        {
            //var roleList = new List<Role>();
            var _db = DataContext;

            var roleList = (from r in _db.Roles
                            join rm in _db.RoleMembers on r.RoleId equals rm.RoleId
                            where r.active == true && rm.active == true
                                        &&
                                            (
                                                (rm.EMPLID == e.EMPLID && rm.DEPTID == e.DEPTID)
                                                || ((rm.EMPLID == String.Empty || rm.EMPLID == null) && rm.DEPTID == e.DEPTID)
                                                )
                            select r).ToList();

            return roleList.Distinct().OrderBy(r => r.RoleName).ToList();
        }

        public List<Role> GetActiveRole()
        {
            var _activeRole = DataContext.Roles.Where(r => r.active == true).ToList();

            return _activeRole;
        }

        public List<ViewRole> GetAllRole()
        {
            var _allRole = new List<ViewRole>();
            var _db = DataContext;

            foreach (var role in _db.Roles.ToList())
            {
                ViewRole r = new ViewRole();
                r.Role = role;
                r.Root = _qdbRepo.GetObject(role.rootid);
                _allRole.Add(r);
            }

            return _allRole;
        }

        public TSMC.Models.OperationStatus MemberUpdate(int roleid, string deptid, string empid, Boolean ischecked)
        {
            var _optStatus = new TSMC.Models.OperationStatus { Status = true };
            using (var _db = DataContext)
            {
                try
                {
                    var rolemember = new RoleMember();

                    var role = _db.Roles.First(r => r.RoleId == roleid);
                    if (role == null)
                    {
                        return TSMC.Models.OperationStatus.CreateFromException("Cant find Role information for " + roleid, null);
                    }
                    var dept = _db.Departments.First(d => d.DEPTID.Equals(deptid, StringComparison.CurrentCultureIgnoreCase));
                    if (dept == null) return TSMC.Models.OperationStatus.CreateFromException("Cant find department information for " + deptid, null);
                    if (empid.Equals("ALL"))
                    {
                        //Add Department
                        rolemember = _db.RoleMembers.FirstOrDefault(

                                                            rm => rm.RoleId == role.RoleId
                                                                        && rm.DEPTID == dept.DEPTID
                                                                        && (rm.EMPLID == String.Empty || rm.EMPLID == null)
                                                        )
                                                ?? new RoleMember
                                                {
                                                    RoleId = role.RoleId,
                                                    DEPTID = dept.DEPTID,
                                                    EMPLID = String.Empty,
                                                    active = false,
                                                    IsManager = false,
                                                };
                    }
                    else
                    {
                        var emp = _db.Employees.First(e => e.EMPLID.Equals(empid, StringComparison.CurrentCultureIgnoreCase));
                        if (emp == null) return TSMC.Models.OperationStatus.CreateFromException("Cant find employee information for " + empid, null);
                        rolemember = _db.RoleMembers.FirstOrDefault(

                                                                rm => rm.RoleId == role.RoleId
                                                                            && rm.DEPTID == dept.DEPTID
                                                                            && (rm.EMPLID == emp.EMPLID)
                                                            )
                                                    ?? new RoleMember
                                                    {
                                                        RoleId = role.RoleId,
                                                        DEPTID = emp.DEPTID,
                                                        EMPLID = emp.EMPLID,
                                                        active = false,
                                                        IsManager = false,
                                                    };
                    }
                    if (rolemember.DEPTID == null) return TSMC.Models.OperationStatus.CreateFromException("Role Member Init something wrong for department " + deptid, null);
                    rolemember.active = ischecked;
                    if (rolemember.ID != 0)
                    {
                        _db.RoleMembers.Attach(rolemember);
                        _db.Entry(rolemember).State = System.Data.EntityState.Modified;
                    }
                    else
                    {
                        _db.RoleMembers.Add(rolemember);
                    }

                    _db.SaveChanges();
                    _optStatus.OperationID = rolemember;
                }
                catch (Exception e)
                {
                    return TSMC.Models.OperationStatus.CreateFromException("Update Member Error:"
                                                                                                         , e);
                }
            }
            return _optStatus;
        }

        public List<ViewMembers> GetTSMCDept(int roleid)
        {
            using (var _db = DataContext)
            {
                var _tsmcDep = new List<ViewMembers>();
                _tsmcDep = (from d in _db.Departments
                            join rlist in _db.RoleMembers on new { dep = d.DEPTID, emp = String.Empty, roleid = roleid } equals new { dep = rlist.DEPTID, emp = rlist.EMPLID, roleid = rlist.RoleId } into deprolelist
                            from dr in deprolelist.DefaultIfEmpty()
                            select new ViewMembers
                            {
                                department = d,
                                roleMember = dr
                            }).ToList();

                return _tsmcDep;
            }
        }

        public List<ViewMembers> GetTSMCEmp(int roleid, string deptid)
        {
            var emp = new List<ViewMembers>();
            using (var _db = DataContext)
            {
                emp = (from e in _db.Employees
                       where (e.DEPTID == deptid)
                       join d in _db.Departments on e.DEPTID equals d.DEPTID
                       join rlist in _db.RoleMembers on new { dep = d.DEPTID, emp = e.EMPLID, roleid = roleid } equals new { dep = rlist.DEPTID, emp = rlist.EMPLID, roleid = rlist.RoleId } into member
                       from um in member.DefaultIfEmpty()
                       select new ViewMembers
                       {
                           employee = e,
                           department = d,
                           roleMember = um
                       }).ToList();
            }
            return emp;
        }

        public QDBObject GetQDBObject(int objID)
        {
            return _qdbRepo.GetObject(objID);
        }

        public TopGroups GetGroupList()
        {
            var tg = new TopGroups();
            using (var _db = _qdbContext)
            {
                var g = (from vh in _db.ViewHierarchies
                               .Include("Object")
                         where vh.ViewID == 0
                         &&
                         (
                              vh.Object.RootMachineObjID.HasValue == false
                         )
                         select vh).ToList();
                foreach (var item in g)
                {
                    tg.Groups.Add(
                           new TopGroup
                           {
                               ObjID = item.ObjID,
                               Name = item.Object.Name
                           }
                        );
                }
            }

            return tg;
        }

        public TSMC.Models.OperationStatus AddRole(Role role)
        {
            var _optStatus = new TSMC.Models.OperationStatus { Status = true };
            using (var _db = DataContext)
            {
                try
                {
                    if (_db.Roles.Any(r => r.RoleName.ToLower().Equals(role.RoleName.ToLower()) && r.RoleId != role.RoleId))
                    {
                        _optStatus.Status = false;
                        _optStatus.Message = "Role with the name '" + role.RoleName + "' already exists";
                        return _optStatus;
                    }
                    if (role.RoleId != 0)
                    {
                        _db.Roles.Attach(role);
                        _db.Entry(role).State = System.Data.EntityState.Modified;
                    }
                    else
                    {
                        _db.Roles.Add(role);
                    }
                    _db.SaveChanges();
                    _optStatus.OperationID = role;
                }
                catch (Exception e)
                {
                    return TSMC.Models.OperationStatus.CreateFromException("Add Role Error.", e);
                }
            }

            return _optStatus;
        }
    }
}