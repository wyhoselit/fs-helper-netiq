using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class CC_RefreshTimeMap : EntityTypeConfiguration<CC_RefreshTime>
    {
        public CC_RefreshTimeMap()
        {
            // Primary Key
            this.HasKey(t => new { t.ServerMembershipLastRefreshTime, t.VSGModTimeLastRefreshTime_Server, t.VSGModTimeLastRefreshTime_Event, t.VSGModTimeLastRefreshTime_Job });

            // Properties
            this.Property(t => t.ServerMembershipLastRefreshTime)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.VSGModTimeLastRefreshTime_Server)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.VSGModTimeLastRefreshTime_Event)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.VSGModTimeLastRefreshTime_Job)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            // Table & Column Mappings
            this.ToTable("CC_RefreshTime");
            this.Property(t => t.ServerMembershipLastRefreshTime).HasColumnName("ServerMembershipLastRefreshTime");
            this.Property(t => t.VSGModTimeLastRefreshTime_Server).HasColumnName("VSGModTimeLastRefreshTime_Server");
            this.Property(t => t.VSGModTimeLastRefreshTime_Event).HasColumnName("VSGModTimeLastRefreshTime_Event");
            this.Property(t => t.VSGModTimeLastRefreshTime_Job).HasColumnName("VSGModTimeLastRefreshTime_Job");
        }
    }
}
