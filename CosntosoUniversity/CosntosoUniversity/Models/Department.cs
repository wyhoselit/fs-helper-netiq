using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.ComponentModel.DataAnnotations;

namespace CosntosoUniversity.Models
{
    public class Department
    {
        public int DepartmentID { get; set; }

        [Required(ErrorMessage="Department name is required.")]
        [MaxLength(50)]
        public string Name { get; set; }

        //the Column attribute is being used to change SQL data type mapping 
        //so that the column will be defined 
        //using the SQL Server money type in the database:


        [DisplayFormat(DataFormatString="{0:c}")]
        [Required(ErrorMessage="Budget is required")]
        [Column(TypeName="money")]
        public decimal? Budget { get; set; }

        [DisplayFormat(DataFormatString="{0:d}"
            , ApplyFormatInEditMode=true)]
        [Required(ErrorMessage="Start Date is required")]
        public DateTime StartDate { get; set; }

        [Timestamp]
        public Byte[] Timestamp { get; set; }

        //A department may or may not have an administrator,
        //and an administrator is always an instructor. 

        [Display(Name="Administrator")]
        public int? PersonID { get; set; }

        public virtual Instructor Administrator { get; set; }
        public virtual ICollection<Course> Courses { get; set; }


        //Note By convention, 
        //the Entity Framework enables cascade delete 
        //for non-nullable foreign keys and 
        //for many-to-many relationships. 
        //This can result in circular cascade delete rules, 
        //which will cause an exception when your initializer code runs. 
        //For example, if you didn't define the Department.PersonID property as nullable, 
        //you'd get the following exception message when the initializer runs: 
        //"The referential relationship will result in a cyclical reference that's not allowed."


    }
}