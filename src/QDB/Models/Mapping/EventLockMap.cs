using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class EventLockMap : EntityTypeConfiguration<EventLock>
    {
        public EventLockMap()
        {
            // Primary Key
            this.HasKey(t => t.a);

            // Properties
            this.Property(t => t.a)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            // Table & Column Mappings
            this.ToTable("EventLock");
            this.Property(t => t.a).HasColumnName("a");
        }
    }
}
