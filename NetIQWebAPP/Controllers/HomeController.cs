using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Mvc;
using NetIQWebAPP.Models;
using NetIQWebAPP.ViewModels;
using System.Data.Objects.SqlClient;

namespace NetIQWebAPP.Controllers
{
   
    public class HomeController : Controller
    {
        QDBEntities netIQDB = new QDBEntities();

      
        //
        // GET: /
        //[AcceptVerbs(HttpVerbs.Get)]
        public ActionResult Index(int? rootid, string startDate, string endDate, searchEvent searchevent, string FilterType)
        {
           

            ViewBag.Yearslist = Enumerable.Range(DateTime.Today.Year - 3, 4)
                                           .OrderByDescending(year => year);
            ViewBag.Monthslist = Enumerable.Range(1, 12)
                                           .OrderBy(month => month);

           return View();
        }


        [AcceptVerbs(HttpVerbs.Get)]
        public PartialViewResult EventState(string rootid, string startdate,string enddate )
        {
            

            var filter = new searchEvent
            {
                rootid = (String.IsNullOrEmpty(rootid))? 1: Convert.ToInt32(rootid) ,
                StartDate = ConverttoDate(startdate),
                EndDate = ConverttoDate(enddate).AddSeconds(86399),
            };
            //var rootid = fc.GetValue("rootid");
            ViewBag.FilterDate = (filter.StartDate.Date == filter.EndDate.Date) ? filter.StartDate.ToString("MM/dd") : (filter.StartDate.ToString("MM/dd") + " - " + filter.EndDate.ToString("MM/dd"));
            
            ViewBag.StartDate = filter.StartDate.ToString("yyyy-MM-dd");
            ViewBag.EndDate = filter.EndDate.ToString("yyyy-MM-dd");
            return PartialView("_EventState", GetEventState(filter));
        }

        public ActionResult Joblist(int mid, string startDate, string endDate,string severity)
        {
                var thisServer = new List<Machine>(){
                    new Machine {  MachObjID = mid},
                };
                var _sDate = ConverttoDate(startDate);
                var _eDate = ConverttoDate(endDate).AddSeconds(86399);
           
            
            var machinejobs = GetJob(thisServer);
            var machineEvents = GetEventDetail(thisServer, _sDate, _eDate, severity);

            return PartialView("_joblist", new ViewJobList {Jobs = machinejobs, Events= machineEvents});
        }

        public ActionResult ServerList(string group,string severity, string startDate, string endDate,int? eventonly)
        {
            var thisServers = new List<Machine>();
            if(string.IsNullOrEmpty(group)){
                var topGroup = from vh in netIQDB.ViewHierarchies
                           .Include("Object")
                           where vh.ParentObjID == 1
                                 && vh.ViewID == 0
                                 && vh.Object.Name != "AppManager Proxy Events"
                                 && (vh.Object.ObjID != vh.Object.RootMachineObjID
                                    || vh.Object.RootMachineObjID.HasValue == false
                                 )
                           select vh;
             foreach (var item in topGroup)
                {
                    thisServers.AddRange( GetMachine(item.ObjID));
                }
            }
            else
	        {
               thisServers =  GetMachine(Convert.ToInt32(group));
	        }
            var _sDate = ConverttoDate(startDate);
            var _eDate = ConverttoDate(endDate).AddSeconds(86399);
            ViewBag.group = group;
            var thisgroup = Convert.ToInt32(group);
            ViewBag.groupName = (from o in netIQDB.Objects
                                where o.ObjID == thisgroup
                                select o.Name).FirstOrDefault();
                                    
                                    
             ViewBag.serverity = severity;
            ViewBag.eventonly = eventonly;
            var ServerLists = new ViewServerList(thisServers, 
                                                    GetEventDetail(thisServers, _sDate, _eDate, severity),
                                                    GetJob(thisServers)
                                                    );
            

            return View(ServerLists);
        }
        


