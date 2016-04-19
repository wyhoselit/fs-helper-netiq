using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class DataSource
    {
        public int idDataSource { get; set; }
        public string DataSourceName { get; set; }
        public string ServerName { get; set; }
        public string DatabaseName { get; set; }
        public string SubDatabaseName { get; set; }
        public Nullable<int> Type { get; set; }
        public string UserName { get; set; }
        public byte[] Passwd { get; set; }
    }
}
