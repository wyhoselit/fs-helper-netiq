using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class ParentJobProperty
    {
        public ParentJobProperty()
        {
            this.ParentJobScripts = new List<ParentJobScript>();
        }

        public int JobID { get; set; }
        public int VersID { get; set; }
        public int LangID { get; set; }
        public Nullable<int> PropID { get; set; }
        public virtual Job Job { get; set; }
        public virtual Prop Prop { get; set; }
        public virtual ICollection<ParentJobScript> ParentJobScripts { get; set; }
    }
}
