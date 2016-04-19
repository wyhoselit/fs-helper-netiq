using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using CosntosoUniversity.Models;

namespace CosntosoUniversity.DAL
{

        //NOTE: interface
    public interface IStudentRepository : IDisposable
    {
        IEnumerable<Student> GetStudents();
        Student GetStudentByID(int studentID);

        void InsertStudent(Student student);
        void DeleteStudent(int studentID);
        void UpdateStudent(Student student);

        void Save();

    }
}