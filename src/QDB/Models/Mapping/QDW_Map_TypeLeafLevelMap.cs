using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class QDW_Map_TypeLeafLevelMap : EntityTypeConfiguration<QDW_Map_TypeLeafLevel>
    {
        public QDW_Map_TypeLeafLevelMap()
        {
            // Primary Key
            this.HasKey(t => new { t.ParentTypeName, t.TypeName });

            // Properties
            this.Property(t => t.ParentTypeName)
                .IsRequired()
                .HasMaxLength(255);

            this.Property(t => t.TypeName)
                .IsRequired()
                .HasMaxLength(255);

            // Table & Column Mappings
            this.ToTable("QDW_Map_TypeLeafLevel");
            this.Property(t => t.ParentTypeName).HasColumnName("ParentTypeName");
            this.Property(t => t.TypeName).HasColumnName("TypeName");
        }
    }
}
