using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class ArchiveDataMap : EntityTypeConfiguration<ArchiveData>
    {
        public ArchiveDataMap()
        {
            // Primary Key
            this.HasKey(t => new { t.DataID, t.Value, t.Time });

            // Properties
            this.Property(t => t.DataID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.Time)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.Detailshort)
                .HasMaxLength(255);

            // Table & Column Mappings
            this.ToTable("ArchiveData");
            this.Property(t => t.DataID).HasColumnName("DataID");
            this.Property(t => t.Value).HasColumnName("Value");
            this.Property(t => t.Time).HasColumnName("Time");
            this.Property(t => t.Detailshort).HasColumnName("Detailshort");
            this.Property(t => t.Detaillong).HasColumnName("Detaillong");
            this.Property(t => t.BiasedTime).HasColumnName("BiasedTime");
            this.Property(t => t.QDW_Flag).HasColumnName("QDW_Flag");
        }
    }
}
