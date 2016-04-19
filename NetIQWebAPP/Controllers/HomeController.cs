using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web.Mvc;
using NetIQWebAPP.Models;
using NetIQWebAPP.Repository;
using TSMC.Repository;
using System.Web;
using TSMC.Models;

namespace NetIQWebAPP.Controllers
{
    public class HomeController : Controller
    {
        private List<string> _excludes = ConfigurationManager.AppSettings["Excludes"].Split(';').Select(p => p.Trim()).ToList();

        private IQDBRepository _qdbRepo;
        private ITSMCRepository _tsmcRepo;
        private IRoleRepository _roleRepo;

        public HomeController()
        {
            this._qdbRepo = new QDBRepository();
            this._tsmcRepo = new TSMCRepository();
            this._roleRepo = new RoleRepository();
        }

        public HomeController(IQDBRepository _qdbRepo, ITSMCRepository _tsmcRepo, IRoleRepository _roleRepo)
        {
            this._qdbRepo = _qdbRepo;
            this._tsmcRepo = _tsmcRepo;
            this._roleRepo = _roleRepo;
        }

        //
        // GET: /
        //[AcceptVerbs(HttpVerbs.Get)]
        public ActionResult Index(int? rootid, int?roleid, string startDate, string endDate, string FilterType)
        {
            //ViewBag.isAdmin = false;

            ViewBag.isAdmin = _tsmcRepo.IsUserInRole(User.Identity.Name, "MaillistAdm");

            //Get Roles change rootid to roleid? or add roleid , we need to know what's current Role user want
            // GetRoles
            // else => Denied
            var _loginEmp = _tsmcRepo.GetTSMCByLoginID(User.Identity.Name);
            if (_loginEmp == null)
            {
                //Denied.
                return View("Denied"); //new RedirectResult("~/Home/Denied");
            }
            var _rolelist = _roleRepo.GetUserRoles(_loginEmp);
            
            TSMC.Models.Role _selectRole = null;
            if (_rolelist.Count == 0)
            {
                //Denied.
                return View("Denied");  //return new RedirectResult("~/Home/Denied");
            }
            else
            {
                if (roleid.HasValue)
                {
                    _selectRole = _rolelist.Find(r => r.RoleId == Convert.ToInt32(roleid));
                }
                else if (rootid.HasValue)
                {
                   _selectRole = _rolelist.Find(r => r.rootid == Convert.ToInt32(rootid)) ;
                }
                else
                {
                    _selectRole = _rolelist.First();
                }

            }
            if (_selectRole == null) return View("Denied");  //return new RedirectResult("~/Home/Denied");

            ViewBag.rootid = _selectRole.rootid ;
            ViewBag.roleid = _selectRole.RoleId;

            var firstDay     = _qdbRepo.GetEventFirstDate();
            ViewBag.firstDay = firstDay.ToString("yyyy/MM/dd");

            ViewBag.Yearslist = Enumerable.Range(firstDay.Year, (DateTime.Today.Year - firstDay.Year) == 0 ? 1 : (DateTime.Today.Year - firstDay.Year)+1)
                                           .OrderByDescending(year => year);
            ViewBag.Monthslist = Enumerable.Range(1, 12)
                                           .OrderBy(month => month);
            
            IEnumerable<SelectListItem> items = _rolelist
                                                            .Select(r =>
                                                            new SelectListItem
                                                            {
                                                                Text = r.RoleName,
                                                                Value = r.RoleId.ToString(),
                                                                Selected = (r.RoleId == _selectRole.RoleId)
                                                            }
                                                            );

            ViewBag.roleList = items;
            ViewBag.RoleCount = _rolelist.Count;
            ViewBag.RoleName = _selectRole.RoleName;
            return View();
        }