        private TopGroups GetEventState(searchEvent se)
        {

            var topGroups = new List<TopGroup>();

            try
            {
                var topGroup = from vh in netIQDB.ViewHierarchies
                          .Include("Object")
                               where vh.ParentObjID == se.rootid
                                     && vh.ViewID == 0
                                     && vh.Object.Name != "AppManager Proxy Events"
                                     && (vh.Object.ObjID != vh.Object.RootMachineObjID
                                        || vh.Object.RootMachineObjID.HasValue == false
                                     )
                               select vh;
           
           

            

            foreach (var item in topGroup)
            {
                var thisServers = GetMachine(item.ObjID);

                topGroups.Add(
                        new TopGroup
                        {
                            ObjID = item.ObjID,
                            Name = item.Object.Name,
                            Machines = thisServers,
                            Events = GetEvent(thisServers,se.StartDate, se.EndDate)
                        }
                );


            }

            return new TopGroups {
                Groups = topGroups,
                Severities = new SeverityList().severity,
            };
            }
            catch (Exception e)
            {
               throw new System.InvalidOperationException("Error Get Data :" + e.Message);
            }

        }


        //
        // GET: /Home/Browse
        public ActionResult Browse()
        {
            var Group = netIQDB.ViewHierarchies
                .ToList().AsHierarchy(v =>v.ObjID, v => v.ParentObjID);

            return View();
        }


        private List<serverEvent> GetEvent(List<Machine> _machines, DateTime _startDate, DateTime _endDate )
        {
            //http://stackoverflow.com/questions/194930/how-do-i-use-linq-containsstring-instead-of-containsstring
            //http://social.msdn.microsoft.com/Forums/en-US/adonetefx/thread/87e85738-2dc0-4e22-a38f-49854b24a2cc/
            //http://msdn.microsoft.com/en-us/library/bb896250.aspx
            //http://social.msdn.microsoft.com/Forums/en-US/netfxbcl/thread/b993e475-ab56-4782-a79e-9010596bbef6/
            var events = new List<serverEvent>();
            var t = from m in _machines
                    select m.MachObjID;
            

            if ( _machines.Count > 0)
            {
                var _sDate = ConvertToTimestamp(_startDate);
                var _eDate =  ConvertToTimestamp(_endDate);

                events = (from e in netIQDB.Events
                        .Include("EventDetail")
                          where t.Contains(e.MachineObjID)
                          && (
                              e.ParentEventID != null &&
                              (
                              e.EventDetail.FirstOccurTime >= _sDate
                              &&
                              e.EventDetail.FirstOccurTime <=_eDate
                              )
                              ||
                                  (
                                    e.LastOccurTime >= _sDate
                                    && 
                                    e.LastOccurTime <= _eDate
                                  )
                              
                              )
                          group e by
                                 new
                                 {
                                     e.MachineObjID,
                                     SeverityName = Func.fnGetSeverity(e.Severity)
                                 } into mg

                             select new serverEvent
                             {
                                 MachineObjID = mg.Key.MachineObjID,
                                 SeverityName = mg.Key.SeverityName,
                             }
                             ).ToList();
            }
            return events;

        }

        public DateTime ConverttoDate(string date)
        {
            return (String.IsNullOrEmpty(date) || date == "null") ? Convert.ToDateTime(DateTime.Today.Date) : Convert.ToDateTime(date).AddMilliseconds(0);
        }

        //http://www.dreamincode.net/code/snippet2094.htm/
        public double ConvertToTimestamp(DateTime value)
        {
            var unixStartDate = new DateTime(1970, 1, 1, 0, 0, 0);

            //create Timespan by subtracting the value provided from
            //the Unix Epoch                    //Todo change 1970
            TimeSpan span = (value - unixStartDate.ToLocalTime());

            //return the total seconds (which is a UNIX timestamp)
            return (double)span.TotalSeconds;
        }

        private List<Job> GetJob(List<Machine> _machines)
        {
            //http://stackoverflow.com/questions/194930/how-do-i-use-linq-containsstring-instead-of-containsstring
            //http://social.msdn.microsoft.com/Forums/en-US/adonetefx/thread/87e85738-2dc0-4e22-a38f-49854b24a2cc/
            var jobs = new List<Job>();

            var mlist = from m in _machines
                    select m.MachObjID;
            if (_machines.Count > 0)
            {
                

                jobs = (from j in netIQDB.Jobs
                            where mlist.Contains((int) j.MachineObjID)
                             && j.ParentJobID != null
                             && ( j.Status & 0x1) > 0
                          select j
                          ).ToList();
            }
            return jobs;

        }




