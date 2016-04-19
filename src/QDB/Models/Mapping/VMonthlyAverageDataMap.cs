using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class VMonthlyAverageDataMap : EntityTypeConfiguration<VMonthlyAverageData>
    {
        public VMonthlyAverageDataMap()
        {
            // Primary Key
            this.HasKey(t => t.DataID);

            // Properties
            this.Property(t => t.DataID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            // Table & Column Mappings
            this.ToTable("VMonthlyAverageData");
            this.Property(t => t.DataID).HasColumnName("DataID");
            this.Property(t => t.AvgValue).HasColumnName("AvgValue");
            this.Property(t => t.Time).HasColumnName("Time");
        }
    }
}
