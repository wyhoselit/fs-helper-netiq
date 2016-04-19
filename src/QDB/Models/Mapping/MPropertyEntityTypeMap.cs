using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class MPropertyEntityTypeMap : EntityTypeConfiguration<MPropertyEntityType>
    {
        public MPropertyEntityTypeMap()
        {
            // Primary Key
            this.HasKey(t => t.PropEntityType);

            // Properties
            this.Property(t => t.PropEntityType)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.PropEntityName)
                .IsRequired()
                .HasMaxLength(100);

            // Table & Column Mappings
            this.ToTable("MPropertyEntityType");
            this.Property(t => t.PropEntityType).HasColumnName("PropEntityType");
            this.Property(t => t.PropEntityName).HasColumnName("PropEntityName");
        }
    }
}
