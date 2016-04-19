using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class ActionTmpl
    {
        public ActionTmpl()
        {
            this.ActionBaseScripts = new List<ActionBaseScript>();
            this.ActionParentProperties = new List<ActionParentProperty>();
        }

        public int ActionID { get; set; }
        public Nullable<int> ParentActionID { get; set; }
        public string ActionName { get; set; }
        public int OwnerJobID { get; set; }
        public int ActionIdx { get; set; }
        public Nullable<int> VirtualJobID { get; set; }
        public int ChildInvokeCount { get; set; }
        public Nullable<int> BiasedTime { get; set; }
        public Nullable<int> ActionDefXMLPt { get; set; }
        public Nullable<int> LastSubmitTime { get; set; }
        public Nullable<int> LastCompletionTime { get; set; }
        public Nullable<int> ModificationTime { get; set; }
        public Nullable<int> PropID { get; set; }
        public Nullable<byte> QDW_Flag { get; set; }
        public virtual ICollection<ActionBaseScript> ActionBaseScripts { get; set; }
        public virtual ICollection<ActionParentProperty> ActionParentProperties { get; set; }
        public virtual Job Job { get; set; }
        public virtual Prop Prop { get; set; }
    }
}
