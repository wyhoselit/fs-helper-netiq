using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class ComponentMap : EntityTypeConfiguration<Component>
    {
        public ComponentMap()
        {
            // Primary Key
            this.HasKey(t => t.ComponentID);

            // Properties
            this.Property(t => t.Name)
                .IsRequired()
                .HasMaxLength(128);

            // Table & Column Mappings
            this.ToTable("Component");
            this.Property(t => t.ComponentID).HasColumnName("ComponentID");
            this.Property(t => t.Name).HasColumnName("Name");
        }
    }
}
