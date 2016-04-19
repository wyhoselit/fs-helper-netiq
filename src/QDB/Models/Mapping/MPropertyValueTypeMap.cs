using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class MPropertyValueTypeMap : EntityTypeConfiguration<MPropertyValueType>
    {
        public MPropertyValueTypeMap()
        {
            // Primary Key
            this.HasKey(t => t.PropValueType);

            // Properties
            this.Property(t => t.PropValueType)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.PropValueName)
                .IsRequired()
                .HasMaxLength(100);

            // Table & Column Mappings
            this.ToTable("MPropertyValueType");
            this.Property(t => t.PropValueType).HasColumnName("PropValueType");
            this.Property(t => t.PropValueName).HasColumnName("PropValueName");
        }
    }
}
