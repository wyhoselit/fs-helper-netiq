using System.Data.Entity;
using TSMC.Models;

namespace TSMC.Repository
{
    public class TSMCDBContext : DbContext
    {
        public DbSet<Department> Departments { get; set; }

        public DbSet<Employee> Employees { get; set; }

        public DbSet<Maillist> Maillists { get; set; }

        public DbSet<Maillog> Maillogs { get; set; }

        public DbSet<Role> Roles { get; set; }
        public DbSet<RoleMember> RoleMembers { get; set; }

        protected override void OnModelCreating(DbModelBuilder modelBuilder)
        {
            modelBuilder.Entity<Employee>()
                                    .ToTable("Employee");
            modelBuilder.Entity<Department>()
                                    .ToTable("Department");
            modelBuilder.Entity<Maillist>()
                                    .ToTable("Maillist");
            modelBuilder.Entity<Maillog>()
                                    .ToTable("Maillog");

            modelBuilder.Entity<Role>()
                                    .ToTable("Role");
            modelBuilder.Entity<RoleMember>()
                                    .ToTable("RoleMember");

        }
    }
}