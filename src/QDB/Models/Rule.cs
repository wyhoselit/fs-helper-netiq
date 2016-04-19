using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class Rule
    {
        public Rule()
        {
            this.Queries = new List<Query>();
        }

        public int RuleID { get; set; }
        public Nullable<System.Guid> RuleGUID { get; set; }
        public byte[] CreateUserID { get; set; }
        public int CreateTime { get; set; }
        public string Name { get; set; }
        public string XMLRule { get; set; }
        public string SQL { get; set; }
        public Nullable<int> SQLTextPointerID { get; set; }
        public virtual ICollection<Query> Queries { get; set; }
    }
}
