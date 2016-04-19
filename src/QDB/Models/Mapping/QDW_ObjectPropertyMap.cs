using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class QDW_ObjectPropertyMap : EntityTypeConfiguration<QDW_ObjectProperty>
    {
        public QDW_ObjectPropertyMap()
        {
            // Primary Key
            this.HasKey(t => new { t.NQObjID, t.Property });

            // Properties
            this.Property(t => t.NQObjID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.Property)
                .IsRequired()
                .HasMaxLength(255);

            this.Property(t => t.Entry)
                .HasMaxLength(255);

            // Table & Column Mappings
            this.ToTable("QDW_ObjectProperty");
            this.Property(t => t.NQObjID).HasColumnName("NQObjID");
            this.Property(t => t.Property).HasColumnName("Property");
            this.Property(t => t.Entry).HasColumnName("Entry");
        }
    }
}
