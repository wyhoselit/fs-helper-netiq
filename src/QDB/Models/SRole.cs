using System;
using System.Collections.Generic;

namespace QDB.Models
{
    public class SRole
    {
        public SRole()
        {
            this.SExRights = new List<SExRight>();
            this.SRoleKS = new List<SRoleK>();
            this.SRoleRights = new List<SRoleRight>();
            this.SRoleViews = new List<SRoleView>();
            this.SUsers = new List<SUser>();
            this.SUserRoles = new List<SUserRole>();
        }

        public int RoleID { get; set; }
        public string RoleName { get; set; }
        public int SpecificViews { get; set; }
        public int Rights { get; set; }
        public virtual ICollection<SExRight> SExRights { get; set; }
        public virtual ICollection<SRoleK> SRoleKS { get; set; }
        public virtual ICollection<SRoleRight> SRoleRights { get; set; }
        public virtual ICollection<SRoleView> SRoleViews { get; set; }
        public virtual ICollection<SUser> SUsers { get; set; }
        public virtual ICollection<SUserRole> SUserRoles { get; set; }
    }
}
