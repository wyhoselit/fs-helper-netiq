using System;
using System.Collections.Generic;
using System.Data;
using System.Data.Entity;
using System.Linq;
using System.Web;
using System.Web.Mvc;
using CosntosoUniversity.Models;
using CosntosoUniversity.ViewModels;

namespace CosntosoUniversity.Controllers
{ 
    public class InstructorController : Controller
    {
        private SchoolContext db = new SchoolContext();

        //
        // GET: /Instructor/

        public ViewResult Index(Int32? id, Int32? courseID)
        {
            var viewModel = new InstructorIndexData();

            /* This statement specifies eager loading for the Instructor.
                OfficeAssignment and the Instructor.Courses navigation property. 
                For the related Course entities, eager loading is specified for the Course.Department navigation 
                property by using the Select method within the Include method. 
                The results are sorted by last name.
            */


            viewModel.Instructors = db.Instructors
                .Include(i => i.Courses.Select(c=>c.Department))
                    .OrderBy(i=>i.LastName );

            if (id != null)
            {
                /* The Where method returns a collection, 
but in this case the criteria passed to that method result in only a single Instructor entity being returned. 
The Single method converts the collection 
into a single Instructor entity, 
which gives you access to that entity's Courses property. */
                /* You use the Single method on a collection 
when you know the collection will have only one item. 
The Single method throws an exception 
if the collection passed to it is empty 
or if there's more than one item. 
An alternative is SingleOrDefault, 
which returns null if the collection is empty.  */
                /* When you call the Single method, 
you can also pass in the Where condition instead of calling the Where method separately:

.Single(i => i.PersonID == id.Value)
I
instead of:

.Where(I => i.PersonID == id.Value).Single() */

                ViewBag.PersonID = id.Value;
                viewModel.Courses = viewModel.Instructors
                    .Where(i => i.PersonID == id.Value).Single().Courses;
            }

            if (courseID != null)
            {
                ViewBag.CourseID = courseID.Value;
                //viewModel.Enrollments = viewModel.Courses
                //    .Where(x => x.CourseID == courseID.Value).Single().Enrollments;

                var selectedCourse = viewModel.Courses
                                    .Where(x => x.CourseID == courseID).Single();
                //After getting the selected Course entity, the new code explicitly loads that course's Enrollments navigation property:

                db.Entry(selectedCourse).Collection(x => x.Enrollments).Load();
                foreach (Enrollment enrollment in selectedCourse.Enrollments)
                {
                    db.Entry(enrollment).Reference(x => x.Student).Load();
                }
                viewModel.Enrollments = selectedCourse.Enrollments;
            }

            return View(viewModel);
        }

        //
        // GET: /Instructor/Details/5

        public ViewResult Details(int id)
        {
            Instructor instructor = db.Instructors.Find(id);
            return View(instructor);
        }

        //
        // GET: /Instructor/Create

        public ActionResult Create()
        {
            ViewBag.PersonID = new SelectList(db.OfficeAssignments, "PersonID", "Location");
            return View();
        } 

        //
        // POST: /Instructor/Create

        [HttpPost]
        public ActionResult Create(Instructor instructor)
        {
            if (ModelState.IsValid)
            {
                db.Instructors.Add(instructor);
                db.SaveChanges();
                return RedirectToAction("Index");  
            }

            ViewBag.PersonID = new SelectList(db.OfficeAssignments, "PersonID", "Location", instructor.PersonID);
            return View(instructor);
        }
        
        //
        // GET: /Instructor/Edit/5
 
        public ActionResult Edit(int id)
        {
            //Instructor instructor = db.Instructors.Find(id);
            //ViewBag.PersonID = new SelectList(db.OfficeAssignments, "PersonID", "Location", instructor.PersonID);
            Instructor instructor = db.Instructors
                    .Include(i => i.Courses)
                    .Where(i => i.PersonID == id)
                    .Single();
            PopulateAssignedCourseData(instructor);

            return View(instructor);
        }

        private void PopulateAssignedCourseData(Instructor instructor)
        {
            var allCourses = db.Courses;
            var instructorCourses = new HashSet<int>
            (
                instructor.Courses.Select(c=>c.CourseID) 
            );

            var viewModel = new List<AssignedCourseData>();
            foreach (var course in allCourses)
            {
                viewModel.Add(new AssignedCourseData
                {
                    CourseID = course.CourseID,
                    Title = course.Title,
                    Assigned = instructorCourses.Contains(course.CourseID)
                });

                
            }
            ViewBag.Courses = viewModel;
        }

        //
        // POST: /Instructor/Edit/5

        [HttpPost]
        public ActionResult Edit(int id, FormCollection formCollection, string[] selectedCourses)
        {
            var instructorToUpdate = db.Instructors
                    .Include(i => i.Courses)
                    .Where(i => i.PersonID == id)
                    .Single();

            //Updates the retrieved Instructor entity with values from the model binder, excluding the Courses navigation property:
            //(The second and third parameters specify no prefix on the property names and no list of properties to include.) If validation fails, TryUpdateModel returns false, and the code falls through to the return View statement at the end of the method.

            if (TryUpdateModel(instructorToUpdate,"",null, new string[]{"Courses"}) )
            {
                try
                {
                    //If the office location is blank, sets the Instructor.OfficeAssignment property to null so that the related row in the OfficeAssignment table will be deleted.

                    if(String.IsNullOrWhiteSpace(instructorToUpdate.OfficeAssignment.Location) ){
                        instructorToUpdate.OfficeAssignment = null;
                    }

                    updateInstructorCourses(selectedCourses, instructorToUpdate);

                    db.Entry(instructorToUpdate).State = EntityState.Modified;
                    db.SaveChanges();
                    return RedirectToAction("Index");
                }
                catch (DataException)
                {
                    //Log the error ( add a variable name after DataExpection
                    ModelState.AddModelError("",
                        "Unable to save changes. Try again and if the problem still occur, contact to system admin");

                    return View();
                }
            }
            
            return View(instructorToUpdate);
        }

        private void updateInstructorCourses(string[] selectedCourses, Instructor instructorToUpdate)
        {
            //If no check boxes were selected, the code in UpdateInstructorCourses initializes the Courses navigation property with an empty collection:

            if (selectedCourses == null)
            {
                instructorToUpdate.Courses = new List<Course>();
                return;
            }
            var selectedCourseHS = new HashSet<string>(selectedCourses);
            var instructorCourses = new HashSet<int>(instructorToUpdate.Courses.Select(c => c.CourseID));

            foreach (var course in db.Courses)
            {
                if (selectedCourseHS.Contains(course.CourseID.ToString()))
                {
                    instructorToUpdate.Courses.Add(course);
                }
                else
                {
                    if(instructorCourses.Contains(course.CourseID) ) 
                    {
                        instructorToUpdate.Courses.Remove(course);
                    }
                }
            }
            
        }

        //
        // GET: /Instructor/Delete/5
 
        public ActionResult Delete(int id)
        {
            Instructor instructor = db.Instructors.Find(id);
            return View(instructor);
        }

        //
        // POST: /Instructor/Delete/5

        [HttpPost, ActionName("Delete")]
        public ActionResult DeleteConfirmed(int id)
        {            
            Instructor instructor = db.Instructors.Find(id);
            db.Instructors.Remove(instructor);
            db.SaveChanges();
            return RedirectToAction("Index");
        }

        protected override void Dispose(bool disposing)
        {
            db.Dispose();
            base.Dispose(disposing);
        }
    }
}