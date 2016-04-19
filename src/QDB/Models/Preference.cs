using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class Preference
    {
        public string MachineName { get; set; }
        public byte[] UserID { get; set; }
        public string SectionName { get; set; }
        public string KeyName { get; set; }
        public string Value { get; set; }
    }
}
