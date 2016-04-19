using System;
using System.Collections.Generic;

namespace NetIQWebAPP.Models
{
    public class ObjectType
    {
        public ObjectType()
        {
            this.Objects = new List<QDBObject>();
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

        public virtual ICollection<QDBObject> Objects { get; set; }
    }
}