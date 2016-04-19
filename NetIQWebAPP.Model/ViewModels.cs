using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations.Schema;
using System.Linq;
using System.Xml.Linq;

namespace NetIQWebAPP.Models
{
    public partial class Event
    {
        public virtual DateTime? DAckTime
        {
            get
            {
                if (this.EventDetail.AckTime.HasValue)
                {
                    return Libs.UnixTimeStampToDateTime((double)this.EventDetail.AckTime);
                }
                else
                    return null;
            }
        }

        public virtual DateTime DFirstOccurTime
        {
            get
            {
                return Libs.UnixTimeStampToDateTime(this.EventDetail.FirstOccurTime);
            }
        }

        public virtual DateTime DLastOccurTime
        {
            get
            {
                return Libs.UnixTimeStampToDateTime(this.LastOccurTime);
            }
        }

        public virtual DateTime? DModificationTime
        {
            get
            {
                return Libs.UnixTimeStampToDateTime(this.ModificationTime);
            }
        }

        public virtual string EventDetailMsg
        {
            get
            {
                var message = this.EventDetail.AgentMsglong ?? this.EventDetail.AgentMsgshort ?? this.EventMsg;
                try
                {
                    //Load xml
                    XDocument xdoc = XDocument.Parse(message);
                    var description = (string)xdoc.Root.Descendants("DESCRIPTION").Select(n => n.Value.ToString()).FirstOrDefault();
                    if (string.IsNullOrEmpty(description))
                    {
                        description = xdoc.Root.Descendants("TABLE")
                                                .Attributes("DESCRIPTION")
                                                .Select(n => n.Value.ToString())
                                                .SingleOrDefault();
                    }
                    var thheader = "";
                    var header = from h in xdoc.Root.Descendants("CDEF")
                                 select h;
                    foreach (var h in header.Descendants().Select(n => n.Name).Distinct())
                    {
                        var type = (string)header.Elements(h.LocalName).Attributes("TYPE").FirstOrDefault();
                        var name = (string)header.Elements(h.LocalName).Attributes("NAME").FirstOrDefault();

                        thheader += "<th class=header>" + name + "</th>";
                    }
                    var tdbody = "";
                    IEnumerable<XElement> row = from r in xdoc.Descendants("R")
                                                select r;
                    foreach (var r in row)
                    {
                        tdbody += "<tr>";
                        foreach (var c in r.Descendants().Select(n => n.Name).Distinct())
                        {
                            var style = (string)r.Elements(c.LocalName).Attributes("STYLE").FirstOrDefault();
                            tdbody += String.Format("<td style='{0}'>", style);
                            tdbody += (string)r.Elements(c.LocalName).Select(n => n.Value).SingleOrDefault();
                            tdbody += "</td>";
                        }

                        tdbody += "</tr>";
                    }
                    message = String.Format("<h3>{0}</h3>", description);
                    message += "<table width=100% border=1>";
                    message += thheader;
                    message += tdbody;
                    message += "</table>";
                }
                catch (Exception)
                {
                    message = message.Replace("<", " ");
                    message = message.Replace(">", " ");
                    message = message.Replace(Convert.ToChar(13).ToString(), "<BR/> ");
                }

                return message;
            }
        }
        public virtual Severity MySev
        {
            get
            {
                return new SeverityList().severity.Single(
                        s => s.Min <= Severity && s.Max >= Severity
                    );
            }
        }

