using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class C__KS_ObjectTypeMap : EntityTypeConfiguration<C__KS_ObjectType>
    {
        public C__KS_ObjectTypeMap()
        {
            // Primary Key
            this.HasKey(t => new { t.KSID, t.TypeID });

            // Properties
            this.Property(t => t.KSID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.TypeID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            // Table & Column Mappings
            this.ToTable("__KS_ObjectType");
            this.Property(t => t.KSID).HasColumnName("KSID");
            this.Property(t => t.TypeID).HasColumnName("TypeID");
            this.Property(t => t.Status).HasColumnName("Status");
        }
    }
}
