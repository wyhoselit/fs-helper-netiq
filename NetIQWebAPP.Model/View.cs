using System;
using System.Collections.Generic;

namespace NetIQWebAPP.Models
{
    public class View
    {
        public View()
        {
            this.ViewHierarchies = new List<ViewHierarchy>();
            this.ViewServerObjects = new List<ViewServerObject>();
        }

        public int CreateTime { get; set; }

        public byte[] CreateUserID { get; set; }

        public Nullable<int> MapID { get; set; }

        public int ModificationTime { get; set; }

        public string Name { get; set; }

        public virtual QDBObject Object { get; set; }

        public int RootObjID { get; set; }

        public int Status { get; set; }

        public virtual ICollection<ViewHierarchy> ViewHierarchies { get; set; }

        public int ViewID { get; set; }
        public virtual ICollection<ViewServerObject> ViewServerObjects { get; set; }

        public string ViewType { get; set; }
    }
}