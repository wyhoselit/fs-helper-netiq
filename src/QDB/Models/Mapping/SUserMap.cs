using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class SUserMap : EntityTypeConfiguration<SUser>
    {
        public SUserMap()
        {
            // Primary Key
            this.HasKey(t => new { t.UserName, t.LoginName });

            // Properties
            this.Property(t => t.UserName)
                .IsRequired()
                .HasMaxLength(128);

            this.Property(t => t.LoginName)
                .IsRequired()
                .HasMaxLength(128);

            // Table & Column Mappings
            this.ToTable("SUser");
            this.Property(t => t.UserName).HasColumnName("UserName");
            this.Property(t => t.LoginName).HasColumnName("LoginName");
            this.Property(t => t.RoleID).HasColumnName("RoleID");
            this.Property(t => t.Status).HasColumnName("Status");
            this.Property(t => t.SQLMode).HasColumnName("SQLMode");

            // Relationships
            this.HasRequired(t => t.SRole)
                .WithMany(t => t.SUsers)
                .HasForeignKey(d => d.RoleID);

        }
    }
}
