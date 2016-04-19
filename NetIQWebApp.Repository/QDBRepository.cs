using System;
using System.Collections.Generic;
using System.Linq;

using NetIQWebAPP.Models;

namespace NetIQWebAPP.Repository
{
    public class QDBRepository : RepositoryBase<QDBContext>, IQDBRepository
    {
        public QDBObject GetObject(int objid)
        {
            return DataContext.Objects.Find(objid);
        }

        public DateTime GetEventFirstDate()
        {
            using (var _db = DataContext)
            {
                var firstInt = _db.Events
                                .Include("EventDetail")
                                .Where (e => e.EventDetail.FirstOccurTime != null)
                                .OrderBy(e => e.EventDetail.FirstOccurTime)
                                .FirstOrDefault();

                return ComLib.UnixTimeStampToDateTime(firstInt.EventDetail.FirstOccurTime);
            }
        }

        public TopGroups GetTopGroup(int? rootid, List<string> exclude, string startDate, string endDate)
        {
            var _startDate = ComLib.ConverttoDate(startDate);
            var _endDate = ComLib.ConverttoDate(endDate).AddSeconds(86399);
            var tg = new TopGroups();
            using (var _db = DataContext)
            {
                rootid = rootid ?? 1;

                var g = (from vh in _db.ViewHierarchies
                                           .Include("Object")
                         where vh.ParentObjID == rootid
                         && vh.ViewID == 0
                         && !(exclude.Contains(vh.Object.Name))
                         &&
                         (
                             vh.Object.ObjID != vh.Object.RootMachineObjID
                             || vh.Object.RootMachineObjID.HasValue == false
                         )
                         select vh).ToList();

                foreach (var item in g)
                {
                    var gServers = GetMachine(new List<int>() { item.ObjID });
                    tg.Groups.Add(
                            new TopGroup
                            {
                                ObjID = item.ObjID,
                                Name = item.Object.Name,
                                Servers = gServers,
                                Events = GetEvent(gServers, _startDate, _endDate, null)
                            }
                        );
                }
            }
            return tg;
        }

        public ViewServerList GetServerList(int? group, int? rootid, List<string> exclude, string severity, string startDate, string endDate)
        {
            var serverlist = new ViewServerList();
            var groupids = new List<int>();
            var _startDate = ComLib.ConverttoDate(startDate);
            var _endDate = ComLib.ConverttoDate(endDate).AddSeconds(86399);

            var groupid = (group > 0) ? (int)group : (int)rootid;
            using (var _db = DataContext)
            {
                if (group == 0)
                {
                    rootid = rootid ?? 1;

                    groupids = (from vh in _db.ViewHierarchies
                                               .Include("Object")
                                where vh.ParentObjID == rootid
                                && vh.ViewID == 0
                                && !(exclude.Contains(vh.Object.Name))
                                &&
                                (
                                    vh.Object.ObjID != vh.Object.RootMachineObjID
                                    || vh.Object.RootMachineObjID.HasValue == false
                                )
                                select vh.ObjID).ToList();
                }
                else
                {
                    groupids.Add((int)group);
                }
                var groupName = GetObject(groupid).Name;

                //problem ? no groupid get
                if (groupids.Count == 0) return serverlist;

                var servers = GetMachine(groupids);

                serverlist = new ViewServerList(
                            servers,
                            GetEvent(servers, _startDate, _endDate, severity),
                            GetJobs(servers.Select(s => s.MachObjID).ToList())
                    );
                serverlist.GroupID = groupid;
                serverlist.GroupName = groupName;
            }

            return serverlist;
        }

