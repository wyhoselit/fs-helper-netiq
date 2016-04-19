using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class PortalMasterEventSummaryMap : EntityTypeConfiguration<PortalMasterEventSummary>
    {
        public PortalMasterEventSummaryMap()
        {
            // Primary Key
            this.HasKey(t => t.RootSrvObjID);

            // Properties
            this.Property(t => t.RootSrvObjID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            // Table & Column Mappings
            this.ToTable("PortalMasterEventSummary");
            this.Property(t => t.RootSrvObjID).HasColumnName("RootSrvObjID");
            this.Property(t => t.MachineObjID).HasColumnName("MachineObjID");
            this.Property(t => t.TotOpenEvent).HasColumnName("TotOpenEvent");
            this.Property(t => t.TotAckedEvent).HasColumnName("TotAckedEvent");
            this.Property(t => t.TotClosedEvent).HasColumnName("TotClosedEvent");
            this.Property(t => t.TotTot).HasColumnName("TotTot");
        }
    }
}
