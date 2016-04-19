using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class TextPtMap : EntityTypeConfiguration<TextPt>
    {
        public TextPtMap()
        {
            // Primary Key
            this.HasKey(t => t.TextPointerID);

            // Properties
            // Table & Column Mappings
            this.ToTable("TextPt");
            this.Property(t => t.TextPointerID).HasColumnName("TextPointerID");
            this.Property(t => t.TextField).HasColumnName("TextField");
            this.Property(t => t.CreateTime).HasColumnName("CreateTime");
            this.Property(t => t.ModificationTime).HasColumnName("ModificationTime");
            this.Property(t => t.QDW_Flag).HasColumnName("QDW_Flag");
        }
    }
}
