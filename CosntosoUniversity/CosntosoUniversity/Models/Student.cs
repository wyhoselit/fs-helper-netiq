using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel;

namespace CosntosoUniversity.Models
{
    public class Student : Person
    {
        

        // The ApplyFormatInEditMode setting specifies that this formatting should also be applied when the value is displayed in a text box for editing. 

        [DisplayName("Enrollment Date")]
        [DisplayFormat(DataFormatString="{0:d}",
            ApplyFormatInEditMode= true)]
        public DateTime? EnrollmentDate { get; set; }
        public virtual ICollection<Enrollment> Enrollments { get; set; }
        //The Enrollments property is a navigation property. 
        //    Navigation properties hold other entities 
        //        that are related to this entity. 


       // Navigation properties are typically defined 
       // as virtual so that they can take advantage 
       // of an Entity Framework function called 
       // lazy loading. 
       // (Lazy loading will be explained later, 
       // in the Reading Related Data tutorial later 
       //in this series.) 
       // If a navigation property can hold multiple entities 
       //(as in many-to-many or one-to-many relationships), 
       // its type must be ICollection.


    }
}