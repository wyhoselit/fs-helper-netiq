using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class CC_SGServerObjectMap : EntityTypeConfiguration<CC_SGServerObject>
    {
        public CC_SGServerObjectMap()
        {
            // Primary Key
            this.HasKey(t => new { t.SGObjID, t.SrvObjID, t.MachObjID });

            // Properties
            this.Property(t => t.SGObjID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.SrvObjID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.MachObjID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            // Table & Column Mappings
            this.ToTable("CC_SGServerObject");
            this.Property(t => t.SGObjID).HasColumnName("SGObjID");
            this.Property(t => t.SrvObjID).HasColumnName("SrvObjID");
            this.Property(t => t.MachObjID).HasColumnName("MachObjID");
            this.Property(t => t.ModificationTime).HasColumnName("ModificationTime");
            this.Property(t => t.Status).HasColumnName("Status");

            // Relationships
            this.HasRequired(t => t.Object)
                .WithMany(t => t.CC_SGServerObject)
                .HasForeignKey(d => d.SGObjID);
            this.HasRequired(t => t.Object1)
                .WithMany(t => t.CC_SGServerObject1)
                .HasForeignKey(d => d.SrvObjID);
            this.HasRequired(t => t.Object2)
                .WithMany(t => t.CC_SGServerObject2)
                .HasForeignKey(d => d.MachObjID);

        }
    }
}
