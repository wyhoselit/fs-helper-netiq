using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class rpInfoGroup
    {
        public int idInfoGroup { get; set; }
        public string Name { get; set; }
        public string Description { get; set; }
        public string AggregationName { get; set; }
        public string Aggregation { get; set; }
        public int Status { get; set; }
        public int MaxItemID { get; set; }
        public Nullable<int> TextPointerID { get; set; }
    }
}
