using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class SRoleKMap : EntityTypeConfiguration<SRoleK>
    {
        public SRoleKMap()
        {
            // Primary Key
            this.HasKey(t => t.KSCategory);

            // Properties
            this.Property(t => t.KSCategory)
                .IsRequired()
                .HasMaxLength(256);

            // Table & Column Mappings
            this.ToTable("SRoleKS");
            this.Property(t => t.RoleID).HasColumnName("RoleID");
            this.Property(t => t.KSCategory).HasColumnName("KSCategory");

            // Relationships
            this.HasOptional(t => t.SRole)
                .WithMany(t => t.SRoleKS)
                .HasForeignKey(d => d.RoleID);

        }
    }
}
