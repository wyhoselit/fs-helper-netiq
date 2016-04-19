using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class VirtualK
    {
        public VirtualK()
        {
            this.KS = new List<K>();
            this.ObjectTypes = new List<ObjectType>();
        }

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
        public int IsKSBAG { get; set; }
        public int IsKSBAGMEMBER { get; set; }
        public virtual ICollection<K> KS { get; set; }
        public virtual ICollection<ObjectType> ObjectTypes { get; set; }
    }
}
