using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class SUserLookupMap : EntityTypeConfiguration<SUserLookup>
    {
        public SUserLookupMap()
        {
            // Primary Key
            this.HasKey(t => t.SID);

            // Properties
            this.Property(t => t.SID)
                .IsRequired()
                .HasMaxLength(85);

            this.Property(t => t.SName)
                .HasMaxLength(255);

            // Table & Column Mappings
            this.ToTable("SUserLookup");
            this.Property(t => t.SID).HasColumnName("SID");
            this.Property(t => t.SName).HasColumnName("SName");
        }
    }
}
