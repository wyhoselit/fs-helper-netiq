using System;
using System.ComponentModel.DataAnnotations;

namespace TSMC.Models
{
    public class RoleMember
    {
        public Boolean active { get; set; }

        [StringLength(30)]
        public string DEPTID { get; set; }

        [StringLength(33)]
        public string EMPLID { get; set; }

        public int ID { get; set; }

        public Boolean IsManager { get; set; }

        public int RoleId { get; set; }
    }
}