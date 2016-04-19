using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class Prop
    {
        public Prop()
        {
            this.ActionParentProperties = new List<ActionParentProperty>();
            this.ActionTmpls = new List<ActionTmpl>();
            this.Jobs = new List<Job>();
            this.ParentJobProperties = new List<ParentJobProperty>();
        }

        public int PropID { get; set; }
        public Nullable<int> DataSourceXMLPt { get; set; }
        public Nullable<int> ParameterXMLPt { get; set; }
        public Nullable<int> ScheduleXMLPt { get; set; }
        public Nullable<int> AdvanceXMLPt { get; set; }
        public Nullable<int> ActionDefXMLPt { get; set; }
        public Nullable<int> PrivateObjListXMLPt { get; set; }
        public Nullable<int> ReservedInteger1 { get; set; }
        public Nullable<int> ReservedInteger2 { get; set; }
        public string ReservedVarchar { get; set; }
        public virtual ICollection<ActionParentProperty> ActionParentProperties { get; set; }
        public virtual ICollection<ActionTmpl> ActionTmpls { get; set; }
        public virtual ICollection<Job> Jobs { get; set; }
        public virtual ICollection<ParentJobProperty> ParentJobProperties { get; set; }
    }
}
