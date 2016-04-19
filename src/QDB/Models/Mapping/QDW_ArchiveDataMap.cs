using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class QDW_ArchiveDataMap : EntityTypeConfiguration<QDW_ArchiveData>
    {
        public QDW_ArchiveDataMap()
        {
            // Primary Key
            this.HasKey(t => new { t.DataID, t.Time });

            // Properties
            this.Property(t => t.DataID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.Time)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            // Table & Column Mappings
            this.ToTable("QDW_ArchiveData");
            this.Property(t => t.DataID).HasColumnName("DataID");
            this.Property(t => t.Time).HasColumnName("Time");
        }
    }
}
