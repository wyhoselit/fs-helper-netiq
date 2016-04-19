using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class CC_CMMGLastRetrievalTime_ObjTypeMap : EntityTypeConfiguration<CC_CMMGLastRetrievalTime_ObjType>
    {
        public CC_CMMGLastRetrievalTime_ObjTypeMap()
        {
            // Primary Key
            this.HasKey(t => new { t.LocalMGID, t.CacheManagerID });

            // Properties
            this.Property(t => t.LocalMGID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.CacheManagerID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            // Table & Column Mappings
            this.ToTable("CC_CMMGLastRetrievalTime_ObjType");
            this.Property(t => t.LocalMGID).HasColumnName("LocalMGID");
            this.Property(t => t.CacheManagerID).HasColumnName("CacheManagerID");
            this.Property(t => t.LastRetrievalTime_ObjType).HasColumnName("LastRetrievalTime_ObjType");
            this.Property(t => t.FullRetrievalRequired_ObjType).HasColumnName("FullRetrievalRequired_ObjType");
            this.Property(t => t.MyLastVSGModRefreshTime_ObjType).HasColumnName("MyLastVSGModRefreshTime_ObjType");
            this.Property(t => t.ReservedInteger1).HasColumnName("ReservedInteger1");
            this.Property(t => t.ReservedInteger2).HasColumnName("ReservedInteger2");

            // Relationships
            this.HasRequired(t => t.CC_ManagementGroup)
                .WithMany(t => t.CC_CMMGLastRetrievalTime_ObjType)
                .HasForeignKey(d => d.LocalMGID);

        }
    }
}
