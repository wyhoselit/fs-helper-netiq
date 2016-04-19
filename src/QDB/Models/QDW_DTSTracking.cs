using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class QDW_DTSTracking
    {
        public int idQDW_DTSTracking { get; set; }
        public System.DateTime SQLTime { get; set; }
        public string RDBServerName { get; set; }
        public string RDBSQLServerName { get; set; }
        public string RDBDatabaseName { get; set; }
        public string Version { get; set; }
        public string Description { get; set; }
        public Nullable<System.Guid> DTSLineage_Full { get; set; }
        public Nullable<int> DTSLineage_Short { get; set; }
    }
}
