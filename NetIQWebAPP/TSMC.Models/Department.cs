using System.ComponentModel.DataAnnotations;

namespace TSMC.Models
{
    public class Department
    {
        [Key]
        [StringLength(30)]
        public string DEPTID { get; set; }

        [StringLength(180)]
        public string DESCR { get; set; }

        [StringLength(180)]
        public string TW_CHINESE_DESCR { get; set; }

        [StringLength(30)]
        public string DESCRSHORT { get; set; }

        [StringLength(33)]
        public string MANAGER_ID { get; set; }

        [StringLength(12)]
        public string TW_SITE_CODE { get; set; }

        [StringLength(30)]
        public string DEPT_LEVEL { get; set; }

        [StringLength(60)]
        public string REPORT_TO { get; set; }

        [StringLength(30)]
        public string TW_COST_CENTRE_CD { get; set; }

        [StringLength(30)]
        public string LOCATION { get; set; }
    }
}