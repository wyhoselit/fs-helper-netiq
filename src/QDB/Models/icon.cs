using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class icon
    {
        public int iconid { get; set; }
        public string name { get; set; }
        public string description { get; set; }
        public byte[] image { get; set; }
        public Nullable<int> format { get; set; }
        public Nullable<int> platform { get; set; }
    }
}
