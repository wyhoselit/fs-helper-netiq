using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class ObjectType
    {
        public ObjectType()
        {
            this.KS_ObjectType = new List<KS_ObjectType>();
            this.Objects = new List<QDBObject>();
            this.VirtualKS = new List<VirtualK>();
        }

        public int TypeID { get; set; }
        public string Name { get; set; }
        public int IconID { get; set; }
        public string Header1 { get; set; }
        public string Header2 { get; set; }
        public string Header3 { get; set; }
        public string Header4 { get; set; }
        public string Header5 { get; set; }
        public string Header6 { get; set; }
        public string Header7 { get; set; }
        public string Header8 { get; set; }
        public Nullable<int> ComponentID { get; set; }
        public Nullable<int> VTypeID { get; set; }
        public virtual Component Component { get; set; }
        public virtual ICollection<KS_ObjectType> KS_ObjectType { get; set; }
        public virtual ICollection<QDBObject> Objects { get; set; }
        public virtual ICollection<VirtualK> VirtualKS { get; set; }
    }
}
