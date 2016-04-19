using System;
using System.Collections.Generic;
using System.Data.Objects.SqlClient;
using System.Linq;
using System.Net.Mail;
using TSMC.Models;
using TSMC.ViewModels;

using System.Data;


namespace TSMC.Repository
{
    public class TSMCRepository : RepositoryBase<TSMCDBContext>, ITSMCRepository
    {
        public OperationStatus DBMaintenance(int? expiredDay = 90)
        {
            var _optStatus = new OperationStatus { Status = true };
            try
            {
                var _db = DataContext;
                _optStatus.Message += String.Format("{0}: Maintenance Maillist Record Start.\n", DateTime.Now.ToString("MMM/dd hh:mm:ss"));

                //clean maillist
                var _emp = _db.Employees.ToList();
                var maillist = _db.Maillists
                                             .Where(r => !(r.EMPLID == null || r.EMPLID == String.Empty))
                                            .ToList();
                var excludeMaillist = maillist
                                                    .Where(m => !_emp.Select(e => new { e.EMPLID, e.DEPTID })
                                                        .Contains(new { m.EMPLID, m.DEPTID }))
                                                        .ToList();
                if (excludeMaillist.Count > 0)
                {
                    _optStatus.Message += String.Format("\t  Number of Maillist Deleted: {0} .\n", excludeMaillist.Count);
                    excludeMaillist.ToList().ForEach(e => _db.Maillists.Remove(e));
                    _db.SaveChanges();
                }
                _optStatus.Message += String.Format("{0}: Maintenance Maillist Record Complete.\n", DateTime.Now.ToString("MMM/dd hh:mm:ss"));

                //clean Maillog over 3month
                _optStatus.Message += String.Format("{0}: Maintenance Maillog Record Start.\n", DateTime.Now.ToString("MMM/dd hh:mm:ss"));
                var maillogExpired = _db.Maillogs
                                                                .Where(ml => ml.MailTime < SqlFunctions.DateAdd("Day", -expiredDay, DateTime.Now))
                                                                .ToList();
                if (maillogExpired.Count > 0)
                {
                    _optStatus.Message += String.Format("\t  Number of Maillog Deleted: {0} .\n", maillogExpired.Count);
                    maillogExpired.ToList().ForEach(ml => _db.Maillogs.Remove(ml));
                    _db.SaveChanges();
                }
                _optStatus.Message += String.Format("{0}: Maintenance Maillog Record Complete.\n", DateTime.Now.ToString("MMM/dd hh:mm:ss"));
            }
            catch (Exception e)
            {
                return OperationStatus.CreateFromException("Maintenance Error:"
                                                                                                         , e);
            }

            return _optStatus;
        }

        public string get_TWUsername(string _loginId)
        {
            return _loginId.Split('\\')[1] ?? _loginId;
        }

        public List<ViewMaillist> GetAllMaillist()
        {
            using (var _db = DataContext)
            {
                
                var _allMaillist = new List<ViewMaillist>();

                _allMaillist = (from ml in _db.Maillists
                                where ml.EMPLID != String.Empty || ml.EMPLID != null
                                join e in _db.Employees on ml.EMPLID equals e.EMPLID
                                join d in _db.Departments on ml.DEPTID equals d.DEPTID
                                select new ViewMaillist
                                {
                                    maillist = ml,
                                    employee = e,
                                    department = d
                                }).ToList();
                _allMaillist.AddRange((from ml in _db.Maillists
                                       where ml.EMPLID == String.Empty || ml.EMPLID == null
                                       join d in _db.Departments on ml.DEPTID equals d.DEPTID
                                       select new ViewMaillist
                                       {
                                           maillist = ml,
                                           department = d
                                       }).ToList());

                return _allMaillist;
            }

        }

        public OperationStatus GetMaillist(MaillistType type)
        {
            var _optStatus = new OperationStatus { Status = true };

            var _db = DataContext;

            var _emp = new List<Employee>();

            var userMaillists = (from ml in _db.Maillists
                                 where
                                     (ml.EMPLID != String.Empty || ml.EMPLID != null)
                                     && (ml.active == true)
                                     && (
                                         (ml.DailyReport == true && type == MaillistType.Daily)
                                         || (ml.MonthlyReport == true && type == MaillistType.Monthly)
                                         || (ml.WeeklyReport == true && type == MaillistType.Weekly)
                                                     )
                                 join e in _db.Employees on ml.EMPLID equals e.EMPLID
                                 select e
                            ).ToList();
            _emp.AddRange(userMaillists);

            var depMaillists = (
                from ml in _db.Maillists
                where
                    (ml.EMPLID == String.Empty || ml.EMPLID == null)
                    && (ml.active == true)
                    && (
                        (ml.DailyReport == true && type == MaillistType.Daily)
                        || (ml.MonthlyReport == true && type == MaillistType.Monthly)
                        || (ml.WeeklyReport == true && type == MaillistType.Weekly)
                                    )
                join d in _db.Departments on ml.DEPTID equals d.DEPTID
                join e in _db.Employees on d.DEPTID equals e.DEPTID
                select e
                ).ToList();

            _emp.AddRange(depMaillists);

            _optStatus.OperationID = _emp.Distinct().ToList();

            return _optStatus;
        }

