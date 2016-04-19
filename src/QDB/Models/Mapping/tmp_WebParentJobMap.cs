using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class tmp_WebParentJobMap : EntityTypeConfiguration<tmp_WebParentJob>
    {
        public tmp_WebParentJobMap()
        {
            // Primary Key
            this.HasKey(t => new { t.ParentJobID, t.SPID });

            // Properties
            this.Property(t => t.ParentJobID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.SPID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            // Table & Column Mappings
            this.ToTable("tmp_WebParentJob");
            this.Property(t => t.ParentJobID).HasColumnName("ParentJobID");
            this.Property(t => t.SPID).HasColumnName("SPID");
        }
    }
}
