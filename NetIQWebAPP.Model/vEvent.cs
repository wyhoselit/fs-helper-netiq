using System;

namespace NetIQWebAPP.Models
{
    public class vEvent
    {
        public int EventID { get; set; }

        public Nullable<int> ParentEventID { get; set; }

        public Nullable<int> JobID { get; set; }

        public string ModKSName { get; set; }

        public string Status { get; set; }

        public string Severity { get; set; }

        public int SeverityOrder { get; set; }

        public string MachineName { get; set; }

        public string ServerName { get; set; }

        public string ObjectName { get; set; }

        public Nullable<System.DateTime> LastOccurrenceTime { get; set; }

        public Nullable<System.DateTime> FirstOccurrenceTime { get; set; }

        public Nullable<System.DateTime> LastUTCTime { get; set; }

        public Nullable<System.DateTime> FirstUTCTime { get; set; }

        public Nullable<int> LastOccurrenceSec { get; set; }

        public Nullable<int> FirstOccurrenceSec { get; set; }

        public string ShortEventMessage { get; set; }

        public string LongEventMessage { get; set; }

        public string Comment { get; set; }

        public Nullable<System.DateTime> AcknowledgeTime { get; set; }

        public string UserAcknowledged { get; set; }

        public string RawKSName { get; set; }

        public int MachineObjID { get; set; }

        public int RawStatus { get; set; }

        public Nullable<int> ObjID { get; set; }

        public int RawSeverity { get; set; }

        public Nullable<int> ChildComment { get; set; }

        public int Occurrence { get; set; }

        public int RootSrvObjID { get; set; }

        public Nullable<int> IconID { get; set; }

        public int ModificationTime { get; set; }

        public Nullable<byte> QDW_Flag { get; set; }

        public int LastOccurTime { get; set; }

        public Nullable<int> DropKPObjID { get; set; }

        public int FirstOccurTime { get; set; }

        public string TypeObjName { get; set; }

        public Nullable<int> AckTime { get; set; }

        public byte[] AckUserID { get; set; }
    }
}