using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class tmp_WebParentEvent2Map : EntityTypeConfiguration<tmp_WebParentEvent2>
    {
        public tmp_WebParentEvent2Map()
        {
            // Primary Key
            this.HasKey(t => new { t.ParentEventID, t.SPID });

            // Properties
            this.Property(t => t.ParentEventID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.SPID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            // Table & Column Mappings
            this.ToTable("tmp_WebParentEvent2");
            this.Property(t => t.ParentEventID).HasColumnName("ParentEventID");
            this.Property(t => t.SPID).HasColumnName("SPID");
        }
    }
}
