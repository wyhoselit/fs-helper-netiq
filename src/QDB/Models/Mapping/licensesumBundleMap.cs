using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class licensesumBundleMap : EntityTypeConfiguration<licensesumBundle>
    {
        public licensesumBundleMap()
        {
            // Primary Key
            this.HasKey(t => new { t.id, t.licenseid });

            // Properties
            this.Property(t => t.id)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.licenseid)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            // Table & Column Mappings
            this.ToTable("licensesumBundle");
            this.Property(t => t.id).HasColumnName("id");
            this.Property(t => t.licenseid).HasColumnName("licenseid");
        }
    }
}
