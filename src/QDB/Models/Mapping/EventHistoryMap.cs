using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class EventHistoryMap : EntityTypeConfiguration<EventHistory>
    {
        public EventHistoryMap()
        {
            // Primary Key
            this.HasKey(t => t.EHID);

            // Properties
            this.Property(t => t.UserID)
                .HasMaxLength(85);

            this.Property(t => t.Operation)
                .HasMaxLength(40);

            this.Property(t => t.MachineName)
                .HasMaxLength(128);

            this.Property(t => t.ReservedVarchar)
                .HasMaxLength(255);

            // Table & Column Mappings
            this.ToTable("EventHistory");
            this.Property(t => t.EHID).HasColumnName("EHID");
            this.Property(t => t.EventID).HasColumnName("EventID");
            this.Property(t => t.UserID).HasColumnName("UserID");
            this.Property(t => t.LogTime).HasColumnName("LogTime");
            this.Property(t => t.Operation).HasColumnName("Operation");
            this.Property(t => t.Status).HasColumnName("Status");
            this.Property(t => t.ModificationTime).HasColumnName("ModificationTime");
            this.Property(t => t.MachineName).HasColumnName("MachineName");
            this.Property(t => t.ReservedInteger1).HasColumnName("ReservedInteger1");
            this.Property(t => t.ReservedVarchar).HasColumnName("ReservedVarchar");
        }
    }
}