        public List<Maillog> GetMaillog()
        {
            using (var _db = DataContext)
            {
                return _db.Maillogs.ToList();
            }
        }
        public ViewMaillist GetMyMaillist(string _loginId)
        {
            var twusername = get_TWUsername(_loginId);

            var emp = (from e in DataContext.Employees
                       join dep in DataContext.Departments
                       on e.DEPTID equals dep.DEPTID
                       where e.TW_USERNAME == twusername
                       select (new ViewEmpDetail
                       {
                           employee = e,
                           department = dep
                       }
                       )).FirstOrDefault();
            if (emp != null)
            {
                var mlist = DataContext.Maillists
                                    .FirstOrDefault(m => m.EMPLID == emp.employee.EMPLID && m.DEPTID == emp.employee.DEPTID)
                                    ;
                if (mlist != null)
                {
                    return new ViewMaillist
                    {
                        maillist = mlist,
                        department = emp.department,
                        employee = emp.employee
                    };
                }
                else
                {
                    return new ViewMaillist
                    {
                        maillist = new Maillist
                     {
                         DEPTID = emp.employee.DEPTID,
                         EMPLID = emp.employee.EMPLID,
                         active = false,
                         DailyReport = false,
                         WeeklyReport = false,
                         MonthlyReport = false,
                         IsManager = false
                     },
                        department = emp.department,
                        employee = emp.employee,
                    };
                }
            }
            else
            {
                return new ViewMaillist();
            }
        }

        public string getNameByLoginID(string _loginId)
        {
            using (DataContext)
            {
                var loginname = get_TWUsername(_loginId);

                var _twUserName = DataContext.Employees
                                                        .FirstOrDefault(e => e.TW_USERNAME == loginname);
                if (_twUserName == null)
                {
                    return loginname;
                }
                return _twUserName.NAME;
            }
        }

        public string[] GetRoleForUser(string _loginId)
        {
            using (DataContext)
            {
                var _roles = new List<string>() { };

                var loginname = get_TWUsername(_loginId);
                Employee emp = DataContext.Employees.FirstOrDefault(
                                                e => e.TW_USERNAME.Equals(loginname, StringComparison.CurrentCultureIgnoreCase)
                                );
                if (DataContext.Maillists.Any(m => m.IsManager == true && m.active == true))
                {
                    if (DataContext.Maillists.Any(m => m.EMPLID == emp.EMPLID && m.IsManager == true && m.active == true))
                        _roles.Add("MaillistAdm");
                }
                else
                    _roles.Add("MaillistAdm");

                return _roles.ToArray();
            }
            
        }

        public List<ViewMaillist> GetTSMCALL()
        {
            using (DataContext)
            {
                var _allTSMC = new List<ViewMaillist>();
                _allTSMC = (from e in DataContext.Employees
                            join d in DataContext.Departments on e.DEPTID equals d.DEPTID
                            join mlist in DataContext.Maillists on e.EMPLID equals mlist.EMPLID into usermaillist
                            from um in usermaillist.DefaultIfEmpty()
                            select new ViewMaillist
                            {
                                employee = e,
                                department = d,
                                maillist = um
                            }).ToList();

                return _allTSMC;
            }
        }

        public Employee GetTSMCByLoginID(string _loginId)
        {
            using (DataContext)
            {
                var loginname = get_TWUsername(_loginId);

                var _emp = DataContext.Employees
                                .FirstOrDefault(e => e.TW_USERNAME == loginname);
            return _emp;
            }
            
        }
        public List<ViewMaillist> GetTSMCDept()
        {
            using (var _db = DataContext)
            {
                var _tsmcDep = new List<ViewMaillist>();
                _tsmcDep = (from d in _db.Departments
                            join mlist in _db.Maillists on new { dep = d.DEPTID, emp = String.Empty } equals new { dep = mlist.DEPTID, emp = mlist.EMPLID } into depmaillist
                            from dm in depmaillist.DefaultIfEmpty()
                            select new ViewMaillist
                            {
                                department = d,
                                maillist = dm
                            }).ToList();

                return _tsmcDep;
            }
        }

        public List<ViewMaillist> GetTSMCEmp(string deptID)
        {
            using (var _db = DataContext)
            {
                var _allTSMC = new List<ViewMaillist>();
                _allTSMC = (from e in _db.Employees
                            where (e.DEPTID == deptID)
                            join d in _db.Departments on e.DEPTID equals d.DEPTID
                            join mlist in _db.Maillists on e.EMPLID equals mlist.EMPLID into usermaillist
                            from um in usermaillist.DefaultIfEmpty()
                            select new ViewMaillist
                            {
                                employee = e,
                                department = d,
                                maillist = um
                            }).ToList();

                return _allTSMC;
            }
        }

