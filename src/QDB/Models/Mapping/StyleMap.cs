using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class StyleMap : EntityTypeConfiguration<Style>
    {
        public StyleMap()
        {
            // Primary Key
            this.HasKey(t => new { t.StyleID, t.Name, t.LocaleID, t.uuid, t.XMLPt });

            // Properties
            this.Property(t => t.StyleID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.Identity);

            this.Property(t => t.Name)
                .IsRequired()
                .HasMaxLength(255);

            this.Property(t => t.LocaleID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.uuid)
                .IsRequired()
                .HasMaxLength(255);

            this.Property(t => t.XMLPt)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            // Table & Column Mappings
            this.ToTable("Style");
            this.Property(t => t.StyleID).HasColumnName("StyleID");
            this.Property(t => t.Name).HasColumnName("Name");
            this.Property(t => t.LocaleID).HasColumnName("LocaleID");
            this.Property(t => t.uuid).HasColumnName("uuid");
            this.Property(t => t.XMLPt).HasColumnName("XMLPt");
        }
    }
}
