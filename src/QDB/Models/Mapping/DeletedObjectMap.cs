using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class DeletedObjectMap : EntityTypeConfiguration<DeletedObject>
    {
        public DeletedObjectMap()
        {
            // Primary Key
            this.HasKey(t => new { t.ServerName, t.FullObjPath });

            // Properties
            this.Property(t => t.ServerName)
                .IsRequired()
                .HasMaxLength(128);

            this.Property(t => t.FullObjPath)
                .IsRequired()
                .HasMaxLength(3000);

            // Table & Column Mappings
            this.ToTable("DeletedObject");
            this.Property(t => t.ServerName).HasColumnName("ServerName");
            this.Property(t => t.FullObjPath).HasColumnName("FullObjPath");
        }
    }
}
