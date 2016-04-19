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
                                     new Department{
                                        DEPTID = "00F01K03",
                                        DESCR = "Water, Mechanical & Electrical Engineering Section",
                                        TW_CHINESE_DESCR = "水機電工程課3",
                                        DESCRSHORT = "FACEP3",
                                        MANAGER_ID = "004163",
                                        TW_SITE_CODE = "00000100",
                                        DEPT_LEVEL = "SECT",
                                        REPORT_TO = "00F01K00",
                                        TW_COST_CENTRE_CD = "F12P45",
                                    },
                                };

            //departments.ForEach(x => context.Departments.Add(x));
            //context.SaveChanges();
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
                                         EMPLID = "E0526690",
                                         NAME = "李仙元90K02",
                                         TW_ENGLISH_NAME = "Shainyuan",
                                         TW_EMAIL_ADDRESS = "Y_SHAIN@tsmc.com",
                                         DEPTID = "00F01K02",
                                         TW_SHIFT_CODE = "72DN",
                                         TW_USERNAME = "Y_SHAIN",
                                         PHONE = "763-4980",
                                         TW_EE_CATEGORY = "IDL",
                                         TW_SITE_CODE = "021319",
                                         TW_WORKSTATION_CD = "021319"
                                    },
                                     new Employee{
                                         EMPLID = "E0526691",
                                         NAME = "李仙元91K02",
                                         TW_ENGLISH_NAME = "Shainyuan",
                                         TW_EMAIL_ADDRESS = "Y_SHAIN@tsmc.com",
                                         DEPTID = "00F01K02",
                                         TW_SHIFT_CODE = "72DN",
                                         TW_USERNAME = "Y_SHAIN_91",
                                         PHONE = "763-4980",
                                         TW_EE_CATEGORY = "IDL",
                                         TW_SITE_CODE = "021319",
                                         TW_WORKSTATION_CD = "021319"
                                    },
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
                                    },
                                    new Employee{
                                         EMPLID = "E0526693",
                                         NAME = "slowhand_huangK02",
                                         TW_ENGLISH_NAME = "Slowhand Huang",
                                         TW_EMAIL_ADDRESS = "slowhand_huang@foreshow.com.tw",
                                         DEPTID = "00F01K02",
                                         TW_SHIFT_CODE = "72DN",
                                         TW_USERNAME = "slowhand_huang",
                                         PHONE = "763-4980",
                                         TW_EE_CATEGORY = "IDL",
                                         TW_SITE_CODE = "021319",
                                         TW_WORKSTATION_CD = "021319"
                                    },
                                    new Employee{
                                         EMPLID = "E0526694",
                                         NAME = "Demo_94_K03",
                                         TW_ENGLISH_NAME = "Shainyuan",
                                         TW_EMAIL_ADDRESS = "Y_SHAIN@tsmc.com",
                                         DEPTID = "00F01K03",
                                         TW_SHIFT_CODE = "72DN",
                                         TW_USERNAME = "demo_94_k03",
                                         PHONE = "763-4980",
                                         TW_EE_CATEGORY = "IDL",
                                         TW_SITE_CODE = "021319",
                                         TW_WORKSTATION_CD = "021319"
                                    },
                                };

            //employees.ForEach(x => context.Employees.Add(x));
            //context.SaveChanges();
            foreach (var emp in employees)
            {
                if (!context.Employees.Any(e => e.EMPLID == emp.EMPLID))
                {
                    context.Employees.Add(emp);
                    context.SaveChanges();
                }
            }

            //var roles = new List<Role>
            //{
            //        new Role{
            //            RoleName = "admin",
            //            RoleDescription = "系統管理者"},
            //            new Role{
            //                RoleName = "MaillistManager",
            //                RoleDescription = "訂閱管理者"
            //                    },

            //};
            //foreach (var role in roles)
            //{
            //    if (!context.Roles.Any(r=> r.RoleName == role.RoleName))
            //    {
            //        context.Roles.Add(role);
            //        context.SaveChanges();
            //    }
            //}
        }
    }
}