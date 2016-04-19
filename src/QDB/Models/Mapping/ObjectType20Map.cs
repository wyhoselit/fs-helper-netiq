using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class ObjectType20Map : EntityTypeConfiguration<ObjectType20>
    {
        public ObjectType20Map()
        {
            // Primary Key
            this.HasKey(t => t.TypeID);

            // Properties
            this.Property(t => t.TypeID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.Name)
                .IsRequired()
                .HasMaxLength(40);

            // Table & Column Mappings
            this.ToTable("ObjectType20");
            this.Property(t => t.TypeID).HasColumnName("TypeID");
            this.Property(t => t.Name).HasColumnName("Name");
        }
    }
}
