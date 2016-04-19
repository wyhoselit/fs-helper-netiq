using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class SUserRoleMap : EntityTypeConfiguration<SUserRole>
    {
        public SUserRoleMap()
        {
            // Primary Key
            this.HasKey(t => new { t.UserName, t.RoleID });

            // Properties
            this.Property(t => t.UserName)
                .IsRequired()
                .HasMaxLength(128);

            this.Property(t => t.RoleID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            // Table & Column Mappings
            this.ToTable("SUserRole");
            this.Property(t => t.UserName).HasColumnName("UserName");
            this.Property(t => t.RoleID).HasColumnName("RoleID");

            // Relationships
            this.HasRequired(t => t.SRole)
                .WithMany(t => t.SUserRoles)
                .HasForeignKey(d => d.RoleID);

        }
    }
}
