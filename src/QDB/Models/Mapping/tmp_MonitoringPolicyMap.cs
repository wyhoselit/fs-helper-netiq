using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class tmp_MonitoringPolicyMap : EntityTypeConfiguration<tmp_MonitoringPolicy>
    {
        public tmp_MonitoringPolicyMap()
        {
            // Primary Key
            this.HasKey(t => new { t.objid, t.viewid });

            // Properties
            this.Property(t => t.objid)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.viewid)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            // Table & Column Mappings
            this.ToTable("tmp_MonitoringPolicy");
            this.Property(t => t.objid).HasColumnName("objid");
            this.Property(t => t.viewid).HasColumnName("viewid");
            this.Property(t => t.retry).HasColumnName("retry");
        }
    }
}