        public ActionResult SelectRoleList(string roleid)
        {
            var _loginEmp = _tsmcRepo.GetTSMCByLoginID(User.Identity.Name);
            if (_loginEmp == null)
            {
                //Denied.
                return new RedirectResult("~/Home/Denied");
            }
            var _rolelist = _roleRepo.GetUserRoles(_loginEmp);

            IEnumerable<SelectListItem> items = _rolelist
                                                            .Select(r =>
                                                            new SelectListItem
                                                            {
                                                                Text = r.RoleName,
                                                                Value = r.RoleId.ToString(),
                                                                Selected = (r.RoleId.ToString() == roleid)
                                                            }
                                                            );
            
            //ViewBag.roleList = items;

            return PartialView(items);
        }

        //http://odetocode.com/blogs/scott/archive/2010/01/18/drop-down-lists-and-asp-net-mvc.aspx
        //public static IEnumerable<SelectListItem> ToSelectListItems(
        //      this IEnumerable<TSMC.Models.Role> roles, int roleid)
        //{
        //    return
        //        roles.OrderBy(r => r.RoleName)
        //              .Select(r =>
        //                  new SelectListItem
        //                  {
        //                      Selected = (r.RoleId == roleid),
        //                      Text = r.RoleName,
        //                      Value = r.RoleId.ToString()
        //                  });
        //}

        [AcceptVerbs(HttpVerbs.Get)]
        public ActionResult EventState(int? rootid, int? roleid, string startdate, string enddate)
        {
            //Get Roles change rootid to roleid? or add roleid , we need to know what's current Role user want
            // GetRoles
            // else => Denied
            var _loginEmp = _tsmcRepo.GetTSMCByLoginID(User.Identity.Name);
            if (_loginEmp == null)
            {
                //Denied.
                return new RedirectResult("~/Home/Denied");
            }
            var _rolelist = _roleRepo.GetUserRoles(_loginEmp);

            TSMC.Models.Role _selectRole = null;
            if (_rolelist.Count == 0)
            {
                //Denied.
                return new RedirectResult("~/Home/Denied");
            }
            else
            {
                if (roleid.HasValue)
                {
                    _selectRole = _rolelist.Find(r => r.RoleId == Convert.ToInt32(roleid));
                }
                else if (rootid.HasValue)
                {
                    _selectRole = _rolelist.Find(r => r.rootid == Convert.ToInt32(rootid));
                }
                else
                {
                    _selectRole = _rolelist.First();
                }

            }
            if (_selectRole == null) return new RedirectResult("~/Home/Denied");

            ViewBag.rootid = _selectRole.rootid;
            ViewBag.roleid = _selectRole.RoleId;


            var _startdate = ConverttoDate(startdate);
            var _enddate = ConverttoDate(enddate).AddSeconds(86399);

            ViewBag.FilterDate = (_startdate.Date == _enddate.Date) ? _startdate.ToString("MM/dd") : (_startdate.ToString("MM/dd") + " - " + _enddate.ToString("MM/dd"));

            ViewBag.StartDate = _startdate.ToString("yyyy-MM-dd");
            ViewBag.EndDate = _enddate.ToString("yyyy-MM-dd");
            if (Request.IsAjaxRequest())
            {
                return PartialView("_AJAXEventState", _qdbRepo.GetTopGroup(_selectRole.rootid, _excludes, startdate, enddate));
            }
            if(_rolelist.Count > 1)
                ViewBag.RoleName = _selectRole.RoleName;
            return PartialView("_EventState", _qdbRepo.GetTopGroup(_selectRole.rootid, _excludes, startdate, enddate));
        }


        [AcceptVerbs(HttpVerbs.Get)]
        public ActionResult RoleEvent(int? roleid, string startdate, string enddate,string tk)
        {
            string _tk = RoleUtilities.CalculateMD5Hash(DateTime.Today.ToString("MMddhh"));

            if (String.IsNullOrEmpty(tk) || (tk !=_tk) ) return HttpNotFound();

            if (!roleid.HasValue) return HttpNotFound();

            TSMC.Models.Role _selectRole = null;
            _selectRole = _roleRepo.GetRole(Convert.ToInt32(roleid) );


            if (_selectRole == null) return HttpNotFound();

            ViewBag.rootid = _selectRole.rootid;
            ViewBag.roleid = _selectRole.RoleId;


            var _startdate = ConverttoDate(startdate);
            var _enddate = ConverttoDate(enddate).AddSeconds(86399);

            ViewBag.FilterDate = (_startdate.Date == _enddate.Date) ? _startdate.ToString("MM/dd") : (_startdate.ToString("MM/dd") + " - " + _enddate.ToString("MM/dd"));

            ViewBag.StartDate = _startdate.ToString("yyyy-MM-dd");
            ViewBag.EndDate = _enddate.ToString("yyyy-MM-dd");
            ViewBag.RoleName = _selectRole.RoleName;

            return PartialView("_EventState", _qdbRepo.GetTopGroup(_selectRole.rootid, _excludes, startdate, enddate));
        }


