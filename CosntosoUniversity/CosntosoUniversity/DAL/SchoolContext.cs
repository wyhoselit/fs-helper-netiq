using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Data.Entity;
using System.Data.Entity.ModelConfiguration.Conventions;


namespace CosntosoUniversity.Models
{
    public class SchoolContext :DbContext
    {
        //In Entity Framework terminology, an entity set typically corresponds 
        //to a database table, and an entity corresponds to a row in the table.


        public DbSet<Course> Courses { get; set; }
        public DbSet<Department> Departments { get; set; }
        public DbSet<Enrollment> Enrollments { get; set; }
        public DbSet<Instructor> Instructors { get; set; }
        public DbSet<Student> Students { get; set; }
        public DbSet<OfficeAssignment> OfficeAssignments { get; set; }
        public DbSet<Person> People { get; set; }



        //The statement in the OnModelCreating method prevents table names 
        //from being pluralized. 
        //If you didn't do this, the generated tables would be named Students, 
        //Courses, and Enrollments. 
        //Instead, the table names will be Student, Course, and Enrollment. 
        //Developers disagree about whether table names should be pluralized or not. 


        protected override void OnModelCreating(DbModelBuilder modelBuilder)
        {
            modelBuilder.Conventions.Remove <PluralizingTableNameConvention>();

            //A one-to-zero-or-one relationship 
            // between the Instructor and OfficeAssignment entities:

            modelBuilder.Entity<Instructor>()
                .HasOptional(p =>p.OfficeAssignment)
                .WithRequired(p=>p.Instructor);

            //A many-to-many relationship 
            //between the Instructor and Course entities. 
            //The code specifies the table and column names for the join table. 
            //Code First can configure the many-to-many relationship 
            //for you without this code, 
            //but if you don't call it, you will get default names 
            //such as InstructorPersonID for the PersonID column.


            modelBuilder.Entity<Course>()
                .HasMany(c => c.Instructors)
                .WithMany(i => i.Courses)
                .Map(t => t.MapLeftKey("CourseID")
                    .MapRightKey("PersonID")
                    .ToTable("CourseInstructor"));

            //A zero-or-one-to-many relationship 
            //between the Instructor and Department tables. 
            //In other words, a department may or may not have an instructor 
            //assigned to it as administrator; 
            //the assigned administrator is represented 
            //by the Department.Administrator navigation property:


            modelBuilder.Entity<Department>()
                .HasOptional(x => x.Administrator);


        }

        //Setting the Connection String
        //<add name="SchoolContext" connectionString="Data Source=|DataDirectory|School.sdf" providerName="System.Data.SqlServerCe.4.0"/>

    }
}