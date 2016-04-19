using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class ArchiveDataPreserveLegendMap : EntityTypeConfiguration<ArchiveDataPreserveLegend>
    {
        public ArchiveDataPreserveLegendMap()
        {
            // Primary Key
            this.HasKey(t => new { t.HiddenLegend, t.Active });

            // Properties
            this.Property(t => t.HiddenLegend)
                .IsRequired()
                .HasMaxLength(128);

            // Table & Column Mappings
            this.ToTable("ArchiveDataPreserveLegend");
            this.Property(t => t.HiddenLegend).HasColumnName("HiddenLegend");
            this.Property(t => t.Active).HasColumnName("Active");
        }
    }
}
