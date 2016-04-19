using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class tmp_ViewHierarchyMap : EntityTypeConfiguration<tmp_ViewHierarchy>
    {
        public tmp_ViewHierarchyMap()
        {
            // Primary Key
            this.HasKey(t => new { t.ViewID, t.ObjID, t.ModificationTime });

            // Properties
            this.Property(t => t.ViewID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.ObjID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.ModificationTime)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            // Table & Column Mappings
            this.ToTable("tmp_ViewHierarchy");
            this.Property(t => t.ViewID).HasColumnName("ViewID");
            this.Property(t => t.ObjID).HasColumnName("ObjID");
            this.Property(t => t.ParentObjID).HasColumnName("ParentObjID");
            this.Property(t => t.IconID).HasColumnName("IconID");
            this.Property(t => t.ModificationTime).HasColumnName("ModificationTime");
            this.Property(t => t.Status).HasColumnName("Status");
            this.Property(t => t.RootMachineObjID).HasColumnName("RootMachineObjID");
            this.Property(t => t.RootSrvObjID).HasColumnName("RootSrvObjID");
            this.Property(t => t.TypeID).HasColumnName("TypeID");
        }
    }
}
