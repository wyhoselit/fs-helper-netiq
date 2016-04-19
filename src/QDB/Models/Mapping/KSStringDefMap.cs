using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class KSStringDefMap : EntityTypeConfiguration<KSStringDef>
    {
        public KSStringDefMap()
        {
            // Primary Key
            this.HasKey(t => new { t.KSID, t.LocaleID });

            // Properties
            this.Property(t => t.KSID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.LocaleID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            // Table & Column Mappings
            this.ToTable("KSStringDef");
            this.Property(t => t.KSID).HasColumnName("KSID");
            this.Property(t => t.LocaleID).HasColumnName("LocaleID");
            this.Property(t => t.KSStringDefXMLPt).HasColumnName("KSStringDefXMLPt");

            // Relationships
            this.HasRequired(t => t.K)
                .WithMany(t => t.KSStringDefs)
                .HasForeignKey(d => d.KSID);

        }
    }
}
