using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.ComponentModel.DataAnnotations;

namespace CosntosoUniversity.Models
{
    public class Enrollment
    {
        public int EnrollmentID { get; set; }
        public int CourseID { get; set; }
        public int PersonID { get; set; }

        //The question mark after the decimal type 
        //declaration indicates that the Grade property 
        //is nullable.
        [DisplayFormat(DataFormatString="{0:#.#}"
            ,ApplyFormatInEditMode=true
            ,NullDisplayText="No garde")]
        public decimal? Grade { get; set; }

        public virtual Course Course { get; set; }
        public virtual Student Student { get; set; }

        //The PersonID property is a foreign key, 
        //and the corresponding navigation property 
        //is Student. An Enrollment entity is associated 
        //with one Student entity, 
        //so the property can only hold a single Student entity
         //(unlike the Student.Enrollments navigation property you saw earlier, 
         //   which can hold multiple Enrollment entities).
    }
}