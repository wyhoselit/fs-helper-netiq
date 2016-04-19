using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using NetIQWebAPP.Models;

namespace NetIQWebAPP.ViewModels
{


    public class TopGroups
    {
        public List<TopGroup> Groups { get; set; }
        public List<Severity> Severities { get; set; }

    }

    


    public class searchEvent
    {
        private int _rootid;
        private DateTime _startDate = DateTime.Today;
        private DateTime _endDate = DateTime.Now;


        public int rootid { get{
            return _rootid;
        }
            set
            {
                _rootid = (value > 0 ) ? value : 1;    
            }
        }
        public DateTime StartDate
        {
            get
            {
                return _startDate;
            }
            set
        {
                _startDate = (value == DateTime.MinValue) ?  _startDate.Date : value ;
        }
        }
        public DateTime EndDate
        {
            get
            {
                return _endDate;
            }
            set
            {
                _endDate = (value == DateTime.MinValue) ? _endDate : value; 
            }
        }
        public string SeverityName { get; set; }
        public int? MachObj { get; set; }
    }

    public class Severity
    {
        public string SeverityName { get; set; }
        public string SeverityDisplay { get; set; }
        public string Color { get; set; }
    }

    public class SeverityList
    {

        public List<Severity> severity { get; set; }
        public SeverityList()
        {
            this.severity = new List<Severity>{
                new Severity { SeverityName = "Severe", SeverityDisplay = "嚴重", Color = "#cb1112" },
                new Severity { SeverityName = "Warning", SeverityDisplay = "警告", Color = "#FF8A15" },
                new Severity { SeverityName = "Informational", SeverityDisplay = "資訊", Color = "#006699" },
                new Severity { SeverityName = "Diagnostic", SeverityDisplay = "診斷", Color = "#CC00CC" }
            };
        }
    }

    public class TopGroup
    {
        public int ObjID { get; set; }
        public string Name { get; set; }

        public List<Machine> Machines { get; set; }
        //http://stackoverflow.com/questions/1129626/put-linq-to-sql-results-into-hierarchical-structure-for-using-in-a-un-ordered-li
        //public IEnumerable<Machine> GetMachine();

        //http://stackoverflow.com/questions/732281/expressing-recursion-in-linq

        public List<serverEvent> Events { get; set; }

        public int CountEvent(string severity) {
            if (severity.Length > 0)
            {
                var serv = from e in this.Events
                           where e.SeverityName == severity
                           group e by new { e.MachineObjID }
                               into g
                               select new { g.Key.MachineObjID };
                return serv.ToList().Count;
            }
            else
            {
                var serv = from e in this.Events
                           group e by new { e.MachineObjID }
                               into g
                               select new { g.Key.MachineObjID };
                return serv.ToList().Count;
            }
        }


    }

    public class ViewJobList
    {
        public List<Job> Jobs { get; set; }
        public List<serverEvent> Events { get; set; }
        public int getEventCount(string kpname, int? status)
        {
            var events = from e in this.Events
                         where (e.KPName == kpname || kpname == null)
                         && ( e.Status == status || status == null)
                         select e;
            return events.ToList().Count;

        }
        public List<serverEvent> getEvent(string kpname)
        {
            var events = from e in this.Events
                    where (e.KPName == kpname || kpname == null)
                    select e;
            return events.ToList();

        }
        public Severity getTopStatus(string kpname)
        {
            var te = this.Events
                            .Where(e=> (e.KPName == kpname || kpname == null))
                            .OrderBy(e => e.Severity)
                            .FirstOrDefault();

            Severity sl = new Severity();
            if (te != null)
            {
                sl = new SeverityList().severity.Single(s => s.SeverityName == te.SeverityName);
            }

            return sl; //events.SeverityName;

        }


    }

