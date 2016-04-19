using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class CC_CMLastModFetchTime
    {
        public int CacheManagerID { get; set; }
        public string TableName { get; set; }
        public int LastRetrievalTime { get; set; }
        public int ModificationTime { get; set; }
        public int FullRetrievalRequired { get; set; }
        public Nullable<int> MyLastVSGModRefreshTime { get; set; }
    }
}