        public ViewServerList GetJobList(int mid, string severity, string startDate, string endDate)
        {
            var serverlist = new ViewServerList();

            var _startDate = ComLib.ConverttoDate(startDate);
            var _endDate = ComLib.ConverttoDate(endDate).AddSeconds(86399);

            var servers = new List<Machine>(){
                        new Machine(){
                         MachObjID= mid,
                         Name = GetObject(mid).Name
                        }
                };
            var jobs = GetJobs(servers.Select(s => s.MachObjID).ToList()).Where(j => (j.Status & 0x1) == 1).ToList();
            var events = GetEvent(servers, _startDate, _endDate, severity);
            var eventToJobs = new List<Job>();

            eventToJobs = events
                                      .GroupBy(e => new { e.KPName })
                                      .Select(e => new Job
              {
                  KSName = e.Key.KPName
              })
                                              .ToList();

            var otherJobs = eventToJobs
                                  .Where(e => !(jobs.Select(j => j.KSName)).Contains(e.KSName))
                                  .ToList();

            var allJobs = jobs
                                  .Union(otherJobs)
                                  .GroupBy(j => new { j.JobID, j.KSName, j.Status })
                                  .Select(g => new Job
                                  {
                                      JobID = g.Key.JobID,
                                      KSName = g.Key.KSName,
                                      Status = g.Key.Status
                                  }).ToList();

            serverlist = new ViewServerList(
                        servers,
                        events,
                       allJobs
                );
            serverlist.GroupID = (int)mid;
            serverlist.GroupName = GetObject((int)mid).Name;

            return serverlist;
        }

        public ViewEventList GetEventByKSname(string kpname, int mid, string startDate, string endDate, string severity)
        {
            using (var _db = DataContext)
            {
                string mName = GetObject(mid).Name;

                var eventsList = new ViewEventList()
                {
                    KSName = kpname,
                    MachineObjectId = mid,
                    MachineName = mName
                };

                if (String.IsNullOrEmpty(kpname)) return eventsList;
                var _startDate = ComLib.ConverttoDate(startDate);
                var _endDate = ComLib.ConverttoDate(endDate).AddSeconds(86399);

                var _sDate = ComLib.DateTimeToUnixTimestamp(_startDate);
                var _eDate = ComLib.DateTimeToUnixTimestamp(_endDate);

                var events = (from e in _db.Events
                                .Include("EventDetail")
                              where (
                                  e.EventDetail.FirstOccurTime != null
                                  && e.KPName == kpname
                                  && e.MachineName == mName
                                  && e.ParentEventID != null
                                  &&
                                    (
                                       (e.LastOccurTime >= _sDate && e.LastOccurTime <= _eDate)
                                       ||
                                      (e.EventDetail.FirstOccurTime >= _sDate && e.EventDetail.FirstOccurTime <= _eDate)
                                    )
                                  )
                              select e
                         ).ToList();

                eventsList.Events = events.Where(e => e.MySev.SeverityName == severity || String.IsNullOrEmpty(severity))
                                .Select(e => new Event
                                {
                                    EventID = e.EventID,
                                    EventMsg = e.EventMsg,
                                    JobID = e.JobID,
                                    LastOccurTime = e.LastOccurTime,
                                    ModificationTime = e.ModificationTime,
                                    Severity = e.Severity,
                                    EventDetail = e.EventDetail,
                                    ObjID = e.ObjID,
                                    MachineName = e.MachineName,
                                    MachineObjID = e.MachineObjID,
                                    Status = e.Status,
                                }
                                )
                                .ToList();

                return eventsList;
            }
        }

