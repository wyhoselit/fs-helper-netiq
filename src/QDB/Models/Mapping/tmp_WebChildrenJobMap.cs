using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class tmp_WebChildrenJobMap : EntityTypeConfiguration<tmp_WebChildrenJob>
    {
        public tmp_WebChildrenJobMap()
        {
            // Primary Key
            this.HasKey(t => new { t.JobID, t.SPID });

            // Properties
            this.Property(t => t.JobID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.SPID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            // Table & Column Mappings
            this.ToTable("tmp_WebChildrenJob");
            this.Property(t => t.JobID).HasColumnName("JobID");
            this.Property(t => t.SPID).HasColumnName("SPID");
        }
    }
}
