using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class EventTransitionMap : EntityTypeConfiguration<EventTransition>
    {
        public EventTransitionMap()
        {
            // Primary Key
            this.HasKey(t => t.EventID);

            // Properties
            this.Property(t => t.EventID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.EventMsg)
                .HasMaxLength(255);

            // Table & Column Mappings
            this.ToTable("EventTransition");
            this.Property(t => t.EventID).HasColumnName("EventID");
            this.Property(t => t.JobID).HasColumnName("JobID");
            this.Property(t => t.EventMsg).HasColumnName("EventMsg");

            // Relationships
            this.HasRequired(t => t.Event)
                .WithOptional(t => t.EventTransition);
            this.HasOptional(t => t.Job)
                .WithMany(t => t.EventTransitions)
                .HasForeignKey(d => d.JobID);

        }
    }
}
