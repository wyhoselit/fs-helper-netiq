using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class View
    {
        public View()
        {
            this.Queries = new List<Query>();
            this.SRoleViews = new List<SRoleView>();
            this.ViewHierarchies = new List<ViewHierarchy>();
            this.ViewServerObjects = new List<ViewServerObject>();
        }

        public int ViewID { get; set; }
        public string Name { get; set; }
        public byte[] CreateUserID { get; set; }
        public int CreateTime { get; set; }
        public Nullable<int> MapID { get; set; }
        public int RootObjID { get; set; }
        public int ModificationTime { get; set; }
        public string ViewType { get; set; }
        public int Status { get; set; }
        public virtual CC_ViewWithServerMembershipChange CC_ViewWithServerMembershipChange { get; set; }
        public virtual QDBObject Object { get; set; }
        public virtual ICollection<Query> Queries { get; set; }
        public virtual ICollection<SRoleView> SRoleViews { get; set; }
        public virtual ICollection<ViewHierarchy> ViewHierarchies { get; set; }
        public virtual ICollection<ViewServerObject> ViewServerObjects { get; set; }
    }
}
