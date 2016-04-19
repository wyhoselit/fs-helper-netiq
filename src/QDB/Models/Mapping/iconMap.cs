using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class iconMap : EntityTypeConfiguration<icon>
    {
        public iconMap()
        {
            // Primary Key
            this.HasKey(t => t.iconid);

            // Properties
            this.Property(t => t.name)
                .IsRequired()
                .HasMaxLength(128);

            this.Property(t => t.description)
                .HasMaxLength(255);

            // Table & Column Mappings
            this.ToTable("icon");
            this.Property(t => t.iconid).HasColumnName("iconid");
            this.Property(t => t.name).HasColumnName("name");
            this.Property(t => t.description).HasColumnName("description");
            this.Property(t => t.image).HasColumnName("image");
            this.Property(t => t.format).HasColumnName("format");
            this.Property(t => t.platform).HasColumnName("platform");
        }
    }
}