        public ActionResult Joblist(int mid, string startDate, string endDate, string severity)
        {
            return View(_qdbRepo.GetJobList(mid, severity, startDate, endDate));
        }

        public ActionResult EventList(int mid, string kpname, string startDate, string endDate, string severity, int jobid)
        {
            var Model = new ViewEventList();

            if (jobid == 0)
            {
                Model = _qdbRepo.GetEventByKSname(kpname, mid, startDate, endDate, severity);
            }
            else
            {
                Model = _qdbRepo.GetEventByJobid(jobid, mid, startDate, endDate, severity);
            }

            return View(Model);
        }

        public ActionResult ServerList(int? rootid, int? roleid, string group, string severity, string startDate, string endDate, int? eventonly)
        {
            var _loginEmp = _tsmcRepo.GetTSMCByLoginID(User.Identity.Name);
            if (_loginEmp == null)
            {
                //Denied.
                return new RedirectResult("~/Home/Denied");
            }
            var _rolelist = _roleRepo.GetUserRoles(_loginEmp);

            TSMC.Models.Role _selectRole = null;
            if (_rolelist.Count == 0)
            {
                //Denied.
                return new RedirectResult("~/Home/Denied");
            }
            else
            {
                if (roleid.HasValue)
                {
                    _selectRole = _rolelist.Find(r => r.RoleId == Convert.ToInt32(roleid));
                }
                else if (rootid.HasValue)
                {
                    _selectRole = _rolelist.Find(r => r.rootid == Convert.ToInt32(rootid));
                }
                else
                {
                    _selectRole = _rolelist.First();
                }

            }
            if (_selectRole == null) return new RedirectResult("~/Home/Denied");

            ViewBag.rootid = _selectRole.rootid;
            ViewBag.roleid = _selectRole.RoleId;

            var _sDate = ConverttoDate(startDate);
            var _eDate = ConverttoDate(endDate).AddSeconds(86399);
            ViewBag.group = group;
            var thisgroup = Convert.ToInt32(group);

            var Model = _qdbRepo.GetServerList(thisgroup, _selectRole.rootid, _excludes, severity, startDate, endDate);

            ViewBag.groupName = Model.GroupName;
            ViewBag.RoleName = _selectRole.RoleName;
            var severityList = new SeverityList();

            ViewBag.serverity = severityList.severity.FirstOrDefault(s => s.SeverityName == severity);
            ViewBag.eventonly = eventonly;
            ViewBag.isAdmin = _tsmcRepo.IsUserInRole(User.Identity.Name, "MaillistAdm");
            return View(Model);
        }

        public DateTime ConverttoDate(string date)
        {
            return (String.IsNullOrEmpty(date) || date == "null") ? Convert.ToDateTime(DateTime.Today.Date) : Convert.ToDateTime(date).AddMilliseconds(0);
        }

        public double ConvertToTimestamp(DateTime value)
        {
            var unixStartDate = new DateTime(1970, 1, 1, 0, 0, 0);

            //create Timespan by subtracting the value provided from
            //the Unix Epoch                    //Todo change 1970
            TimeSpan span = (value - unixStartDate.ToLocalTime());

            //return the total seconds (which is a UNIX timestamp)
            return (double)span.TotalSeconds;
        }

        public ActionResult Denied()
        {
            ViewBag.isAdmin = _tsmcRepo.IsUserInRole(User.Identity.Name, "MaillistAdm");
            return View();
        }

    }
}