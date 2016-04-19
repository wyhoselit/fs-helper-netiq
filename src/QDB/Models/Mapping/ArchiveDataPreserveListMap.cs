using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class ArchiveDataPreserveListMap : EntityTypeConfiguration<ArchiveDataPreserveList>
    {
        public ArchiveDataPreserveListMap()
        {
            // Primary Key
            this.HasKey(t => new { t.DataID, t.HiddenLegend });

            // Properties
            this.Property(t => t.DataID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.HiddenLegend)
                .IsRequired()
                .HasMaxLength(128);

            // Table & Column Mappings
            this.ToTable("ArchiveDataPreserveList");
            this.Property(t => t.DataID).HasColumnName("DataID");
            this.Property(t => t.HiddenLegend).HasColumnName("HiddenLegend");
            this.Property(t => t.Preserve).HasColumnName("Preserve");
        }
    }
}