    public class ViewServerList
    {
        public virtual List<Machine> Servers { get; set; }
        public virtual List<serverEvent> Events { get; set; }
        public virtual List<Job> Jobs { get; set; }
        public ViewServerList()
        {

        }
        public ViewServerList(List<Machine> _servers, List<serverEvent> _events, List<Job> _jobs)
        {
            this.Servers = _servers;
            this.Events = _events;
            this.Jobs = _jobs;

            foreach (var item in this.Servers)
            {
                item.EventCount = (from e in this.Events
                                   where e.MachineObjID == item.MachObjID
                                   select e).ToList().Count;
                item.JobCount = (from j in this.Jobs
                                 where j.MachineObjID == item.MachObjID
                                 select j.JobID).ToList().Count;

            }
        }

        public Severity getTopStatus(int? MachineObj,int? eventState)
        {
            var te = this.Events
                            .Where( e => e.MachineObjID == MachineObj && (e.Status == eventState || eventState == null))
                            .OrderBy(e=>e.Severity)
                            .FirstOrDefault();

            Severity sl = new Severity();
            if (te != null)
            {
                 sl = new SeverityList().severity.Single(s => s.SeverityName == te.SeverityName);
            }
            
            return sl ; //events.SeverityName;

        }

        public int getEventCount(int? MachineObj)
        {
            var events = from e in this.Events
                         where e.MachineObjID == MachineObj || MachineObj == null
                         select e;
            return events.ToList().Count;

        }
        public int getEventClosed(int? MachineObj)
        {
            var events = from e in this.Events
                         where (e.MachineObjID == MachineObj || MachineObj == null)
                          && e.Status == 2
                         select e;
            return events.ToList().Count;

        }

        public int getEventOpen(int? MachineObj)
        {
            var events = from e in this.Events
                         where (e.MachineObjID == MachineObj || MachineObj == null)
                          && e.Status ==0
                         select e;
            return events.ToList().Count;

        }
        public int getEventACK(int? MachineObj)
        {
            var events = from e in this.Events
                         where (e.MachineObjID == MachineObj || MachineObj == null)
                          && e.Status == 1
                         select e;
            return events.ToList().Count;

        }
        public int getJobsCount(int? MachineObj)
        {
            var jobs = from j in this.Jobs
                         where j.MachineObjID == MachineObj || MachineObj == null
                         select j;
            return jobs.ToList().Count;

        }

        
        public int getEventMachine()
        {
            var events = from e in this.Events
                         group e by new { e.MachineObjID }
                             into g
                             select new { g.Key.MachineObjID };
            return events.ToList().Count;

        }
        
        
    }
    public class Machine
    {
        public int MachObjID { get; set; }
        public string Name { get; set; }
        public int EventCount { get; set; }
        public int JobCount { get; set; }
        public virtual List<serverEvent> Events { get; set; }
    }


    public class serverJob
    {
        public int JobID { get; set; }
        public string KSName { get; set; }
        public int MachineObjID { get; set; }
        public int Status { get; set; }
        public int LastRunTime { get; set; }


    }
    public class serverEvent
    {
        public int EventID { get; set; }
        public int? JobID { get; set; }
        public string KPName { get; set; }

        public int MachineObjID { get; set; }
        public string MachineName { get; set; }
        public int Status { get; set; }
        public string StatusName {
            get
            {
                var thisstateName = "";

                switch (this.Status)
	                {
		                
                    case 0: 
                        thisstateName = "未處理";
                        break;
                    case 1:
                        thisstateName = "處理中";
                            break;
                    case 2:
                            thisstateName = "已結案";
                            break;
	                }
                return thisstateName;
            }
        }

        public int Severity { get; set; }
        public string SeverityName { get; set; }

       

        public string EventMsg { get; set; }
        public string Comment { get; set; }

        public DateTime? FirstOccurTime { get; set; }
        public DateTime? AckTime { get; set; }

        public DateTime? LastOccurTime { get; set; }
        public DateTime? ModificationTime { get; set; }

        public Severity GetSev()
        {
            return new SeverityList().severity.Single(s => s.SeverityName == this.SeverityName); 
        }

    }

}