        private List<serverEvent> GetEventDetail(List<Machine> _machines, DateTime _startDate, DateTime _endDate, string _severity )
        {
            //http://stackoverflow.com/questions/194930/how-do-i-use-linq-containsstring-instead-of-containsstring
            //http://social.msdn.microsoft.com/Forums/en-US/adonetefx/thread/87e85738-2dc0-4e22-a38f-49854b24a2cc/
            var events = new List<serverEvent>();

            var t = from m in _machines
                    select m.MachObjID;
            if (_machines.Count > 0)
            {

                var _sDate = ConvertToTimestamp(_startDate);
                var _eDate = ConvertToTimestamp(_endDate);
                _severity = String.IsNullOrWhiteSpace(_severity) ? null : _severity;
                events =( from e in netIQDB.Events
                        .Include("EventDetail")
                             where t.Contains(e.MachineObjID)
                                 && (
                                       e.ParentEventID != null &&
                                       ( Func.fnGetSeverity(e.Severity) == _severity || _severity == null ) &&
                                       (
                                            (
                                           e.EventDetail.FirstOccurTime >= _sDate
                                           &&
                                           e.EventDetail.FirstOccurTime <= _eDate
                                           )
                                           ||
                                           (
                                             e.LastOccurTime >= _sDate
                                             &&
                                             e.LastOccurTime <= _eDate
                                           )
                                        )

                                       )
                                       
                             select new serverEvent
                             {
                                 EventID = e.EventID,
                                 KPName = e.KPName,
                                 Comment = e.EventDetail.Comment,
                                 EventMsg = e.EventMsg,
                                 JobID = e.JobID,
                                 AckTime = SqlFunctions.DateAdd("second", e.EventDetail.AckTime, "1970-01-01"),
                                 FirstOccurTime = SqlFunctions.DateAdd("second", e.EventDetail.FirstOccurTime, "1970-01-01"),
                                 //Convert.ToDateTime ( SqlFunctions.DateAdd("second", e.ModificationTime, "{d '1970-01-01'}").ToString()).Date ,  //Func.fnSQLDateTime(e.EventDetail.FirstOccurTime),
                                 LastOccurTime = SqlFunctions.DateAdd("second", e.LastOccurTime, "1970-01-01"),
                                 ModificationTime = SqlFunctions.DateAdd("second", e.ModificationTime, "1970-01-01"),
                                 // SqlFunctions.DateAdd("second", e.ModificationTime, "{d '1970-01-01'}"),
                                 MachineName = e.MachineName,
                                 MachineObjID = e.MachineObjID,
                                 Severity = e.Severity,
                                 Status = e.Status ,
                                 SeverityName = Func.fnGetSeverity(e.Severity),
                             }).ToList();
            }
            return events;

        }




        private List<Machine> GetMachine(int _objID)
        {

            List<Machine> servers = new List<Machine>();

            if (_objID.ToString().Length > 0)
            {
                var lists = from vh in netIQDB.ViewHierarchies
                               .Include("Object")
                            where vh.ParentObjID == _objID
                                    && vh.ViewID == 0
                                    &&
                                    (
                                    vh.Object.ObjID == vh.Object.RootMachineObjID
                                    || vh.Object.RootMachineObjID.HasValue == false
                                    )

                            select vh;
                foreach (var item in lists)
            {
                if (item.Object.ObjID == item.Object.RootMachineObjID)
                {
                    Machine m = new Machine
                    {
                        MachObjID = item.Object.ObjID,
                        Name = item.Object.Name,
                    };
                    servers.Add(m);

                }
                else
                {
                    servers.AddRange( GetMachine( item.Object.ObjID));
                }
                
            }
            }
            
            return servers;

        }


        public ActionResult About()
        {
            return View();
        }
    }
}
