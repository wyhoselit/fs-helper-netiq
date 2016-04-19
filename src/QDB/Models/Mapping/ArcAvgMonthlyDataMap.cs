using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class ArcAvgMonthlyDataMap : EntityTypeConfiguration<ArcAvgMonthlyData>
    {
        public ArcAvgMonthlyDataMap()
        {
            // Primary Key
            this.HasKey(t => new { t.DataID, t.AvgValue, t.MinValue, t.MaxValue, t.SumValue, t.CountValue, t.Time, t.SQLTime, t.ModificationTime });

            // Properties
            this.Property(t => t.DataID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.CountValue)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.Time)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.ModificationTime)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            // Table & Column Mappings
            this.ToTable("ArcAvgMonthlyData");
            this.Property(t => t.DataID).HasColumnName("DataID");
            this.Property(t => t.AvgValue).HasColumnName("AvgValue");
            this.Property(t => t.MinValue).HasColumnName("MinValue");
            this.Property(t => t.MaxValue).HasColumnName("MaxValue");
            this.Property(t => t.SumValue).HasColumnName("SumValue");
            this.Property(t => t.CountValue).HasColumnName("CountValue");
            this.Property(t => t.Time).HasColumnName("Time");
            this.Property(t => t.SQLTime).HasColumnName("SQLTime");
            this.Property(t => t.BiasedTime).HasColumnName("BiasedTime");
            this.Property(t => t.ModificationTime).HasColumnName("ModificationTime");
        }
    }
}
