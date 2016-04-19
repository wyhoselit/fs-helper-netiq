using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web.Mvc;
using NetIQWebAPP.Models;
using NetIQWebAPP.Repository;
using TSMC.Repository;

namespace NetIQWebAPP.Controllers
{
    public class HomeController : Controller
    {
        private List<string> _excludes = ConfigurationManager.AppSettings["Excludes"].Split(';').Select(p => p.Trim()).ToList();

        private int _rootid = Convert.ToInt32(ConfigurationManager.AppSettings["rootid"]);
        private IQDBRepository _qdbRepo;
        private ITSMCRepository _tsmcRepo;

        public HomeController()
        {
            this._qdbRepo = new QDBRepository();
            this._tsmcRepo = new TSMCRepository();
        }

        public HomeController(IQDBRepository _qdbRepo, ITSMCRepository _tsmcRepo)
        {
            this._qdbRepo = _qdbRepo;
            this._tsmcRepo = _tsmcRepo;
        }

        //
        // GET: /
        //[AcceptVerbs(HttpVerbs.Get)]
        public ActionResult Index(int? rootid, string startDate, string endDate, string FilterType)
        {
            var firstDay = _qdbRepo.GetEventFirstDate();
            ViewBag.firstDay = firstDay.ToString("yyyy/MM/dd");

            ViewBag.Yearslist = Enumerable.Range(firstDay.Year, (DateTime.Today.Year - firstDay.Year) == 0 ? 1 : DateTime.Today.Year - firstDay.Year)
                                           .OrderByDescending(year => year);
            ViewBag.Monthslist = Enumerable.Range(1, 12)
                                           .OrderBy(month => month);

            var thisrootid = (rootid.HasValue) ? Convert.ToInt32(rootid) : _rootid;
            ViewBag.rootid = thisrootid;
            return View();
        }

        [AcceptVerbs(HttpVerbs.Get)]
        public ActionResult EventState(string rootid, string startdate, string enddate)
        {
            var _rootid = (String.IsNullOrEmpty(rootid)) ?
                                    Convert.ToInt32(ConfigurationManager.AppSettings["rootid"])
                                    : Convert.ToInt32(rootid);
            var _startdate = ConverttoDate(startdate);
            var _enddate = ConverttoDate(enddate).AddSeconds(86399);

            ViewBag.FilterDate = (_startdate.Date == _enddate.Date) ? _startdate.ToString("MM/dd") : (_startdate.ToString("MM/dd") + " - " + _enddate.ToString("MM/dd"));

            ViewBag.StartDate = _startdate.ToString("yyyy-MM-dd");
            ViewBag.EndDate = _enddate.ToString("yyyy-MM-dd");
            if (Request.IsAjaxRequest())
            {
                return PartialView("_AJAXEventState", _qdbRepo.GetTopGroup(_rootid, _excludes, startdate, enddate));
            }
            return PartialView("_EventState", _qdbRepo.GetTopGroup(_rootid, _excludes, startdate, enddate));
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

        public ActionResult ServerList(string group, string severity, string startDate, string endDate, int? eventonly)
        {
            var _sDate = ConverttoDate(startDate);
            var _eDate = ConverttoDate(endDate).AddSeconds(86399);
            ViewBag.group = group;
            var thisgroup = Convert.ToInt32(group);

            var Model = _qdbRepo.GetServerList(thisgroup, _rootid, _excludes, severity, startDate, endDate);

            ViewBag.groupName = Model.GroupName;

            ViewBag.serverity = severity;
            ViewBag.eventonly = eventonly;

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
    }
}