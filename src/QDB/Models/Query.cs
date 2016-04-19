using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class Query
    {
        public int ViewID { get; set; }
        public byte[] CreateUserID { get; set; }
        public int CreateTime { get; set; }
        public int ParentGrpObjID { get; set; }
        public int GrpObjID { get; set; }
        public int RuleID { get; set; }
        public int PrecedenceID { get; set; }
        public virtual Rule Rule { get; set; }
        public virtual View View { get; set; }
    }
}
