using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class Job
    {
        public Job()
        {
            this.ActionTmpls = new List<ActionTmpl>();
            this.EventTransitions = new List<EventTransition>();
            this.JobObjects = new List<JobObject>();
            this.ParentJobProperties = new List<ParentJobProperty>();
        }

        public int JobID { get; set; }
        public string KSName { get; set; }
        public Nullable<int> ParentJobID { get; set; }
        public Nullable<int> VirtualJobID { get; set; }
        public int VersID { get; set; }
        public int LangID { get; set; }
        public Nullable<int> OrigViewID { get; set; }
        public Nullable<int> Status { get; set; }
        public Nullable<int> MachineObjID { get; set; }
        public Nullable<int> DropKPObjID { get; set; }
        public byte[] SubmitUserID { get; set; }
        public Nullable<int> SubmitTime { get; set; }
        public byte[] StopUserID { get; set; }
        public Nullable<int> StopTime { get; set; }
        public byte[] PauseUserID { get; set; }
        public Nullable<int> PauseTime { get; set; }
        public byte[] RestartUserID { get; set; }
        public Nullable<int> RestartTime { get; set; }
        public Nullable<int> MCPauseTime { get; set; }
        public Nullable<int> LastRunTime { get; set; }
        public Nullable<int> ModificationTime { get; set; }
        public int ChildCount { get; set; }
        public int ChildRunningCount { get; set; }
        public int ChildOpenCount { get; set; }
        public int ChildStopCount { get; set; }
        public int ChildErrorCount { get; set; }
        public Nullable<int> IconID { get; set; }
        public Nullable<int> SourceID { get; set; }
        public string BuildID { get; set; }
        public Nullable<int> PropID { get; set; }
        public Nullable<byte> QDW_Flag { get; set; }
        public Nullable<int> ReservedInteger1 { get; set; }
        public Nullable<int> ReservedInteger2 { get; set; }
        public string ReservedVarchar1 { get; set; }
        public Nullable<int> MasterJobID { get; set; }
        public Nullable<int> NodeID { get; set; }
        public string DisplayAs { get; set; }
        public virtual ICollection<ActionTmpl> ActionTmpls { get; set; }
        public virtual ICollection<EventTransition> EventTransitions { get; set; }
        public virtual Prop Prop { get; set; }
        public virtual ICollection<JobObject> JobObjects { get; set; }
        public virtual ICollection<ParentJobProperty> ParentJobProperties { get; set; }
    }
}
