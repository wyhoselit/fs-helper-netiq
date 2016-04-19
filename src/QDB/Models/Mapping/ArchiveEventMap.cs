using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class ArchiveEventMap : EntityTypeConfiguration<ArchiveEvent>
    {
        public ArchiveEventMap()
        {
            // Primary Key
            this.HasKey(t => new { t.EventID, t.MachineObjID, t.MachineName, t.Status, t.LastOccurTime, t.Severity, t.Occurrence, t.ModificationTime, t.InsertTime, t.RootSrvObjID });

            // Properties
            this.Property(t => t.EventID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.MachineObjID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.MachineName)
                .IsRequired()
                .HasMaxLength(128);

            this.Property(t => t.Status)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.LastOccurTime)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.KSName)
                .HasMaxLength(256);

            this.Property(t => t.Severity)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.EventMsg)
                .HasMaxLength(255);

            this.Property(t => t.Occurrence)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.ModificationTime)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.InsertTime)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.RootSrvObjID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            // Table & Column Mappings
            this.ToTable("ArchiveEvent");
            this.Property(t => t.EventID).HasColumnName("EventID");
            this.Property(t => t.ParentEventID).HasColumnName("ParentEventID");
            this.Property(t => t.JobID).HasColumnName("JobID");
            this.Property(t => t.MachineObjID).HasColumnName("MachineObjID");
            this.Property(t => t.MachineName).HasColumnName("MachineName");
            this.Property(t => t.Status).HasColumnName("Status");
            this.Property(t => t.LastOccurTime).HasColumnName("LastOccurTime");
            this.Property(t => t.ObjID).HasColumnName("ObjID");
            this.Property(t => t.KSName).HasColumnName("KSName");
            this.Property(t => t.Severity).HasColumnName("Severity");
            this.Property(t => t.EventMsg).HasColumnName("EventMsg");
            this.Property(t => t.Occurrence).HasColumnName("Occurrence");
            this.Property(t => t.IconID).HasColumnName("IconID");
            this.Property(t => t.ModificationTime).HasColumnName("ModificationTime");
            this.Property(t => t.ChildComment).HasColumnName("ChildComment");
            this.Property(t => t.InsertTime).HasColumnName("InsertTime");
            this.Property(t => t.RootSrvObjID).HasColumnName("RootSrvObjID");
            this.Property(t => t.Value).HasColumnName("Value");
            this.Property(t => t.QDW_Flag).HasColumnName("QDW_Flag");
        }
    }
}
