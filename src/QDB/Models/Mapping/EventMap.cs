using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class EventMap : EntityTypeConfiguration<Event>
    {
        public EventMap()
        {
            // Primary Key
            this.HasKey(t => t.EventID);

            // Properties
            this.Property(t => t.MachineName)
                .IsRequired()
                .HasMaxLength(128);

            this.Property(t => t.KPName)
                .HasMaxLength(256);

            this.Property(t => t.EventMsg)
                .HasMaxLength(255);

            this.Property(t => t.ElementID)
                .HasMaxLength(255);

            // Table & Column Mappings
            this.ToTable("Event");
            this.Property(t => t.EventID).HasColumnName("EventID");
            this.Property(t => t.ParentEventID).HasColumnName("ParentEventID");
            this.Property(t => t.JobID).HasColumnName("JobID");
            this.Property(t => t.MachineObjID).HasColumnName("MachineObjID");
            this.Property(t => t.MachineName).HasColumnName("MachineName");
            this.Property(t => t.Status).HasColumnName("Status");
            this.Property(t => t.LastOccurTime).HasColumnName("LastOccurTime");
            this.Property(t => t.ObjID).HasColumnName("ObjID");
            this.Property(t => t.KPName).HasColumnName("KPName");
            this.Property(t => t.Severity).HasColumnName("Severity");
            this.Property(t => t.EventMsg).HasColumnName("EventMsg");
            this.Property(t => t.Occurrence).HasColumnName("Occurrence");
            this.Property(t => t.IconID).HasColumnName("IconID");
            this.Property(t => t.ModificationTime).HasColumnName("ModificationTime");
            this.Property(t => t.ChildComment).HasColumnName("ChildComment");
            this.Property(t => t.RootSrvObjID).HasColumnName("RootSrvObjID");
            this.Property(t => t.Value).HasColumnName("Value");
            this.Property(t => t.QDW_Flag).HasColumnName("QDW_Flag");
            this.Property(t => t.DepJobID).HasColumnName("DepJobID");
            this.Property(t => t.ElementID).HasColumnName("ElementID");
        }
    }
}
