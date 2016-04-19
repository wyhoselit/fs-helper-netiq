using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class tmp_WebParentJob2Map : EntityTypeConfiguration<tmp_WebParentJob2>
    {
        public tmp_WebParentJob2Map()
        {
            // Primary Key
            this.HasKey(t => new { t.ParentJobID, t.SPID });

            // Properties
            this.Property(t => t.ParentJobID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.SPID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            // Table & Column Mappings
            this.ToTable("tmp_WebParentJob2");
            this.Property(t => t.ParentJobID).HasColumnName("ParentJobID");
            this.Property(t => t.SPID).HasColumnName("SPID");
        }
    }
}
