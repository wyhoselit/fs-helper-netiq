using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class tmpMatchingObjListMap : EntityTypeConfiguration<tmpMatchingObjList>
    {
        public tmpMatchingObjListMap()
        {
            // Primary Key
            this.HasKey(t => new { t.typeid, t.typename, t.rowid, t.list });

            // Properties
            this.Property(t => t.typeid)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.typename)
                .IsRequired()
                .HasMaxLength(255);

            this.Property(t => t.rowid)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.list)
                .IsRequired();

            // Table & Column Mappings
            this.ToTable("tmpMatchingObjList");
            this.Property(t => t.typeid).HasColumnName("typeid");
            this.Property(t => t.typename).HasColumnName("typename");
            this.Property(t => t.rowid).HasColumnName("rowid");
            this.Property(t => t.list).HasColumnName("list");
        }
    }
}
