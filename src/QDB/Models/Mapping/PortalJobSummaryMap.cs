using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class PortalJobSummaryMap : EntityTypeConfiguration<PortalJobSummary>
    {
        public PortalJobSummaryMap()
        {
            // Primary Key
            this.HasKey(t => new { t.RootSrvObjID, t.MachineObjID, t.TotJob, t.TotRunning, t.TotPending, t.TotStopped, t.TotError });

            // Properties
            this.Property(t => t.RootSrvObjID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.MachineObjID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.TotJob)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.TotRunning)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.TotPending)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.TotStopped)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.TotError)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            // Table & Column Mappings
            this.ToTable("PortalJobSummary");
            this.Property(t => t.RootSrvObjID).HasColumnName("RootSrvObjID");
            this.Property(t => t.MachineObjID).HasColumnName("MachineObjID");
            this.Property(t => t.TotJob).HasColumnName("TotJob");
            this.Property(t => t.TotRunning).HasColumnName("TotRunning");
            this.Property(t => t.TotPending).HasColumnName("TotPending");
            this.Property(t => t.TotStopped).HasColumnName("TotStopped");
            this.Property(t => t.TotError).HasColumnName("TotError");
            this.Property(t => t.ModificationTime).HasColumnName("ModificationTime");
        }
    }
}
