using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using NetIQWebAPP.Models;

namespace NetIQWebAPP.Repository
{
    public interface IQDBRepository
    {
        QDBObject GetObject(int objid);
        DateTime GetEventFirstDate();
        TopGroups GetTopGroup(int? rootid, List<string> exclude, string startDate, string endDate);
        ViewServerList GetServerList(int? group, int? rootid, List<string> exclude, string severity, string startDate, string endDate);
        ViewServerList GetJobList(int mid, string severity, string startDate, string endDate);
        ViewEventList GetEventByJobid(int jobid, int mid, string startDate, string endDate, string severity);
        ViewEventList GetEventByKSname(string kpname, int mid, string startDate, string endDate, string severity);
    }
}
