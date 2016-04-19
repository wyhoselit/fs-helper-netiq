using System.Collections.Generic;
using System.Data.Entity.Migrations;
using System.Linq;
using TSMC.Models;

namespace TSMC.Repository.Migrations
{
    internal sealed class Configuration : DbMigrationsConfiguration<TSMC.Repository.TSMCDBContext>
    {
        public Configuration()
        {
            AutomaticMigrationsEnabled = true;
            AutomaticMigrationDataLossAllowed = true;
        }

        protected override void Seed(TSMC.Repository.TSMCDBContext context)
        {
            //  This method will be called after migrating to the latest version.

            var departments = new List<Department>
                                {
                                    new Department{
                                        DEPTID = "00F01K02",
                                        DESCR = "Water, Mechanical & Electrical Engineering Section",
                                        TW_CHINESE_DESCR = "水機電工程課",
                                        DESCRSHORT = "FACEP",
                                        MANAGER_ID = "004163",
                                        TW_SITE_CODE = "00000100",
                                        DEPT_LEVEL = "SECT",
                                        REPORT_TO = "00F01K00",
                                        TW_COST_CENTRE_CD = "F12P45",
                                    },
                                };

            foreach (var dep in departments)
            {
                if (!context.Departments.Any(d => d.DEPTID == dep.DEPTID))
                {
                    context.Departments.Add(dep);
                    context.SaveChanges();
                }
            }

            var employees = new List<Employee>
                                {
                                    new Employee{
                                         EMPLID = "E0526692",
                                         NAME = "李仙元92K02",
                                         TW_ENGLISH_NAME = "Shainyuan",
                                         TW_EMAIL_ADDRESS = "Y_SHAIN@tsmc.com",
                                         DEPTID = "00F01K02",
                                         TW_SHIFT_CODE = "72DN",
                                         TW_USERNAME = "Y_SHAIN_92",
                                         PHONE = "763-4980",
                                         TW_EE_CATEGORY = "IDL",
                                         TW_SITE_CODE = "021319",
                                         TW_WORKSTATION_CD = "021319"
                                    }
                                };

            foreach (var emp in employees)
            {
                if (!context.Employees.Any(e => e.EMPLID == emp.EMPLID))
                {
                    context.Employees.Add(emp);
                    context.SaveChanges();
                }
            }
        }
    }
}