using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class CC_TempTxtFillerMap : EntityTypeConfiguration<CC_TempTxtFiller>
    {
        public CC_TempTxtFillerMap()
        {
            // Primary Key
            this.HasKey(t => new { t.TextPointerID, t.KSID });

            // Properties
            this.Property(t => t.TextPointerID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.KSID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            // Table & Column Mappings
            this.ToTable("CC_TempTxtFiller");
            this.Property(t => t.TextPointerID).HasColumnName("TextPointerID");
            this.Property(t => t.KSID).HasColumnName("KSID");
            this.Property(t => t.TextField).HasColumnName("TextField");
        }
    }
}
