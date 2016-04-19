using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class C__VirtualKS
    {
        public int VirtualKSID { get; set; }
        public string Name { get; set; }
        public Nullable<int> ParentVKSID { get; set; }
        public int VersID { get; set; }
        public int LangID { get; set; }
        public int Status { get; set; }
        public int Platform { get; set; }
        public int CreateTime { get; set; }
        public byte[] CreateUserID { get; set; }
        public string Comment { get; set; }
        public int IconID { get; set; }
        public int ModificationTime { get; set; }
        public int IsDeleted { get; set; }
    }
}
