using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using CosntosoUniversity.Models;
using System.Data;

namespace CosntosoUniversity.DAL
{
    public class StudentRepository : IStudentRepository, IDisposable
    {

        // In the original version of the code, students is typed as an IQueryable object. 
        // The query isn't sent to the database until it's converted 
        // into a collection using a method such as ToList, 
        // which means that this Where method becomes a WHERE clause in the SQL query 
        // and is processed by the database. 
        // That in turn means that only the selected entities are returned by the database. 

        // However, as a result of changing context.Students to studentRepository.GetStudents(),
        // the students variable after this statement is an IEnumerable collection 
        // that includes all students in the database. 
        // The end result of applying the Where method is the same, 
        // but now the work is done in memory on the web server and not by the database. 
        // For large volumes of data, this is likely to be inefficient.

        private SchoolContext context;

        public  StudentRepository(SchoolContext context) {
            this.context = context;
        }

        public IEnumerable<Student> GetStudents()
        {
            return context.Students.ToList();
        }

        public Student GetStudentByID (int id)
        {
            return context.Students.Find(id);
        }

        public void InsertStudent(Student student)
        {
            context.Students.Add(student);
        }

        public void DeleteStudent(int studentID)
        {
            Student student = context.Students.Find(studentID);
            context.Students.Remove(student);
        }

        public void UpdateStudent(Student student)
        {
            context.Entry(student).State = EntityState.Modified;
        }

        public void Save()
        {
            context.SaveChanges();

        }



        private bool disposed = false;

        public virtual void Dispose(bool disposing)
        {
            if (!this.disposed)
            {
                if (disposing)
                {
                    context.Dispose();
                }
            }
            this.disposed = true;
        }


        public void Dispose()
        {
            Dispose(true);
            GC.SuppressFinalize(this);
        }
        

    }
}