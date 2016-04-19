using System;
using System.ComponentModel.DataAnnotations;

namespace TSMC.Models
{
    public class Employee
    {
        [Key]
        [StringLength(33)]
        public string EMPLID { get; set; }

        [StringLength(150)]
        public string NAME { get; set; }

        [StringLength(150)]
        public string TW_ENGLISH_NAME { get; set; }

        [StringLength(150)]
        public string TW_EMAIL_ADDRESS { get; set; }

        [StringLength(30)]
        public string DEPTID { get; set; }

        [StringLength(12)]
        public string TW_SHIFT_CODE { get; set; }

        [StringLength(30)]
        public string TW_USERNAME { get; set; }

        [StringLength(72)]
        public string PHONE { get; set; }

        public Nullable<System.DateTime> HIRE_DT { get; set; }

        [StringLength(9)]
        public string TW_EE_CATEGORY { get; set; }

        [StringLength(3)]
        public string SEX { get; set; }

        [StringLength(12)]
        public string TW_SITE_CODE { get; set; }

        [StringLength(12)]
        public string TW_WORKSTATION_CD { get; set; }

        [StringLength(33)]
        public string SUPERVISOR_ID { get; set; }

        [StringLength(33)]
        public string MANAGER_ID { get; set; }

        [StringLength(90)]
        public string DEPTNAME { get; set; }

        [StringLength(30)]
        public string DEPTNAME_ABBRV { get; set; }

        [StringLength(6)]
        public string MANAGER_LEVEL { get; set; }

        [StringLength(1)]
        public string TW_ORG_TITLE { get; set; }
    }
}