using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class PortalSeverityEventSummaryMap : EntityTypeConfiguration<PortalSeverityEventSummary>
    {
        public PortalSeverityEventSummaryMap()
        {
            // Primary Key
            this.HasKey(t => t.RootSrvObjID);

            // Properties
            this.Property(t => t.RootSrvObjID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            // Table & Column Mappings
            this.ToTable("PortalSeverityEventSummary");
            this.Property(t => t.RootSrvObjID).HasColumnName("RootSrvObjID");
            this.Property(t => t.SeverityLevel).HasColumnName("SeverityLevel");
            this.Property(t => t.SeverityCount).HasColumnName("SeverityCount");
        }
    }
}
