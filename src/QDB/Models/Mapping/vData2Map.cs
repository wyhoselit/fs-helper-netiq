using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class vData2Map : EntityTypeConfiguration<vData2>
    {
        public vData2Map()
        {
            // Primary Key
            this.HasKey(t => new { t.DataID, t.Value });

            // Properties
            this.Property(t => t.DataID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.DayOfWeek)
                .HasMaxLength(9);

            // Table & Column Mappings
            this.ToTable("vData2");
            this.Property(t => t.DataID).HasColumnName("DataID");
            this.Property(t => t.Value).HasColumnName("Value");
            this.Property(t => t.AgentTime).HasColumnName("AgentTime");
            this.Property(t => t.DayOfWeek).HasColumnName("DayOfWeek");
            this.Property(t => t.Hour).HasColumnName("Hour");
            this.Property(t => t.Week).HasColumnName("Week");
            this.Property(t => t.DayOfYear).HasColumnName("DayOfYear");
            this.Property(t => t.Year).HasColumnName("Year");
        }
    }
}
