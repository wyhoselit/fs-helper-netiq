using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class JobErrorCountMap : EntityTypeConfiguration<JobErrorCount>
    {
        public JobErrorCountMap()
        {
            // Primary Key
            this.HasKey(t => new { t.JobID, t.ErrorCount, t.HasBeenPolled });

            // Properties
            this.Property(t => t.JobID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.ErrorCount)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            // Table & Column Mappings
            this.ToTable("JobErrorCount");
            this.Property(t => t.JobID).HasColumnName("JobID");
            this.Property(t => t.ErrorCount).HasColumnName("ErrorCount");
            this.Property(t => t.HasBeenPolled).HasColumnName("HasBeenPolled");
        }
    }
}
