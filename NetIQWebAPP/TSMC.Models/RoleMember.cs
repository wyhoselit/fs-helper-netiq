using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.ComponentModel.DataAnnotations;

namespace TSMC.Models
{
    public class RoleMember
    {
        public int ID { get; set; }

        public int RoleId { get; set; }

        [StringLength(33)]
        public string EMPLID { get; set; }

        [StringLength(30)]
        public string DEPTID { get; set; }

        public Boolean IsManager { get; set; }

        public Boolean active { get; set; }
    }
}
