using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.Mvc;
using NetIQWebAPP.ViewModels;
using TSMC.Models;
using TSMC.Repository;
using TSMC.ViewModels;

namespace NetIQWebAPP.Controllers
{
    public class MaillistController : Controller
    {
        private TSMCRepository _tsmcRepo = new TSMCRepository();

        public ActionResult TSMCUser()
        {
            ViewBag.UserName = _tsmcRepo.getNameByLoginID(User.Identity.Name);
            return PartialView("TSMCUser");
        }

        //
        // GET: /Maillist/
        public ViewResult Index()
        {
            ViewBag.isAdmin = _tsmcRepo.IsUserInRole(User.Identity.Name, "MaillistAdm");
            return View();
        }

        [Authorize(Roles = "MaillistAdm")]
        public ActionResult Maillog()
        {
            ViewBag.isAdmin = _tsmcRepo.IsUserInRole(User.Identity.Name, "MaillistAdm");
            return View();
        }

        [Authorize(Roles = "MaillistAdm")]
        public ActionResult MaillogList(JQueryDataTableParamModel param)
        {
            var _allMaillog = _tsmcRepo.GetMaillog();
            IEnumerable<Maillog> filteredMaillog;
            if (!string.IsNullOrEmpty(param.sSearch))
            {
                filteredMaillog = _allMaillog.Where(ml =>
                                            ml.MailTos.ToLower().Contains(param.sSearch.ToLower())
                                            || (ml.Subject ?? "").ToLower().Contains(param.sSearch.ToLower())
                                            || (ml.Message ?? "").ToLower().Contains(param.sSearch.ToLower())
                                            || (ml.ExceptionMessage ?? "").ToLower().Contains(param.sSearch.ToLower())
                                    );
            }
            else
            {
                filteredMaillog = _allMaillog;
            }
            var sortColumnIndex = Convert.ToInt32(Request["iSortCol_0"]);
            Func<Maillog, string> orderingFunction = (ml =>
                            sortColumnIndex == 0 ? ml.MailTime.ToString() :
                            sortColumnIndex == 1 ? ml.MailTos :
                            sortColumnIndex == 2 ? ml.Subject :
                            sortColumnIndex == 3 ? ml.Message :
                            sortColumnIndex == 4 ? ml.ExceptionMessage
                            : "0");
            var sortDirection = Request["sSortDir_0"]; //asc or desc
            if (sortDirection == "asc")
            {
                filteredMaillog = filteredMaillog.OrderBy(orderingFunction);
            }
            else
            {
                filteredMaillog = filteredMaillog.OrderByDescending(orderingFunction);
            }
            var displayedMaillog = filteredMaillog;
            if (param.iDisplayLength > 0)
            {
                displayedMaillog = displayedMaillog
                                                .Skip(param.iDisplayStart)
                                                .Take(param.iDisplayLength);
            }

            var result = displayedMaillog.Select(ml => new string[] {
                                                                                       ml.MailTime.ToString("MMM/dd/yy HH:mm:ss"),
                                                                                       ml.MailTos,
                                                                                       ml.Subject,
                                                                                       ml.Message,
                                                                                       ml.ExceptionMessage
            });

            return Json(new
            {
                sEcho = param.sEcho,
                iTotalRecords = _allMaillog.Count(),
                iTotalDisplayRecords = filteredMaillog.Count(),
                aaData = result
            },
        JsonRequestBehavior.AllowGet);
        }

        public ActionResult MyMaillist()
        {
            var mlist = new List<ViewMaillist>();

            mlist.Add(_tsmcRepo.GetMyMaillist(User.Identity.Name));
            return PartialView(mlist);
        }

        [Authorize(Roles = "MaillistAdm")]
        public ActionResult MaillistRecord()
        {
            var mlist = new List<ViewMaillist>();

            if (_tsmcRepo.IsUserInRole(User.Identity.Name, "MaillistAdm"))
            {
                mlist.AddRange(_tsmcRepo.GetAllMaillist());
            }

            return View(mlist);
        }

        [Authorize(Roles = "MaillistAdm")]
        public ActionResult Maillist()
        {
            var mlist = new List<ViewMaillist>();
            if (_tsmcRepo.IsUserInRole(User.Identity.Name, "MaillistAdm"))
            {
                mlist.AddRange(_tsmcRepo.GetAllMaillist());
            }
            return PartialView(mlist);
        }

        [Authorize(Roles = "MaillistAdm")]
        public ActionResult TSMCDEPT()
        {
            var dep = new List<ViewMaillist>();
            if (_tsmcRepo.IsUserInRole(User.Identity.Name, "MaillistAdm"))
            {
                dep = _tsmcRepo.GetTSMCDept();
            }
            return PartialView(dep);
        }

        [Authorize(Roles = "MaillistAdm")]
        public ActionResult TSMCDeptUsers(string deptid)
        {
            var emp = new List<ViewMaillist>();
            if (_tsmcRepo.IsUserInRole(User.Identity.Name, "MaillistAdm"))
            {
                emp = _tsmcRepo.GetTSMCEmp(deptid);
            }

            return PartialView(emp);
        }

        [Authorize(Roles = "MaillistAdm")]
        public ActionResult TSMCALL()
        {
            var emp = new List<ViewMaillist>();
            if (_tsmcRepo.IsUserInRole(User.Identity.Name, "MaillistAdm"))
            {
                emp = _tsmcRepo.GetTSMCALL();
            }
            return PartialView(emp);
        }

        //
        // POST: /Maillist/UpdateMaillist

        [HttpPost]
        [Authorize(Roles = "MaillistAdm")]
        public ActionResult UpdateMaillist(string id, string type, Boolean ischeck)
        {
            var _optStatus = _tsmcRepo.UpdateMaillist(id, type, ischeck);
            return Json(_optStatus, JsonRequestBehavior.AllowGet);
        }
    }
}