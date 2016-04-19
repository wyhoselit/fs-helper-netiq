using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class C__VirtualKS_ObjectTypeMap : EntityTypeConfiguration<C__VirtualKS_ObjectType>
    {
        public C__VirtualKS_ObjectTypeMap()
        {
            // Primary Key
            this.HasKey(t => new { t.VirtualKSID, t.TypeID });

            // Properties
            this.Property(t => t.VirtualKSID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.TypeID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            // Table & Column Mappings
            this.ToTable("__VirtualKS_ObjectType");
            this.Property(t => t.VirtualKSID).HasColumnName("VirtualKSID");
            this.Property(t => t.TypeID).HasColumnName("TypeID");
        }
    }
}