        public ViewEventList GetEventByJobid(int jobid, int mid, string startDate, string endDate, string severity)
        {
            using (var _db = DataContext)
            {
                var kpname = _db.Jobs.Find(jobid).KSName;

                var eventsList = new ViewEventList()
                    {
                        JobId = jobid,
                        KSName = kpname,
                        MachineObjectId = mid,
                        MachineName = GetObject(mid).Name
                    };

                if (jobid == 0) return eventsList;
                var _startDate = ComLib.ConverttoDate(startDate);
                var _endDate = ComLib.ConverttoDate(endDate).AddSeconds(86399);

                var _sDate = ComLib.DateTimeToUnixTimestamp(_startDate);
                var _eDate = ComLib.DateTimeToUnixTimestamp(_endDate);

                var events = (from e in _db.Events
                                .Include("EventDetail")
                              where (
                                  e.EventDetail.FirstOccurTime != null
                                  && e.KPName == kpname
                                  && e.MachineObjID == mid
                                  && e.ParentEventID != null
                                  &&
                                    (
                                       (e.LastOccurTime >= _sDate && e.LastOccurTime <= _eDate)
                                       ||
                                      (e.EventDetail.FirstOccurTime >= _sDate && e.EventDetail.FirstOccurTime <= _eDate)
                                    )
                                  )
                              select e
                         ).ToList();

                eventsList.Events = events.Where(e => e.MySev.SeverityName == severity || String.IsNullOrEmpty(severity))
                                .Select(e => new Event
                                {
                                    EventID = e.EventID,
                                    EventMsg = e.EventMsg,
                                    JobID = e.JobID,
                                    LastOccurTime = e.LastOccurTime,
                                    ModificationTime = e.ModificationTime,
                                    Severity = e.Severity,
                                    EventDetail = e.EventDetail,
                                    ObjID = e.ObjID,
                                    MachineName = e.MachineName,
                                    MachineObjID = e.MachineObjID,
                                    Status = e.Status,
                                }
                                )
                                .ToList();

                return eventsList;
            }
        }

        public List<Event> GetEvent(List<Machine> gServers, DateTime startDate, DateTime endDate, string severity)
        {
            var events = new List<Event>();

            if (gServers.Count == 0) return events;

            var _db = DataContext;

            var _sDate = ComLib.DateTimeToUnixTimestamp(startDate);
            var _eDate = ComLib.DateTimeToUnixTimestamp(endDate);
            var m = gServers.Select(s => s.Name);

            events = (from e in _db.Events
                            .Include("EventDetail")
                      where (
                          e.EventDetail.FirstOccurTime != null 
                          && m.Contains(e.MachineName)
                          && e.ParentEventID != null
                          &&
                            (
                               (e.LastOccurTime >= _sDate && e.LastOccurTime <= _eDate)
                               ||
                              (e.EventDetail.FirstOccurTime >= _sDate && e.EventDetail.FirstOccurTime <= _eDate)
                            )
                          )
                      select e
                     ).ToList();
            events = events.Where(e => e.MySev.SeverityName == severity || String.IsNullOrEmpty(severity)).ToList();

            return events;
        }

        public List<Machine> GetMachine(List<int> objID)
        {
            List<Machine> servers = new List<Machine>();
            if (objID.Count == 0) return servers;

            var _db = DataContext;

            // all relate object
            var lists = (from vh in _db.ViewHierarchies
                                .Include("Object")
                         where vh.ViewID == 0
                         && objID.Contains((int)vh.ParentObjID)
                         &&
                         (
                         vh.Object.IsMachine == 1
                         || vh.Object.RootMachineObjID.HasValue == false
                         )
                         select vh).ToList();
            var allserver = lists
                            .Where(l => l.Object.IsMachine == 1)
                            .Select(vh =>
                                new Machine
                                {
                                    MachObjID = vh.ObjID,
                                    Name = vh.Object.Name
                                }
                            )
                            .ToList();
            servers.AddRange(allserver);

            List<int> notm = lists
                            .Where(l => l.Object.IsMachine != 1)
                            .Select(s => s.ObjID)
                            .ToList();

            servers.AddRange(GetMachine(notm));

            return servers;
        }

        public List<Job> GetRunningJobs(List<int> objID)
        {
            var jobs = new List<Job>();

            if (objID.Count > 0)
            {
                jobs = (from j in DataContext.Jobs
                        where objID.Contains((int)j.MachineObjID)
                         && j.ParentJobID != null
                         && (j.Status & 0x1) > 0
                        select j
                          ).ToList();
            }
            return jobs;
        }

        public List<Job> GetJobs(List<int> MachineObjID)
        {
            var jobs = new List<Job>();

            if (MachineObjID.Count > 0)
            {
                jobs = (from j in DataContext.Jobs
                        where MachineObjID.Contains((int)j.MachineObjID)
                         && j.ParentJobID != null
                        select j
                          ).ToList();
            }
            return jobs;
        }
    }
}