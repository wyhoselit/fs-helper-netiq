using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class CC_CMMGLastRetrievalTime_ServerMap : EntityTypeConfiguration<CC_CMMGLastRetrievalTime_Server>
    {
        public CC_CMMGLastRetrievalTime_ServerMap()
        {
            // Primary Key
            this.HasKey(t => new { t.LocalMGID, t.CacheManagerID });

            // Properties
            this.Property(t => t.LocalMGID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.CacheManagerID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            // Table & Column Mappings
            this.ToTable("CC_CMMGLastRetrievalTime_Server");
            this.Property(t => t.LocalMGID).HasColumnName("LocalMGID");
            this.Property(t => t.CacheManagerID).HasColumnName("CacheManagerID");
            this.Property(t => t.LastRetrievalTime_Server).HasColumnName("LastRetrievalTime_Server");
            this.Property(t => t.FullRetrievalRequired_Server).HasColumnName("FullRetrievalRequired_Server");
            this.Property(t => t.MyLastVSGModRefreshTime_Server).HasColumnName("MyLastVSGModRefreshTime_Server");
            this.Property(t => t.ReservedInteger1).HasColumnName("ReservedInteger1");
            this.Property(t => t.ReservedInteger2).HasColumnName("ReservedInteger2");

            // Relationships
            this.HasRequired(t => t.CC_ManagementGroup)
                .WithMany(t => t.CC_CMMGLastRetrievalTime_Server)
                .HasForeignKey(d => d.LocalMGID);

        }
    }
}