        public virtual string StatusName
        {
            get
            {
                var thisstateName = String.Empty;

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
    }

    public class JobsStatus
    {
        public int? AckedEvents { get; set; }

        public Severity AckedEventsStatus { get; set; }

        public int? ClosedEvents { get; set; }

        public Severity CloseEventsStatus { get; set; }

        public string KSName { get; set; }

        public string MachineName { get; set; }

        public int MachineObjId { get; set; }

        public int? OpenEvents { get; set; }

        public Severity OpenEventsStatus { get; set; }

        public int? Status { get; set; }

        public int? TotalEvents { get; set; }

        public Severity TotalEventsStatus { get; set; }
    }

    public class Machine
    {
        public Machine()
        {
            this.Events = new List<Event>();
            this.Jobs = new List<Job>();
        }

        public int EventCount { get; set; }

        [ForeignKey("MachineName")]
        public virtual List<Event> Events { get; set; }

        public int JobCount { get; set; }

        [ForeignKey("MachObjID")]
        public virtual List<Job> Jobs { get; set; }

        public int MachObjID { get; set; }

        public string Name { get; set; }
    }

    public class searchEvent
    {
        private DateTime _endDate = DateTime.Now;
        private int _rootid;
        private DateTime _startDate = DateTime.Today;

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

        public int? MachObj { get; set; }

        public int rootid
        {
            get
            {
                return _rootid;
            }
            set
            {
                _rootid = (value > 0) ? value : 1;
            }
        }

        public string SeverityName { get; set; }

        public DateTime StartDate
        {
            get
            {
                return _startDate;
            }
            set
            {
                _startDate = (value == DateTime.MinValue) ? _startDate.Date : value;
            }
        }
    }

    public class serverJob
    {
        public int JobID { get; set; }

        public string KSName { get; set; }

        public int LastRunTime { get; set; }

        public int MachineObjID { get; set; }

        public int Status { get; set; }
    }

    public class Severity
    {
        public string BgColor { get; set; }

        public string Color { get; set; }

        public int Max { get; set; }

        public int Min { get; set; }

        public string SeverityDisplay { get; set; }

        public string SeverityName { get; set; }
    }

    public class SeverityList
    {
        public SeverityList()
        {
            this.severity = new List<Severity>{
				new Severity { SeverityName = "Severe", SeverityDisplay = "嚴重", Color = "#cb1112",BgColor = "#FF9F9F",  Min = 1, Max = 10 },
				new Severity { SeverityName = "Warning", SeverityDisplay = "警告", Color = "#FF8A15",BgColor = "#FFFF2D",  Min=11, Max = 20},
				new Severity { SeverityName = "Informational", SeverityDisplay = "資訊", Color = "#006699" ,BgColor = "#5BBDFF", Min =21, Max = 30},
				new Severity { SeverityName = "Diagnostic", SeverityDisplay = "診斷", Color = "#CC00CC" ,BgColor = "#FFC4FF",  Min =31, Max = 40}
			};
        }

        public List<Severity> severity { get; set; }
    }

    public class TopGroup
    {
        public TopGroup()
        {
            this.Servers = new List<Machine>();
            this.Events = new List<Event>();
        }

        public List<Event> Events { get; set; }

        public string Name { get; set; }

        public int ObjID { get; set; }

        public List<Machine> Servers { get; set; }

        public int EventServer(string severity)
        {
            var serv = from e in this.Events
                       where e.MySev.SeverityName == severity || String.IsNullOrEmpty(severity)
                       group e by new { MachineName = e.MachineName.ToUpper() }
                           into g
                           select new { g.Key.MachineName };
            return serv.ToList().Count;
        }
    }

    public class TopGroups
    {
        public TopGroups()
        {
            this.Groups = new List<TopGroup>();
            this.Severities = new SeverityList().severity;
        }

        public List<TopGroup> Groups { get; set; }

        public List<Severity> Severities { get; set; }
    }

    public class ViewEventList
    {
        public ViewEventList()
        {
            this.Events = new List<Event>();
        }

        public virtual List<Event> Events { get; set; }

        public int JobId { get; set; }

        public string KSName { get; set; }

        public string MachineName { get; set; }

        public int MachineObjectId { get; set; }
    }

    public class ViewJobsStatus
    {
        public ViewJobsStatus()
        {
            this.JobsStatus = new List<JobsStatus>();
        }

        public List<JobsStatus> JobsStatus { get; set; }

        public string MachineName { get; set; }

        public int MachineObjId { get; set; }
    }

    public class ViewServerList
    {
        public ViewServerList()
        {
            this.Servers = new List<Machine>();
            this.Events = new List<Event>();
            this.Jobs = new List<Job>();
        }

        public ViewServerList(List<Machine> _servers, List<Event> _events, List<Job> _jobs)
        {
            this.Servers = _servers;
            this.Events = _events;
            this.Jobs = _jobs;

            foreach (var item in this.Servers)
            {
                item.Events = (from e in this.Events
                               where e.MachineName.ToUpper() == item.Name.ToUpper()
                               select e).ToList();

                item.EventCount = item.Events.Count;
                item.JobCount = (from j in this.Jobs
                                 where j.MachineObjID == item.MachObjID && (j.Status & 0x1) > 0
                                 select j.KSName).Distinct().ToList().Count;
            }
        }

        public virtual List<Event> Events { get; set; }

        public int GroupID { get; set; }

        public string GroupName { get; set; }

        public virtual List<Job> Jobs { get; set; }

        public virtual List<Machine> Servers { get; set; }

        public List<Event> getEvent(string kpname, string mName)
        {
            mName = (!string.IsNullOrEmpty(mName)) ? mName.ToUpper() : mName;
            var events = from e in this.Events
                         where (e.KPName == kpname || kpname == null)
                         && (e.MachineName.ToUpper() == mName || mName == null)
                         select e;
            return events.ToList();
        }

        public int getEventCount(string kpname, string mName, int? status)
        {
            mName = (!string.IsNullOrEmpty(mName)) ? mName.ToUpper() : mName;

            var events = from e in this.Events
                         where (e.KPName == kpname || kpname == null)
                         && (e.MachineName.ToUpper() == mName || mName == null)
                         && (e.Status == status || status == null)
                         select e;
            return events.ToList().Count;
        }

        public int getEventCount(string mName, int? status)
        {
            mName = (!string.IsNullOrEmpty(mName)) ? mName.ToUpper() : mName;
            var events = from e in this.Events
                         where (e.MachineName.ToUpper() == mName || mName == null)
                          && (e.Status == status || status == null)
                         select e;
            return events.ToList().Count;
        }

        public int getEventMachine()
        {
            var events = from e in this.Events
                         group e by new { MachineName = e.MachineName.ToUpper() }
                             into g
                             select new { g.Key.MachineName };
            return events.ToList().Count;
        }

        public int getJobsCount(int? MachineObj)
        {
            var jobs = from j in this.Jobs
                       where j.MachineObjID == MachineObj || MachineObj == null
                       select j;
            return jobs.ToList().Count;
        }

        public ViewJobsStatus getJobslist(int MachineObj, string MachineName)
        {
            //Only running jobs
            var mjobs = (from j in this.Jobs
                         where j.MachineObjID == MachineObj && (j.Status & 0x1) > 0
                         select new JobsStatus
                         {
                             KSName = j.KSName,
                             Status = j.Status,
                             TotalEvents = getEventCount(j.KSName, MachineName, null),
                             TotalEventsStatus = getKSTopStatus(j.KSName, MachineName, null),
                             OpenEvents = getEventCount(j.KSName, MachineName, 0),
                             OpenEventsStatus = getKSTopStatus(j.KSName, MachineName, 0),
                             AckedEvents = getEventCount(j.KSName, MachineName, 1),
                             AckedEventsStatus = getKSTopStatus(j.KSName, MachineName, 1),
                             ClosedEvents = getEventCount(j.KSName, MachineName, 2),
                             CloseEventsStatus = getKSTopStatus(j.KSName, MachineName, 2)
                         }
                         )
                       .ToList();

            //add event jobs
            MachineName = (!string.IsNullOrEmpty(MachineName)) ? MachineName.ToUpper() : MachineName;
            var eventjobs = (from e in this.Events
                             where e.MachineName.ToUpper() == MachineName
                             &&
                             !(from j in mjobs select j.KSName).Contains(e.KPName)
                             group e by new { e.KPName }
                                 into g
                                 select new JobsStatus
                                 {
                                     KSName = g.Key.KPName,
                                     TotalEvents = getEventCount(g.Key.KPName, MachineName, null),
                                     TotalEventsStatus = getKSTopStatus(g.Key.KPName, MachineName, null),
                                     OpenEvents = getEventCount(g.Key.KPName, MachineName, 0),
                                     OpenEventsStatus = getKSTopStatus(g.Key.KPName, MachineName, 0),
                                     AckedEvents = getEventCount(g.Key.KPName, MachineName, 1),
                                     AckedEventsStatus = getKSTopStatus(g.Key.KPName, MachineName, 1),
                                     ClosedEvents = getEventCount(g.Key.KPName, MachineName, 2),
                                     CloseEventsStatus = getKSTopStatus(g.Key.KPName, MachineName, 2)
                                 }
                             ).ToList();
            mjobs.AddRange(eventjobs.ToList());

            var mJobsStatus = new ViewJobsStatus();
            mJobsStatus.MachineName = MachineName;
            mJobsStatus.MachineObjId = MachineObj;
            mJobsStatus.JobsStatus = mjobs.ToList();

            return mJobsStatus;
        }

        public Severity getKSTopStatus(string kpname, string mName, int? status)
        {
            mName = (!string.IsNullOrEmpty(mName)) ? mName.ToUpper() : mName;
            var te = this.Events
                            .Where(e => (e.KPName == kpname || kpname == null))
                            .Where(e => (e.MachineName.ToUpper() == mName || mName == null))
                            .Where(e => (e.Status == status || status == null))
                            .OrderBy(e => e.Severity)
                            .FirstOrDefault();

            Severity sl = new Severity();
            if (te != null)
            {
                sl = new SeverityList().severity.Single(s => s.SeverityName == te.MySev.SeverityName);
            }

            return sl;
        }

        public Severity getTopStatus(string mName, int? eventState)
        {
            mName = (!string.IsNullOrEmpty(mName)) ? mName.ToUpper() : mName;
            var te = this.Events
                            .Where(e => e.MachineName.ToUpper() == mName && (e.Status == eventState || eventState == null))
                            .OrderBy(e => e.Severity)
                            .FirstOrDefault();

            Severity sl = new Severity();
            if (te != null)
            {
                sl = new SeverityList().severity.Single(s => s.SeverityName == te.MySev.SeverityName);
            }

            return sl;
        }
    }
}