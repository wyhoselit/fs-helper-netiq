using System.ComponentModel.DataAnnotations;

namespace TSMC.Models
{
    public class Role
    {
        public int RoleId { get; set; }

        [Required]
        [StringLength(50)]
        public string RoleName { get; set; }

        [StringLength(200)]
        public string RoleDescription { get; set; }

        public int rootid { get; set; }

        public string exclude { get; set; }
        public bool active { get; set; }
    }
}