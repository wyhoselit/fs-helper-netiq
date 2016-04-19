using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class SRoleRightMap : EntityTypeConfiguration<SRoleRight>
    {
        public SRoleRightMap()
        {
            // Primary Key
            this.HasKey(t => new { t.RoleID, t.RightID, t.ViewID });

            // Properties
            this.Property(t => t.RoleID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.RightID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.ViewID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            // Table & Column Mappings
            this.ToTable("SRoleRight");
            this.Property(t => t.RoleID).HasColumnName("RoleID");
            this.Property(t => t.RightID).HasColumnName("RightID");
            this.Property(t => t.ViewID).HasColumnName("ViewID");
            this.Property(t => t.Value).HasColumnName("Value");
            this.Property(t => t.GroupID).HasColumnName("GroupID");

            // Relationships
            this.HasRequired(t => t.SRole)
                .WithMany(t => t.SRoleRights)
                .HasForeignKey(d => d.RoleID);

        }
    }
}
