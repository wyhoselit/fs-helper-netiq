using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;
using NetIQWebAPP.Models;
using System.ComponentModel.DataAnnotations.Schema;

namespace NetIQWebAPP.Repository.Mapping
{
    public class GlobalPrefMap : EntityTypeConfiguration<GlobalPref>
    {
        public GlobalPrefMap()
        {
            // Primary Key
            this.HasKey(t => t.id);

            // Properties
            this.Property(t => t.id)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.name)
                .HasMaxLength(255);

            // Table & Column Mappings
            this.ToTable("GlobalPref");
            this.Property(t => t.id).HasColumnName("id");
            this.Property(t => t.name).HasColumnName("name");
            this.Property(t => t.val).HasColumnName("val");
        }
    }
}