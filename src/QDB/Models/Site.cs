using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class Site
    {
        public int SiteID { get; set; }
        public string Name { get; set; }
        public int Type { get; set; }
        public Nullable<int> Status { get; set; }
        public int CreateTime { get; set; }
        public int UpgradeTime { get; set; }
        public string Description { get; set; }
        public byte[] LicenseNo { get; set; }
        public int UniqID { get; set; }
        public byte[] SiteKey { get; set; }
    }
}
