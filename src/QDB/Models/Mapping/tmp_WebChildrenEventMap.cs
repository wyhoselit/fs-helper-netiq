using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class tmp_WebChildrenEventMap : EntityTypeConfiguration<tmp_WebChildrenEvent>
    {
        public tmp_WebChildrenEventMap()
        {
            // Primary Key
            this.HasKey(t => new { t.EventID, t.SPID });

            // Properties
            this.Property(t => t.EventID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.SPID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            // Table & Column Mappings
            this.ToTable("tmp_WebChildrenEvent");
            this.Property(t => t.EventID).HasColumnName("EventID");
            this.Property(t => t.SPID).HasColumnName("SPID");
        }
    }
}
