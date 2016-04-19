using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class Event
    {
        public int EventID { get; set; }
        public Nullable<int> ParentEventID { get; set; }
        public Nullable<int> JobID { get; set; }
        public int MachineObjID { get; set; }
        public string MachineName { get; set; }
        public int Status { get; set; }
        public int LastOccurTime { get; set; }
        public Nullable<int> ObjID { get; set; }
        public string KPName { get; set; }
        public int Severity { get; set; }
        public string EventMsg { get; set; }
        public int Occurrence { get; set; }
        public Nullable<int> IconID { get; set; }
        public int ModificationTime { get; set; }
        public Nullable<int> ChildComment { get; set; }
        public int RootSrvObjID { get; set; }
        public Nullable<double> Value { get; set; }
        public Nullable<byte> QDW_Flag { get; set; }
        public Nullable<int> DepJobID { get; set; }
        public string ElementID { get; set; }
        public virtual EventDetail EventDetail { get; set; }
        public virtual EventTransition EventTransition { get; set; }
    }
}
