using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class CC_FetchTraceMap : EntityTypeConfiguration<CC_FetchTrace>
    {
        public CC_FetchTraceMap()
        {
            // Primary Key
            this.HasKey(t => new { t.InsertTime, t.ModificationTime, t.Status });

            // Properties
            this.Property(t => t.ModificationTime)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.Name)
                .HasMaxLength(256);

            this.Property(t => t.Status)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            // Table & Column Mappings
            this.ToTable("CC_FetchTrace");
            this.Property(t => t.InsertTime).HasColumnName("InsertTime");
            this.Property(t => t.ModificationTime).HasColumnName("ModificationTime");
            this.Property(t => t.EventID).HasColumnName("EventID");
            this.Property(t => t.JobID).HasColumnName("JobID");
            this.Property(t => t.ObjID).HasColumnName("ObjID");
            this.Property(t => t.Name).HasColumnName("Name");
            this.Property(t => t.Status).HasColumnName("Status");
        }
    }
}
