namespace TSMC.Repository.Migrations
{
    using System.Data.Entity.Migrations;

    public partial class Initial : DbMigration
    {
        public override void Up()
        {
            CreateTable(
                "Department",
                c => new
                    {
                        DEPTID = c.String(nullable: false, maxLength: 30),
                        DESCR = c.String(maxLength: 180),
                        TW_CHINESE_DESCR = c.String(maxLength: 180),
                        DESCRSHORT = c.String(maxLength: 30),
                        MANAGER_ID = c.String(maxLength: 33),
                        TW_SITE_CODE = c.String(maxLength: 12),
                        DEPT_LEVEL = c.String(maxLength: 30),
                        REPORT_TO = c.String(maxLength: 60),
                        TW_COST_CENTRE_CD = c.String(maxLength: 30),
                        LOCATION = c.String(maxLength: 30),
                    })
                .PrimaryKey(t => t.DEPTID);

            CreateTable(
                "Employee",
                c => new
                    {
                        EMPLID = c.String(nullable: false, maxLength: 33),
                        NAME = c.String(maxLength: 150),
                        TW_ENGLISH_NAME = c.String(maxLength: 150),
                        TW_EMAIL_ADDRESS = c.String(maxLength: 150),
                        DEPTID = c.String(maxLength: 30),
                        TW_SHIFT_CODE = c.String(maxLength: 12),
                        TW_USERNAME = c.String(maxLength: 30),
                        PHONE = c.String(maxLength: 72),
                        HIRE_DT = c.DateTime(),
                        TW_EE_CATEGORY = c.String(maxLength: 9),
                        SEX = c.String(maxLength: 3),
                        TW_SITE_CODE = c.String(maxLength: 12),
                        TW_WORKSTATION_CD = c.String(maxLength: 12),
                        SUPERVISOR_ID = c.String(maxLength: 33),
                        MANAGER_ID = c.String(maxLength: 33),
                        DEPTNAME = c.String(maxLength: 90),
                        DEPTNAME_ABBRV = c.String(maxLength: 30),
                        MANAGER_LEVEL = c.String(maxLength: 6),
                        TW_ORG_TITLE = c.String(maxLength: 1),
                    })
                .PrimaryKey(t => t.EMPLID);

            CreateTable(
                "Maillist",
                c => new
                    {
                        ID = c.Int(nullable: false, identity: true),
                        EMPLID = c.String(maxLength: 33),
                        DEPTID = c.String(maxLength: 30),
                        LastMail = c.DateTime(),
                        active = c.Boolean(nullable: false),
                        DailyReport = c.Boolean(nullable: false),
                        WeeklyReport = c.Boolean(nullable: false),
                        MonthlyReport = c.Boolean(nullable: false),
                        IsManager = c.Boolean(nullable: false),
                    })
                .PrimaryKey(t => t.ID);

            CreateTable(
                "Maillog",
                c => new
                    {
                        ID = c.Int(nullable: false, identity: true),
                        MailTos = c.String(nullable: false),
                        Subject = c.String(),
                        Body = c.String(),
                        Message = c.String(),
                        MailTime = c.DateTime(nullable: false),
                        ExceptionMessage = c.String(),
                        ExceptionStackTrace = c.String(),
                        ExceptionInnerMessage = c.String(),
                        ExceptionInnerStackTrace = c.String(),
                    })
                .PrimaryKey(t => t.ID);
        }

        public override void Down()
        {
            DropTable("Maillog");
            DropTable("Maillist");
            DropTable("Employee");
            DropTable("Department");
        }
    }
}