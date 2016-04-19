using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class MPropertyLastSync
    {
        public string TableName { get; set; }
        public byte[] LastMarkQDB { get; set; }
        public System.DateTime ModTime { get; set; }
    }
}
