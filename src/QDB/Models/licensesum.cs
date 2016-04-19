using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class licensesum
    {
        public int id { get; set; }
        public int qty { get; set; }
        public int expiration { get; set; }
        public string viewname { get; set; }
        public string displayname { get; set; }
        public int status { get; set; }
    }
}
