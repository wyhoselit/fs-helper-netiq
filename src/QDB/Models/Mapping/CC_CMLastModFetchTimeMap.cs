using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class CC_CMLastModFetchTimeMap : EntityTypeConfiguration<CC_CMLastModFetchTime>
    {
        public CC_CMLastModFetchTimeMap()
        {
            // Primary Key
            this.HasKey(t => new { t.CacheManagerID, t.TableName });

            // Properties
            this.Property(t => t.CacheManagerID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.TableName)
                .IsRequired()
                .IsFixedLength()
                .HasMaxLength(40);

            // Table & Column Mappings
            this.ToTable("CC_CMLastModFetchTime");
            this.Property(t => t.CacheManagerID).HasColumnName("CacheManagerID");
            this.Property(t => t.TableName).HasColumnName("TableName");
            this.Property(t => t.LastRetrievalTime).HasColumnName("LastRetrievalTime");
            this.Property(t => t.ModificationTime).HasColumnName("ModificationTime");
            this.Property(t => t.FullRetrievalRequired).HasColumnName("FullRetrievalRequired");
            this.Property(t => t.MyLastVSGModRefreshTime).HasColumnName("MyLastVSGModRefreshTime");
        }
    }
}
