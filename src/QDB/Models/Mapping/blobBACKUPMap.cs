using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class blobBACKUPMap : EntityTypeConfiguration<blobBACKUP>
    {
        public blobBACKUPMap()
        {
            // Primary Key
            this.HasKey(t => t.blobid);

            // Properties
            this.Property(t => t.comment)
                .HasMaxLength(255);

            // Table & Column Mappings
            this.ToTable("blobBACKUP");
            this.Property(t => t.blobid).HasColumnName("blobid");
            this.Property(t => t.comment).HasColumnName("comment");
            this.Property(t => t.image).HasColumnName("image");
        }
    }
}
