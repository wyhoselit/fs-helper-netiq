using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class EventDetailActionMap : EntityTypeConfiguration<EventDetailAction>
    {
        public EventDetailActionMap()
        {
            // Primary Key
            this.HasKey(t => new { t.EventID, t.ActionIdx });

            // Properties
            this.Property(t => t.EventID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.ActionIdx)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.AKPName)
                .HasMaxLength(256);

            this.Property(t => t.ActionMsg)
                .HasMaxLength(255);

            // Table & Column Mappings
            this.ToTable("EventDetailAction");
            this.Property(t => t.EventID).HasColumnName("EventID");
            this.Property(t => t.ActionIdx).HasColumnName("ActionIdx");
            this.Property(t => t.AKPName).HasColumnName("AKPName");
            this.Property(t => t.ActionMsg).HasColumnName("ActionMsg");
            this.Property(t => t.Status).HasColumnName("Status");
            this.Property(t => t.ActionStartTime).HasColumnName("ActionStartTime");
            this.Property(t => t.ActionEndTime).HasColumnName("ActionEndTime");

            // Relationships
            this.HasRequired(t => t.EventDetail)
                .WithMany(t => t.EventDetailActions)
                .HasForeignKey(d => d.EventID);

        }
    }
}
