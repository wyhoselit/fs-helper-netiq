using System;
using System.Collections.Generic;
using NetIQWebAPP.Models;

namespace NetIQWebAPP.Repository
{
    public interface IQDBRepository
    {
        ViewEventList GetEventByJobid(int jobid, int mid, string startDate, string endDate, string severity);

        ViewEventList GetEventByKSname(string kpname, int mid, string startDate, string endDate, string severity);

        DateTime GetEventFirstDate();

        ViewServerList GetJobList(int mid, string severity, string startDate, string endDate);

        QDBObject GetObject(int objid);

        ViewServerList GetServerList(int? group, int? rootid, List<string> exclude, string severity, string startDate, string endDate);

        TopGroups GetTopGroup(int? rootid, List<string> exclude, string startDate, string endDate);
    }
}