using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class vDataMap : EntityTypeConfiguration<vData>
    {
        public vDataMap()
        {
            // Primary Key
            this.HasKey(t => new { t.DataID, t.Value, t.Time });

            // Properties
            this.Property(t => t.DataID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.Time)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.AgentYear)
                .IsFixedLength()
                .HasMaxLength(4);

            // Table & Column Mappings
            this.ToTable("vData");
            this.Property(t => t.DataID).HasColumnName("DataID");
            this.Property(t => t.Value).HasColumnName("Value");
            this.Property(t => t.BiasedTime).HasColumnName("BiasedTime");
            this.Property(t => t.Time).HasColumnName("Time");
            this.Property(t => t.Detail).HasColumnName("Detail");
            this.Property(t => t.AgentTime).HasColumnName("AgentTime");
            this.Property(t => t.AgentHour).HasColumnName("AgentHour");
            this.Property(t => t.AgentDate).HasColumnName("AgentDate");
            this.Property(t => t.AgentMonth).HasColumnName("AgentMonth");
            this.Property(t => t.AgentYear).HasColumnName("AgentYear");
        }
    }
}
