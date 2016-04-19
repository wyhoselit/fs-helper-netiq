using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class KS_ObjectTypeMap : EntityTypeConfiguration<KS_ObjectType>
    {
        public KS_ObjectTypeMap()
        {
            // Primary Key
            this.HasKey(t => new { t.KSID, t.TypeID });

            // Properties
            this.Property(t => t.KSID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.TypeID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            // Table & Column Mappings
            this.ToTable("KS_ObjectType");
            this.Property(t => t.KSID).HasColumnName("KSID");
            this.Property(t => t.TypeID).HasColumnName("TypeID");
            this.Property(t => t.Status).HasColumnName("Status");

            // Relationships
            this.HasRequired(t => t.K)
                .WithMany(t => t.KS_ObjectType)
                .HasForeignKey(d => d.KSID);
            this.HasRequired(t => t.ObjectType)
                .WithMany(t => t.KS_ObjectType)
                .HasForeignKey(d => d.TypeID);

        }
    }
}