        public bool IsUserInRole(string _loginId, string roleName)
        {
            var loginname = get_TWUsername(_loginId);

            var _db = DataContext;

            Employee emp = _db.Employees.FirstOrDefault(
                                                                e => e.TW_USERNAME.Equals(loginname, StringComparison.CurrentCultureIgnoreCase)
                                                                );
            if (_db.Maillists
                   .Any(m => m.IsManager == true && m.active == true))
            {
                return _db.Maillists.Any(m => m.EMPLID == emp.EMPLID && m.IsManager == true && m.active == true);
            }
            else
            {
                return true;
            }
        }
        public OperationStatus MaillingLog(OperationStatus optStatus)
        {
            var _optStatus = new OperationStatus { Status = true };

            var _db = DataContext;

            var m = new MailMessage();

            if (optStatus.OperationID.GetType().GetProperty("To") != null)
            {
                m = (MailMessage)optStatus.OperationID;
            }

            var mlog = new Maillog
            {
                MailTime = DateTime.Now,
                MailTos = m.To.ToString() + ',' + m.Bcc.ToString(),
                Body = m.Body,
                Subject = m.Subject,
                Message = optStatus.Message,
                ExceptionMessage = optStatus.ExceptionMessage,
                ExceptionInnerMessage = optStatus.ExceptionInnerMessage,
                ExceptionInnerStackTrace = optStatus.ExceptionInnerStackTrace,
                ExceptionStackTrace = optStatus.ExceptionInnerStackTrace
            };
            _db.Maillogs.Add(mlog);
            _db.SaveChanges();

            return _optStatus;
        }

        public OperationStatus UpdateMaillist(string id, string type, bool ischecked)
        {
            var _optStatus = new OperationStatus { Status = true };
            var thistype = type.Split('_')[0] ?? type;
            var maillist = new Maillist();
            using (var _db = DataContext)
            {
                try
                {
                    if (type.StartsWith("DEPT", StringComparison.CurrentCultureIgnoreCase))
                    {
                        //department mode
                        var dept = _db.Departments.First(d => d.DEPTID.Equals(id, StringComparison.CurrentCultureIgnoreCase));
                        if (dept == null) return OperationStatus.CreateFromException("Cant find department information for " + id, null);
                        maillist = _db.Maillists.FirstOrDefault(
                                                                    m => m.DEPTID == dept.DEPTID
                                                                        &&
                                                                            (m.EMPLID == String.Empty || m.EMPLID == null))
                                                ?? new Maillist
                                                {
                                                    EMPLID = String.Empty,
                                                    DEPTID = dept.DEPTID,
                                                    active = false,
                                                    DailyReport = false,
                                                    WeeklyReport = false,
                                                    MonthlyReport = false,
                                                    IsManager = false
                                                };
                    }
                    else
                    {
                        //employee mode
                        //get current employee.
                        var emp = _db.Employees.First(e => e.EMPLID.Equals(id, StringComparison.CurrentCultureIgnoreCase));
                        if (emp == null) return OperationStatus.CreateFromException("Cant find employee information for " + id, null);

                        //get current maillist or create new.
                        maillist = _db.Maillists.FirstOrDefault(m => m.EMPLID == emp.EMPLID && m.DEPTID == emp.DEPTID)
                                               ?? new Maillist
                                               {
                                                   EMPLID = emp.EMPLID,
                                                   DEPTID = emp.DEPTID,
                                                   active = false,
                                                   DailyReport = false,
                                                   WeeklyReport = false,
                                                   MonthlyReport = false,
                                                   IsManager = false
                                               };
                    }
                    if (maillist.DEPTID == null) return OperationStatus.CreateFromException("Maillist Init something wrong for id " + id, null);

                    switch (thistype.ToLower())
                    {
                        case "active":
                        case "deptactive":
                            maillist.active = ischecked;
                            break;

                        case "dailyreport":
                        case "deptdailyreport":

                            //user need to active
                            if (ischecked) maillist.active = ischecked;
                            maillist.DailyReport = ischecked;
                            break;

                        case "weeklyreport":
                        case "deptweeklyreport":

                            //user need to active
                            if (ischecked) maillist.active = ischecked;
                            maillist.WeeklyReport = ischecked;
                            break;

                        case "monthlyreport":
                        case "deptmonthlyreport":

                            //user need to active
                            if (ischecked) maillist.active = ischecked;
                            maillist.MonthlyReport = ischecked;
                            break;

                        case "isadmin":
                            maillist.IsManager = ischecked;
                            break;

                        default:
                            return OperationStatus.CreateFromException("No Type Match to update:"
                                                                                                          + "Type: " + thistype, null);
                    }
                    if (maillist.ID != 0)
                    {
                        _db.Maillists.Attach(maillist);
                        _db.Entry(maillist).State = System.Data.EntityState.Modified;
                    }
                    else
                    {
                        _db.Maillists.Add(maillist);
                    }

                    _db.SaveChanges();
                    _optStatus.OperationID = maillist;
                }
                catch (Exception e)
                {
                    return OperationStatus.CreateFromException("Update Maillist Error:"
                                                                                                         , e);
                }
            }

            return _optStatus;
        }
    }
}