using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using CosntosoUniversity.Models;

namespace CosntosoUniversity.ViewModels
{
    public class InstructorIndexData
    {
        /* 
         * The list of instructors displays related data 
from the OfficeAssignment entity. 
The Instructor and OfficeAssignment entities are in a one-to-zero-or-one relationship. 
You'll use eager loading for the OfficeAssignment entities. 
As explained earlier, eager loading is typically more efficient 
when you need the related data for all retrieved rows of the primary table. 
In this case, you want to display office assignments for all displayed instructors.

When the user selects an instructor, related Course entities are displayed. 
The Instructor and Course entities are in a many-to-many relationship. 
You will use eager loading for the Course entities and their related Department entities. 
In this case, lazy loading might be more efficient 
because you need courses only for the selected instructor. 
However, this example shows how to use eager 
loading for navigation properties within entities that are themselves in navigation properties.

When the user selects a course, related data from the Enrollments entity set is displayed. 
The Course and Enrollment entities are in a one-to-many relationship. 
You'll add explicit loading for Enrollment entities and their related Student entities. (Explicit loading isn't necessary because lazy loading is enabled, but this shows how to do explicit loading.)
 */
        public IEnumerable<Instructor> Instructors { get; set; }
        public IEnumerable<Course> Courses { get; set; }
        public IEnumerable<Enrollment> Enrollments { get; set; }

    }
} 