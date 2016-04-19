using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class SRoleViewMap : EntityTypeConfiguration<SRoleView>
    {
        public SRoleViewMap()
        {
            // Primary Key
            this.HasKey(t => new { t.RoleID, t.ViewID, t.ViewCategory });

            // Properties
            this.Property(t => t.RoleID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.ViewID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.ViewCategory)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            // Table & Column Mappings
            this.ToTable("SRoleView");
            this.Property(t => t.RoleID).HasColumnName("RoleID");
            this.Property(t => t.ViewID).HasColumnName("ViewID");
            this.Property(t => t.ViewCategory).HasColumnName("ViewCategory");

            // Relationships
            this.HasRequired(t => t.SRole)
                .WithMany(t => t.SRoleViews)
                .HasForeignKey(d => d.RoleID);
            this.HasRequired(t => t.View)
                .WithMany(t => t.SRoleViews)
                .HasForeignKey(d => d.ViewID);

        }
    }
}
