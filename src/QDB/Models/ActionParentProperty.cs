using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class ActionParentProperty
    {
        public int ActionID { get; set; }
        public int VersID { get; set; }
        public int PropID { get; set; }
        public virtual ActionTmpl ActionTmpl { get; set; }
        public virtual Prop Prop { get; set; }
    }
}
