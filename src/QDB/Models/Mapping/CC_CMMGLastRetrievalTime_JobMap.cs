using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class CC_CMMGLastRetrievalTime_JobMap : EntityTypeConfiguration<CC_CMMGLastRetrievalTime_Job>
    {
        public CC_CMMGLastRetrievalTime_JobMap()
        {
            // Primary Key
            this.HasKey(t => new { t.LocalMGID, t.CacheManagerID });

            // Properties
            this.Property(t => t.LocalMGID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.CacheManagerID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            // Table & Column Mappings
            this.ToTable("CC_CMMGLastRetrievalTime_Job");
            this.Property(t => t.LocalMGID).HasColumnName("LocalMGID");
            this.Property(t => t.CacheManagerID).HasColumnName("CacheManagerID");
            this.Property(t => t.LastRetrievalTime_Job).HasColumnName("LastRetrievalTime_Job");
            this.Property(t => t.FullRetrievalRequired_Job).HasColumnName("FullRetrievalRequired_Job");
            this.Property(t => t.MyLastVSGModRefreshTime_Job).HasColumnName("MyLastVSGModRefreshTime_Job");
            this.Property(t => t.ReservedInteger1).HasColumnName("ReservedInteger1");
            this.Property(t => t.ReservedInteger2).HasColumnName("ReservedInteger2");

            // Relationships
            this.HasRequired(t => t.CC_ManagementGroup)
                .WithMany(t => t.CC_CMMGLastRetrievalTime_Job)
                .HasForeignKey(d => d.LocalMGID);

        }
    }
}
