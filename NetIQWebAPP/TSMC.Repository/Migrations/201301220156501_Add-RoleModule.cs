namespace TSMC.Repository.Migrations
{
    using System.Data.Entity.Migrations;
    
    public partial class AddRoleModule : DbMigration
    {
        public override void Up()
        {
            CreateTable(
                "Role",
                c => new
                    {
                        RoleId = c.Int(nullable: false, identity: true),
                        RoleName = c.String(nullable: false, maxLength: 50),
                        RoleDescription = c.String(maxLength: 200),
                        rootid = c.Int(nullable: false),
                        active = c.Boolean(nullable: false),
                    })
                .PrimaryKey(t => t.RoleId);
            
            CreateTable(
                "RoleMember",
                c => new
                    {
                        ID = c.Int(nullable: false, identity: true),
                        RoleId = c.Int(nullable: false),
                        EMPLID = c.String(maxLength: 33),
                        DEPTID = c.String(maxLength: 30),
                        IsManager = c.Boolean(nullable: false),
                        active = c.Boolean(nullable: false),
                    })
                .PrimaryKey(t => t.ID);
            
        }
        
        public override void Down()
        {
            DropTable("RoleMember");
            DropTable("Role");
        }
    }
}
