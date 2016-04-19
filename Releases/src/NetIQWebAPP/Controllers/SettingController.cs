using System;
using System.Collections.Generic;
using System.Web.Mvc;
using TSMC.Models;
using TSMC.Repository;

namespace NetIQWebAPP.Controllers
{
    public class SettingController : Controller
    {
        private TSMCRepository _tsmcRepo = new TSMCRepository();

        public ActionResult TSMCUser()
        {
            ViewBag.UserName = _tsmcRepo.getNameByLoginID(User.Identity.Name);
            return PartialView("TSMCUser");
        }

        //
        // GET: /Setting/
        public ViewResult Index()
        {
            ViewBag.isAdmin = _tsmcRepo.IsUserInRole(User.Identity.Name, "MaillistAdm");
            return View();
        }

        public ActionResult MyMaillist()
        {
            var mlist = new List<ViewMaillist>();

            mlist.Add(_tsmcRepo.GetMyMaillist(User.Identity.Name));
            return PartialView(mlist);
        }

        public ActionResult MaillistRecord()
        {
            var mlist = new List<ViewMaillist>();

            if (_tsmcRepo.IsUserInRole(User.Identity.Name, "MaillistAdm"))
            {
                mlist.AddRange(_tsmcRepo.GetAllMaillist());
            }

            return View(mlist);
        }

        public ActionResult Maillist()
        {
            var mlist = new List<ViewMaillist>();
            if (_tsmcRepo.IsUserInRole(User.Identity.Name, "MaillistAdm"))
            {
                mlist.AddRange(_tsmcRepo.GetAllMaillist());
            }
            return PartialView(mlist);
        }

        public ActionResult TSMCDEPT()
        {
            var dep = new List<ViewMaillist>();
            if (_tsmcRepo.IsUserInRole(User.Identity.Name, "MaillistAdm"))
            {
                dep = _tsmcRepo.GetTSMCDept();
            }
            return PartialView(dep);
        }

        public ActionResult TSMCDeptUsers(string deptid)
        {
            var emp = new List<ViewMaillist>();
            if (_tsmcRepo.IsUserInRole(User.Identity.Name, "MaillistAdm"))
            {
                emp = _tsmcRepo.GetTSMCEmp(deptid);
            }

            return PartialView(emp);
        }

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
        // POST: /Setting/Create

        [HttpPost]
        public ActionResult UpdateMaillist(string id, string type, Boolean ischeck)
        {
            var _optStatus = _tsmcRepo.UpdateMaillist(id, type, ischeck);
            return Json(_optStatus, JsonRequestBehavior.AllowGet);
        }
    }
}