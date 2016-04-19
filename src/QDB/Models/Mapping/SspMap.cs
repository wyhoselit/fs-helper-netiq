using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class SspMap : EntityTypeConfiguration<Ssp>
    {
        public SspMap()
        {
            // Primary Key
            this.HasKey(t => new { t.rightid, t.storedprocedure });

            // Properties
            this.Property(t => t.rightid)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.storedprocedure)
                .IsRequired()
                .HasMaxLength(128);

            // Table & Column Mappings
            this.ToTable("Ssp");
            this.Property(t => t.rightid).HasColumnName("rightid");
            this.Property(t => t.storedprocedure).HasColumnName("storedprocedure");
        }
    }
}
